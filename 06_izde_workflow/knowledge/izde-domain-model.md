# DOMAIN_MODEL.md - Доменная модель iZDE

**Последнее обновление:** 2024-12-14
**Обновлено в сессии:** session_001

---

## ОБЗОР ДОМЕНА

iZDE - платформа бронирования жилья с обратным аукционом. Пользователь создаёт запрос, вендоры делают предложения, пользователь выбирает лучшее.

---

## BOUNDED CONTEXTS (ОГРАНИЧЕННЫЕ КОНТЕКСТЫ)

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                              iZDE PLATFORM                                   │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐             │
│  │   IDENTITY      │  │   INVENTORY     │  │   BOOKING       │             │
│  │   CONTEXT       │  │   CONTEXT       │  │   CONTEXT       │             │
│  │                 │  │                 │  │                 │             │
│  │ - User          │  │ - Location      │  │ - Order         │             │
│  │ - Vendor        │  │ - Object        │  │ - Offer         │             │
│  │ - Moderator     │  │ - Price         │  │ - Booking       │             │
│  │ - Auth          │  │ - Facility      │  │ - Review        │             │
│  └────────┬────────┘  └────────┬────────┘  └────────┬────────┘             │
│           │                    │                    │                       │
│           └────────────────────┼────────────────────┘                       │
│                                │                                            │
│  ┌─────────────────┐  ┌───────┴─────────┐  ┌─────────────────┐             │
│  │   PAYMENT       │  │   LOYALTY       │  │   PROMOTION     │             │
│  │   CONTEXT       │  │   CONTEXT       │  │   CONTEXT       │             │
│  │                 │  │                 │  │                 │             │
│  │ - Transaction   │  │ - Wallet        │  │ - Plan          │             │
│  │ - Refund        │  │ - Points        │  │ - Boost         │             │
│  │ - Provider      │  │ - Level         │  │ - Announcement  │             │
│  └─────────────────┘  │ - Referral      │  └─────────────────┘             │
│                       └─────────────────┘                                   │
│                                                                              │
│  ┌─────────────────┐  ┌─────────────────┐                                   │
│  │   MODERATION    │  │   NOTIFICATION  │                                   │
│  │   CONTEXT       │  │   CONTEXT       │                                   │
│  │                 │  │                 │                                   │
│  │ - ObjectCheck   │  │ - Device        │                                   │
│  │ - VendorCheck   │  │ - Message       │                                   │
│  │ - ReviewCheck   │  │ - Template      │                                   │
│  └─────────────────┘  └─────────────────┘                                   │
│                                                                              │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## CORE DOMAIN: BOOKING (БРОНИРОВАНИЕ)

### Агрегаты

#### Order (Заказ) - Aggregate Root
```
Order
├── id: UUID
├── user: User (FK)
├── placement: Placement (FK)
├── object_kind: ObjectKind (FK)
├── start_date: Date
├── end_date: Date
├── adults: Integer
├── children: Integer
├── is_search_active: Boolean
├── search_expires_at: DateTime
│
└── OrderLocationObjects[] (Child entities)
    ├── location_object: LocationObject (FK)
    ├── status: Enum
    └── Offer? (O2O, optional)
        ├── price: Price
        ├── original_price: Price
        ├── status: Enum
        ├── loyalty_points_used: Integer
        └── PaymentAttempt? (FK)
```

#### Invariants (Инварианты)
1. User может иметь только 1 активный поиск (`is_search_active=True`)
2. Order не может быть изменён после принятия Offer
3. Offer может быть принят только при `order.is_search_active=True`
4. При принятии Offer все другие Offers автоматически отклоняются

### Value Objects

#### Price
```python
@dataclass(frozen=True)
class Price:
    amount: Decimal
    currency: Currency

    def convert_to(self, target_currency: Currency) -> 'Price':
        rate = get_exchange_rate(self.currency, target_currency)
        return Price(amount=self.amount * rate, currency=target_currency)
```

#### DateRange
```python
@dataclass(frozen=True)
class DateRange:
    start: date
    end: date

    @property
    def nights(self) -> int:
        return (self.end - self.start).days

    def overlaps(self, other: 'DateRange') -> bool:
        return self.start < other.end and other.start < self.end
```

#### GuestCount
```python
@dataclass(frozen=True)
class GuestCount:
    adults: int
    children: int

    @property
    def total(self) -> int:
        return self.adults + self.children
```

---

## SUPPORTING DOMAIN: INVENTORY (ИНВЕНТАРЬ)

### Агрегаты

#### Location - Aggregate Root
```
Location
├── id: UUID
├── vendor: Vendor (FK)
├── placement: Placement (FK)
├── name: String
├── geo_point: Point (PostGIS)
├── facilities: LocationFacility[] (M2M)
│
└── LocationObjects[] (Child entities)
    ├── object_kind: ObjectKind (FK)
    ├── object_type: ObjectType (FK)
    ├── occupancy: Integer
    ├── is_active: Boolean
    ├── rating: Decimal (computed)
    │
    ├── ObjectPrices[]
    │   ├── start_month/day, end_month/day
    │   └── price: Decimal
    │
    ├── ObjectImages[]
    │   ├── image: URL
    │   └── is_main: Boolean
    │
    ├── ObjectFacilities[] (M2M)
    ├── ObjectBeds[]
    ├── ObjectCancellations[]
    └── ObjectReviews[]
```

#### Invariants
1. Location должна иметь минимум 1 активный Object для участия в поиске
2. ObjectPrice периоды не должны пересекаться для одного объекта
3. Объект должен пройти модерацию для активации
4. Сумма capacity всех ObjectBeds >= occupancy

### Hierarchies (Иерархии MPTT)

#### Placement (География)
```
Казахстан
├── Алматинская область
│   ├── Алматы
│   │   ├── Медеуский район
│   │   └── Бостандыкский район
│   └── Капчагай
├── Нур-Султан
└── Актау
    └── Мангистауская область
```

#### ObjectKind (Типы объектов)
```
Жильё
├── Квартира
│   ├── Студия
│   └── Многокомнатная
├── Дом
│   ├── Коттедж
│   └── Таунхаус
└── Гостиница
    ├── Отель
    └── Хостел
```

---

## SUPPORTING DOMAIN: LOYALTY (ЛОЯЛЬНОСТЬ)

### Агрегаты

#### Wallet - Aggregate Root
```
Wallet
├── id: UUID
├── user: User (O2O)
├── balance_active: Decimal
├── balance_pending: Decimal
├── balance_expired: Decimal
├── yearly_turnover: Decimal
├── level: LoyaltyLevelConfig (FK)
│
├── PointBatches[] (Child entities)
│   ├── amount: Decimal
│   ├── remaining_amount: Decimal
│   ├── source_type: Enum
│   ├── expires_at: DateTime
│   └── is_expired: Boolean
│
└── LedgerEntries[] (Child entities, append-only)
    ├── entry_type: Enum
    ├── amount: Decimal
    ├── balance_after: Decimal
    └── idempotency_key: String (unique)
```

#### Invariants
1. `balance_active = SUM(batches.remaining_amount WHERE is_expired=False)`
2. Списание происходит FIFO (старейшие батчи первыми)
3. `LedgerEntry` - append-only, нельзя изменять
4. `idempotency_key` гарантирует идемпотентность операций
5. `level` пересчитывается при изменении `yearly_turnover`

### Domain Events
```
PointsEarned(wallet_id, amount, source_type, idempotency_key)
PointsHeld(wallet_id, amount, offer_id)
PointsRedeemed(wallet_id, amount, offer_id)
PointsReversed(wallet_id, amount, offer_id)
PointsExpired(wallet_id, amount, batch_ids)
LevelChanged(wallet_id, old_level, new_level)
```

---

## SUPPORTING DOMAIN: PAYMENT (ПЛАТЕЖИ)

### Агрегаты

#### PaymentAttempt - Aggregate Root
```
PaymentAttempt
├── id: UUID
├── user: User (FK)
├── offer: Offer (FK)
├── amount: Decimal
├── method: Enum (QR, FREEDOM, PAYLER)
├── status: Enum (PENDING, SUCCESS, FAILED)
├── created_at: DateTime
│
└── Payment (Polymorphic child)
    ├── QRPayment
    │   └── qr_link, callback_data
    ├── FreedomPayment
    │   └── pg_*, signature
    └── PaylerCardPayment
        └── session_type, order_id
```

#### Invariants
1. Только 1 активный PaymentAttempt на Offer
2. После SUCCESS статус не может измениться
3. Callback должен быть проверен по signature
4. Amount должен совпадать с offer.price (tolerance 1%)

---

## GENERIC SUBDOMAIN: IDENTITY (ИДЕНТИФИКАЦИЯ)

### Entities

#### User
```
User
├── id: UUID
├── email: String (unique)
├── phone_number: String (unique)
├── provider: Enum (EMAIL, GOOGLE, APPLE)
├── currency: Currency (FK)
├── avatar: URL?
├── is_active: Boolean
├── is_verified: Boolean
```

#### Vendor
```
Vendor
├── id: UUID
├── email: String (unique)
├── secret_key: String (for API)
├── twofa_enabled: Boolean
├── iin: String (individual)
├── bin: String (legal entity)
├── is_verified: Boolean
```

---

## DOMAIN SERVICES

### OrderFindService
```python
class OrderFindService:
    def find_objects(self, order: Order) -> List[LocationObject]:
        """
        Найти подходящие объекты для заказа.
        Критерии: placement, object_kind, dates, guests, availability.
        """

    def notify_vendors(self, vendor_ids: List[UUID], order_data: dict):
        """
        Уведомить вендоров о новом заказе.
        Использует Centrifugo WebSocket + FCM Push.
        """
```

### PriceCalculationService
```python
class PriceCalculationService:
    def calculate_price(
        self,
        obj: LocationObject,
        date_range: DateRange
    ) -> Price:
        """
        Рассчитать цену с учётом сезонности.
        Для каждого дня берётся цена из соответствующего ObjectPrice.
        """
```

### SpendService (Loyalty)
```python
class SpendService:
    def hold_points(self, wallet: Wallet, amount: Decimal, offer: Offer):
        """
        HOLD: Заморозить баллы перед оплатой.
        - balance_active -= amount
        - balance_pending += amount
        - Списание по FIFO
        """

    def redeem(self, wallet: Wallet, offer: Offer):
        """
        REDEEM: Подтвердить списание после успешной оплаты.
        - balance_pending -= amount
        """

    def reverse(self, wallet: Wallet, offer: Offer):
        """
        REVERSE: Вернуть баллы при неуспешной оплате.
        - Восстановить batches
        - balance_pending -= amount
        - balance_active += amount
        """
```

---

## АНТИПАТТЕРНЫ, КОТОРЫХ ИЗБЕГАЕМ

### Anemic Domain Model
**Плохо:**
```python
class Order:
    user_id: int
    status: str

# Логика в сервисе
class OrderService:
    def can_accept_offer(self, order, offer):
        return order.status == 'active' and offer.status == 'pending'
```

**Хорошо:**
```python
class Order:
    def can_accept_offer(self, offer: Offer) -> bool:
        return self.is_search_active and offer.is_pending

    def accept_offer(self, offer: Offer):
        if not self.can_accept_offer(offer):
            raise DomainException("Cannot accept offer")
        self._mark_search_completed()
        offer.approve()
```

### God Object
Разделяем Location и LocationObject вместо одного огромного класса.

### Shared Kernel
Контексты общаются через:
- Domain Events (async)
- Anti-Corruption Layer (для внешних систем)

---

## ЯЗЫК ДОМЕНА (UBIQUITOUS LANGUAGE)

| Термин | Описание |
|--------|----------|
| **Заказ (Order)** | Запрос пользователя на поиск жилья |
| **Предложение (Offer)** | Ценовое предложение вендора |
| **Бронирование (Booking)** | Подтверждённое предложение после оплаты |
| **Объект (LocationObject)** | Единица размещения (квартира, номер) |
| **Локация (Location)** | Место с несколькими объектами |
| **Вендор (Vendor)** | Владелец объектов |
| **Кошелёк (Wallet)** | Баланс бонусных баллов пользователя |
| **Батч (PointBatch)** | Партия начисленных баллов с датой сгорания |
| **Размещение (Placement)** | Географическая единица (город, район) |
| **Модерация (Check)** | Проверка объекта/вендора модератором |
| **Продвижение (Promotion)** | Платное поднятие объекта в выдаче |

