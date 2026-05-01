# BUSINESS_RULES.md - Бизнес-правила iZDE

**Последнее обновление:** 2024-12-14
**Обновлено в сессии:** session_001

---

## ПРАВИЛА БРОНИРОВАНИЯ

### R-ORD-001: Один активный поиск
**Правило:** Пользователь может иметь только один активный поиск одновременно.
```python
# Проверка
if Order.objects.filter(user=user, is_search_active=True).exists():
    raise BusinessRuleViolation("У вас уже есть активный поиск")
```

### R-ORD-002: Срок действия поиска
**Правило:** Поиск автоматически истекает через 24 часа.
```python
search_expires_at = now() + timedelta(hours=24)
```

### R-ORD-003: Минимальный срок бронирования
**Правило:** Минимальный срок бронирования - 1 ночь.
```python
if (end_date - start_date).days < 1:
    raise ValidationError("Минимум 1 ночь")
```

### R-ORD-004: Максимальный срок бронирования
**Правило:** Максимальный срок бронирования - 30 ночей.
```python
if (end_date - start_date).days > 30:
    raise ValidationError("Максимум 30 ночей")
```

### R-ORD-005: Бронирование заранее
**Правило:** Нельзя бронировать на прошедшие даты.
```python
if start_date < date.today():
    raise ValidationError("Нельзя бронировать на прошлое")
```

---

## ПРАВИЛА ПРЕДЛОЖЕНИЙ (OFFERS)

### R-OFF-001: Только для активного поиска
**Правило:** Вендор может создать предложение только для активного поиска.
```python
if not order.is_search_active:
    raise BusinessRuleViolation("Поиск завершён")
```

### R-OFF-002: Одно предложение на объект
**Правило:** Вендор может создать только одно предложение на OrderLocationObject.
```python
if Offer.objects.filter(related_order_object=order_location_object).exists():
    raise BusinessRuleViolation("Предложение уже создано")
```

### R-OFF-003: Срок действия предложения
**Правило:** Предложение действительно пока активен поиск.
```python
# Автоматически истекает вместе с поиском
```

### R-OFF-004: Принятие предложения
**Правило:** При принятии предложения все остальные автоматически отклоняются.
```python
with transaction.atomic():
    offer.status = OfferStatus.APPROVED
    Offer.objects.filter(
        related_order_object__order=order
    ).exclude(id=offer.id).update(status=OfferStatus.REJECTED)
    order.is_search_active = False
```

### R-OFF-005: Цена не может быть нулевой
**Правило:** Минимальная цена предложения - 1 единица валюты.
```python
if offer.price.amount <= 0:
    raise ValidationError("Цена должна быть положительной")
```

---

## ПРАВИЛА ПЛАТЕЖЕЙ

### R-PAY-001: Один платёж на предложение
**Правило:** Для одного предложения может быть только один успешный платёж.
```python
if PaymentAttempt.objects.filter(offer=offer, status='SUCCESS').exists():
    raise BusinessRuleViolation("Предложение уже оплачено")
```

### R-PAY-002: Проверка суммы
**Правило:** Сумма платежа должна совпадать с ценой предложения (tolerance 1%).
```python
def verify_amount(paid: Decimal, expected: Decimal) -> bool:
    tolerance = expected * Decimal('0.01')
    return abs(paid - expected) <= tolerance
```

### R-PAY-003: Валидация callback
**Правило:** Все callback от платёжных провайдеров должны быть проверены по подписи.
```python
# QR Payment
is_valid = hmac.compare_digest(received_sig, expected_sig)
if not is_valid:
    raise SecurityViolation("Invalid signature")
```

### R-PAY-004: Идемпотентность
**Правило:** Повторный callback с тем же ID не должен дублировать обработку.
```python
if Transaction.objects.filter(external_id=callback.id).exists():
    return Response(status=200)  # Already processed
```

### R-PAY-005: Время на оплату
**Правило:** Пользователь должен оплатить в течение 15 минут после принятия.
```python
payment_expires_at = offer.accepted_at + timedelta(minutes=15)
```

---

## ПРАВИЛА ЛОЯЛЬНОСТИ

### R-LOY-001: FIFO списание
**Правило:** Баллы списываются в порядке очереди - старые первыми.
```python
batches = wallet.batches.filter(
    is_expired=False,
    remaining_amount__gt=0
).order_by('created_at')
```

### R-LOY-002: Максимальный процент оплаты баллами
**Правило:** Баллами можно оплатить не более X% от суммы (зависит от уровня).
```python
max_points = offer.price.amount * wallet.level.max_spend_percent / 100
points_to_use = min(requested_points, max_points, wallet.balance_active)
```

### R-LOY-003: Кэшбэк после успешного бронирования
**Правило:** Кэшбэк начисляется только после успешной оплаты и заселения.
```python
# Начисление после checkout_date
cashback = offer.price.amount * wallet.level.cashback_percent / 100
```

### R-LOY-004: Сгорание баллов
**Правило:** Баллы сгорают через 365 дней после начисления.
```python
expires_at = created_at + timedelta(days=365)
```

### R-LOY-005: Уровни лояльности
**Правило:** Уровень определяется годовым оборотом.
```python
# Bronze: 0 - 100,000
# Silver: 100,001 - 500,000
# Gold: 500,001 - 1,000,000
# Platinum: 1,000,001+
```

### R-LOY-006: Реферальный бонус
**Правило:** Рефереру начисляется бонус после первого бронирования приглашённого.
```python
if referral.referred_user_first_booking:
    earn_referral_bonus(referral.referrer, bonus_amount)
```

---

## ПРАВИЛА МОДЕРАЦИИ

### R-MOD-001: Обязательная модерация новых объектов
**Правило:** Новый объект должен пройти модерацию перед публикацией.
```python
# При создании объекта
location_object.is_active = False
ObjectCheck.objects.create(
    location_object=location_object,
    status='pending'
)
```

### R-MOD-002: Модерация изменений
**Правило:** Существенные изменения объекта требуют повторной модерации.
```python
substantial_fields = ['name', 'description', 'object_kind', 'occupancy']
if any(field in changes for field in substantial_fields):
    create_moderation_request()
```

### R-MOD-003: Сроки модерации
**Правило:** Модератор должен рассмотреть заявку в течение 48 часов.
```python
# Alert если pending > 48h
```

### R-MOD-004: Причина отказа
**Правило:** При отклонении модератор обязан указать причину.
```python
if decision == 'rejected' and not reason:
    raise ValidationError("Укажите причину отказа")
```

---

## ПРАВИЛА ОТМЕНЫ И ВОЗВРАТОВ

### R-CAN-001: Политика отмены
**Правило:** Процент возврата зависит от времени до заселения.
```python
# Пример политики:
# > 7 дней: 100% возврат
# 3-7 дней: 50% возврат
# < 3 дней: 0% возврат
```

### R-CAN-002: Индивидуальная политика
**Правило:** Вендор может установить свою политику отмены для объекта.
```python
cancellation_rules = ObjectCancellation.objects.filter(
    location_object=obj
).order_by('days_before')
```

### R-CAN-003: Срок возврата средств
**Правило:** Возврат средств в течение 7 рабочих дней.
```python
refund_deadline = now() + timedelta(days=7)
```

### R-CAN-004: Возврат баллов
**Правило:** При отмене до оплаты баллы возвращаются полностью.
```python
if payment_status != 'SUCCESS':
    reverse_loyalty_points(offer)
```

---

## ПРАВИЛА ПРОДВИЖЕНИЯ

### R-PRO-001: Оплата за продвижение
**Правило:** Продвижение активируется только после оплаты.
```python
if not promotion_payment.is_paid:
    raise BusinessRuleViolation("Оплатите продвижение")
```

### R-PRO-002: Срок действия
**Правило:** Продвижение действует указанное количество дней.
```python
expires_at = activated_at + timedelta(days=plan.duration_days)
```

### R-PRO-003: Boost factor
**Правило:** Продвигаемые объекты получают boost в выдаче.
```python
# При сортировке
score = base_score * promotion.boost_factor
```

---

## ПРАВИЛА УВЕДОМЛЕНИЙ

### R-NOT-001: Push только на активные устройства
**Правило:** Push отправляется только на активные устройства.
```python
devices = Device.objects.filter(
    user=user,
    is_active=True
)
```

### R-NOT-002: Дедупликация
**Правило:** Одинаковые уведомления не отправляются повторно в течение 1 минуты.
```python
cache_key = f"notification:{user_id}:{notification_type}:{entity_id}"
if cache.get(cache_key):
    return  # Skip duplicate
cache.set(cache_key, True, timeout=60)
```

### R-NOT-003: Время отправки
**Правило:** Маркетинговые уведомления отправляются только в дневное время (9:00-21:00).
```python
user_time = now().astimezone(user.timezone)
if not (9 <= user_time.hour < 21):
    schedule_for_morning()
```

---

## ПРАВИЛА БЕЗОПАСНОСТИ

### R-SEC-001: Rate limiting
**Правило:** API endpoints имеют лимиты запросов.
```python
# Auth endpoints: 5 req/min
# Search: 30 req/min
# General: 100 req/min
```

### R-SEC-002: Аутентификация вендора
**Правило:** Критические операции вендора требуют 2FA если включено.
```python
critical_operations = ['withdraw', 'change_email', 'change_password']
if vendor.twofa_enabled and operation in critical_operations:
    require_2fa_verification()
```

### R-SEC-003: Валидация входных данных
**Правило:** Все входные данные проходят валидацию.
```python
# Serializer validation
# SQL injection protection (ORM)
# XSS protection (escape output)
```

---

## МАТРИЦА СОСТОЯНИЙ

### Order States
```
[CREATED] → [SEARCHING] → [OFFERS_RECEIVED] → [OFFER_ACCEPTED] → [PAID] → [COMPLETED]
                 ↓                                    ↓              ↓
            [EXPIRED]                           [CANCELLED]    [REFUNDED]
```

### Offer States
```
[PENDING] → [APPROVED] → [PAID]
    ↓           ↓
[REJECTED] [EXPIRED]
```

### Payment States
```
[PENDING] → [SUCCESS]
    ↓
[FAILED]
```

### Loyalty Operation States
```
[EARN] → (in wallet)
[HOLD] → [REDEEM] (success)
    ↓
[REVERSE] (cancelled)
[EXPIRE] (time passed)
```

---

## ВАЛИДАЦИЯ НА УРОВНЕ БАЗЫ

### Constraints
```sql
-- Один активный поиск
CREATE UNIQUE INDEX idx_user_active_search
ON orders(user_id) WHERE is_search_active = true;

-- Уникальный email
ALTER TABLE users ADD CONSTRAINT uq_user_email UNIQUE (email);

-- Положительная цена
ALTER TABLE prices ADD CONSTRAINT chk_positive_price
CHECK (amount > 0);

-- Валидные даты
ALTER TABLE orders ADD CONSTRAINT chk_valid_dates
CHECK (end_date > start_date);
```

