# STATE_MACHINES.md — Статус-машины и инварианты

Цель: понять **какие статусы существуют**, **кто их меняет**, **какие переходы допустимы**, и какие "подводные камни" критичны (деньги/тайминги/PII).

---

## 1) Поиск / Заявка пользователя (Order)

**Сущность:** "поиск" пользователя с параметрами (даты, бюджет, гости, вид жилья, комментарий).

### Статусы Order

```
[CREATED] → [SEARCHING] → [OFFERS_RECEIVED] → [OFFER_ACCEPTED] → [PAID] → [COMPLETED]
                 ↓                                    ↓              ↓
            [EXPIRED]                           [CANCELLED]    [REFUNDED]
```

### SRS-правило времени

- Всего **8 часов** на сессию поиска
- Первые **4 часа**: пользователь отправляет запросы, вендоры отвечают
- Следующие **4 часа**: новых запросов нет, видны только одобренные, можно оплачивать

### Ключевые поля

| Поле | Тип | Описание |
|------|-----|----------|
| `is_search_active` | Boolean | Активен ли поиск |
| `search_expires_at` | DateTime | Когда истекает поиск |
| `search_completed_at` | DateTime | Когда поиск завершён |

### Инварианты

```python
# 1. Только один активный поиск на пользователя
Order.objects.filter(user=user, is_search_active=True).count() <= 1

# 2. Поиск не может быть активирован повторно после завершения
if order.search_completed_at:
    raise BusinessError("Поиск уже завершён")

# 3. Истечение поиска не откатывается
if now() > order.search_expires_at:
    order.is_search_active = False
```

---

## 2) Объект в рамках поиска (OrderLocationObject)

**Назначение:** фиксирует реакцию пользователя на объект и ответ вендора.

### Статусы

| Статус | UX название | Описание |
|--------|-------------|----------|
| `pending` | "В ожидании" | Вендор ещё не ответил |
| `approved` | "Одобрено" | Можно бронировать/оплачивать |
| `rejected` | "Отказано" | Вендор отказал |
| `missed` | "Время истекло" | Вендор не ответил в срок |

### Дополнительные поля

| Поле | Тип | Описание |
|------|-----|----------|
| `client_status` | Enum | `liked` / `removed` — реакция пользователя |
| `status` | Enum | `pending` / `approved` / `rejected` / `missed` |

### Переходы статусов

```
Пользователь "Нравится" → создаётся связь, status=pending
                              ↓
                    ┌─────────┼─────────┐
                    ↓         ↓         ↓
            Вендор       Вендор    Таймер
           "Одобрить"  "Отказать"  истёк
                ↓         ↓         ↓
            approved   rejected   missed
                ↓
         (можно оплатить)
```

### Инварианты

```python
# 1. approved не появляется без явного действия вендора
if status == 'approved' and not vendor_approved_at:
    raise IntegrityError()

# 2. missed/rejected — терминальные статусы
TERMINAL_STATUSES = ['missed', 'rejected']
if old_status in TERMINAL_STATUSES:
    raise BusinessError("Нельзя изменить терминальный статус")

# 3. Цены пересчитываются на сервере
price = calculate_price_on_server(obj, dates)  # Не доверять клиенту!
```

---

## 3) Оффер вендора (Offer)

**Назначение:** конкретизирует условия (цена/комментарий/предоплата).

### Статусы

```
[PENDING] → [APPROVED] → [PAID]
    ↓           ↓
[REJECTED] [EXPIRED]
```

| Статус | Описание |
|--------|----------|
| `pending` | Ожидает действия (оплаты или ответа) |
| `approved` | Оплачен и подтверждён |
| `rejected` | Отклонён |
| `expired` | Истёк срок (missed) |

### Ключевые поля

| Поле | Тип | Описание |
|------|-----|----------|
| `price` | Decimal | Финальная цена |
| `original_price` | Decimal | Изначальная цена |
| `prepayment_amount` | Decimal | Сумма предоплаты (15%) |
| `remaining_time` | DateTime | Время на оплату |
| `points_to_spend` | Integer | Баллы к списанию |

### Бизнес-логика

```python
# Оффер создаётся после одобрения объекта
if order_location_object.status != 'approved':
    raise BusinessError("Объект не одобрен")

# Вендор может СНИЗИТЬ цену, но не повысить
if new_price > original_price:
    raise BusinessError("Нельзя повысить цену")
```

### Инварианты (деньги!)

```python
# 1. Предоплата = 15% от цены
prepayment = price * Decimal('0.15')

# 2. Баллами максимум 50%
max_points = price * Decimal('0.50')

# 3. Идемпотентность callbacks
if PaymentAttempt.objects.filter(external_id=callback_id).exists():
    return  # Already processed
```

---

## 4) Оплата / Бронирование (PaymentAttempt)

### Статусы

```
[PENDING] → [SUCCESS]
    ↓
[FAILED]
```

### SRS-правила

- Предоплата **15%** от общей суммы
- Методы: **QR** и **банковская карта**
- При успехе: номер брони (10-значный буквенно-цифровой)
- При неуспехе: окно **15 минут** на повтор

### Ключевые поля

| Поле | Тип | Описание |
|------|-----|----------|
| `amount` | Decimal | Сумма платежа |
| `method` | Enum | `QR` / `FREEDOM` / `PAYLER` |
| `status` | Enum | `PENDING` / `SUCCESS` / `FAILED` |
| `booking_number` | String | Номер бронирования |
| `external_id` | String | ID от провайдера |

### Инварианты (КРИТИЧНО!)

```python
# 1. Суммы только с сервера
amount = calculate_on_server(offer, currency)
if abs(paid - expected) > tolerance:
    raise SecurityError("Amount mismatch")

# 2. Проверка подписи callback
if not verify_signature(data, signature, secret):
    raise SecurityError("Invalid signature")

# 3. Идемпотентность
if Transaction.objects.filter(external_id=callback_id).exists():
    return Response(status=200)

# 4. Атомарность
with transaction.atomic():
    payment.status = 'SUCCESS'
    offer.status = 'approved'
    payment.save()
    offer.save()
    transaction.on_commit(lambda: send_notifications())
```

---

## 5) Отмена и возвраты (RefundRequest)

### Статусы

```
[PENDING] → [APPROVED] → [COMPLETED]
    ↓
[REJECTED]
```

### SRS-правила

- Правила возврата задаёт вендор (N дней до заезда → % возврата)
- Если 0% или день заезда — возврата нет
- Заявка уходит модератору → ручной возврат бухгалтерией

### Типы возврата

| Тип | Поля |
|-----|------|
| `card` | `full_name`, `card_number` |
| `international` | `full_name`, `account_number`, `bank`, `address`, `swift` |
| `no_refund` | — (если final_amount == 0) |

### Расчёт возврата

```python
def calculate_refund(offer):
    days_left = (offer.check_in_date - today()).days

    # Берём правило: cancellation_days <= days_left (максимальное)
    rule = ObjectCancellation.objects.filter(
        location_object=offer.location_object,
        cancellation_days__lte=days_left
    ).order_by('-cancellation_days').first()

    if not rule:
        return Decimal('0')

    prepayment = offer.price * Decimal('0.15')
    return prepayment * rule.cancellation_percent / 100
```

### Инварианты

```python
# 1. Расчёт должен быть детерминированным
final_amount = RefundCalculator.calculate(offer)

# 2. После "возврат завершён" — финальный статус
if refund.status == 'completed':
    booking.status = 'refunded'

# 3. Нельзя повторно создать заявку на тот же оффер
if RefundRequest.objects.filter(offer=offer).exists():
    raise BusinessError("Заявка уже существует")
```

---

## 6) Лояльность (Wallet / PointBatch)

### Операции

```
[EARN] → баллы в кошельке
[HOLD] → [REDEEM] (при успешной оплате)
    ↓
[REVERSE] (при отмене)
[EXPIRE] (по времени)
```

### Ключевые модели

| Модель | Назначение |
|--------|------------|
| `Wallet` | Кошелёк пользователя |
| `PointBatch` | Партия баллов с датой сгорания |
| `LedgerEntry` | История операций (append-only) |

### Инварианты (КРИТИЧНО!)

```python
# 1. FIFO списание
batches = wallet.batches.filter(
    is_expired=False,
    remaining_amount__gt=0
).order_by('created_at')

# 2. Идемпотентность через ключ
if LedgerEntry.objects.filter(idempotency_key=key).exists():
    return  # Already processed

# 3. Баланс = сумма батчей
assert wallet.balance_active == sum(
    b.remaining_amount for b in wallet.batches.filter(is_expired=False)
)

# 4. LedgerEntry — append-only
# НИКОГДА не изменять/удалять записи
```

---

## 7) Модерация (ObjectCheck / VendorCheck)

### Статусы

```
[PENDING] → [APPROVED]
    ↓
[REJECTED] (с причиной)
```

### Правила

- Новый объект: `is_active=False` до модерации
- При одобрении: `is_active=True`, объект виден пользователям
- При отклонении: обязательно указать причину

### Инварианты

```python
# 1. Объект не виден без модерации
if not location_object.is_approved:
    location_object.is_active = False

# 2. Причина отклонения обязательна
if decision == 'rejected' and not reason:
    raise ValidationError("Укажите причину отказа")
```

---

## Сводная таблица терминальных статусов

| Сущность | Терминальные статусы | Можно изменить? |
|----------|---------------------|-----------------|
| Order | `EXPIRED`, `CANCELLED`, `COMPLETED` | Нет |
| OrderLocationObject | `rejected`, `missed` | Нет |
| Offer | `rejected`, `expired`, `paid` | Нет (`paid` — успех) |
| PaymentAttempt | `SUCCESS`, `FAILED` | Нет |
| RefundRequest | `completed`, `rejected` | Нет |

---

## Расхождения SRS ≠ Код

> При обнаружении расхождений фиксируй их в `backend/KNOWN_ISSUES.md`

| Требование SRS | Что в коде | Критичность |
|----------------|------------|-------------|
| Тайминги 4ч/8ч | Переменные не консистентны | Medium |
| 10-значный booking number | BN- + 6 hex | Low |

