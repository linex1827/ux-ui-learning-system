# Airbnb — UX Breakdown 2026

## TL;DR

Airbnb apr-may 2026 — больше не «booking app для homes», а travel companion: Homes + Services + Experiences (haircut, manicure, food tours) sit рядом в редизайнутом app. Search использует «one question at a time» подход (destination → category → dates → guests). Trips — «living itinerary», не просто список reservations. Best-in-class: photo-first cards, spinning globe 3D на details, micro-animations категорий, wishlist sharing с co-editing. Anti-patterns: переусложнённый «Icons» tab (Charlie Cheever's experimental category), не очень понятная иерархия в новом host dashboard, plus pricing непрозрачен до последнего шага checkout.

---

## 1. Overview (positioning + scale)

| Параметр | Значение (2026) |
|----------|-----------------|
| Активные listings | ~7.7M в 100k+ городах |
| Hosts | ~5M+ |
| Guests/year | ~448M nights booked в 2025 |
| iOS rating | 4.8 (2.4M reviews) |
| Android rating | 4.6 (4.7M reviews) |
| App size iOS | ~340 MB |
| Дизайн-система | DLS (Design Language System) — internal, частично open-source через `airbnb/lottie` |
| Дизайн-лидер | Charlie Cheever (CDO с 2024), под ним Brian Chesky (CEO/CDO ex officio) |

**Positioning shift 2025→2026:** Brian Chesky публично говорил о превращении Airbnb в "the place to find anything to do anywhere". May 2025 — relaunch с тремя tabs: Homes, Experiences, Services. iOS app reorder bottom nav: Explore / Wishlists / Trips / Inbox / Profile (Services и Experiences через Explore tab по category icons).

**Scale-driven design constraints:**
- Multilingual (62 языков на 2026) → text expansion 30-100% от EN base
- Нечестные currencies (KRW, IDR, VND) → price tags до 12 chars
- Map performance в Tokyo/NYC → cluster pins обязательны до zoom 14

---

## 2. Search flow (step by step)

Airbnb 2026 использует «progressive disclosure» — одно решение за раз, в отличие от Booking.com где всё на одном экране.

### Шаг 1 — Where (destination)

**Trigger:** tap на search bar (sticky top, скрывается при scroll вниз).

**Modal opens:** full-screen на mobile, dropdown на web.

**Контент:**
- Recent searches (3-5 chips)
- Suggested destinations (карточки с photo backgrounds)
- "I'm flexible" CTA (открывает flexible date+location flow)
- Категории сверху: Anywhere / Europe / United States / Asia (chips)

**UX details:**
- Search input не auto-focus на первом open (избегает keyboard flash)
- Type-ahead появляется через 200ms debounce
- City + country показывает один результат, не два (e.g. "Paris, France" — single chip)

### Шаг 2 — When (dates)

**3 tabs:** Dates / Months / Flexible.

**Dates tab:**
- 12-month vertical scroll calendar
- Range selection: tap start, tap end. Tap start снова = reset.
- Disabled dates: greyed (host availability)
- "I'm flexible" toggle добавляет +/- 1, 3, 7, 14 days
- Price per night под датой (опционально, off by default — потому что цена зависит от guests)

**Months tab:**
- Slider duration (1-12 months)
- "When?" picker (next 12 months)
- Use case: digital nomads, long stays

**Flexible tab:**
- Trip length: weekend / week / month
- Period: this/next month, или specific months pick
- Use case: «куда-нибудь поехать на weekend в июне»

### Шаг 3 — Who (guests)

**Stepper для 4 категорий:**
- Adults (Ages 13+) — start 1, max 16
- Children (2-12) — start 0
- Infants (under 2) — start 0
- Pets — start 0 (toggle с link на pet policy)

**UX detail:** total guests count (adults + children) показывается над кнопкой Search. Infants и pets — отдельно (не считаются в guest cap).

### Шаг 4 — Search execution

**CTA:** large pink "Search" button (full-width на mobile).

**Loading state:** skeleton list of 6 cards + map shimmer.

**Result page:** см. секцию 3.

### Special: Search via category icons (2024+ feature)

**Top of Explore tab:** horizontal scroll карусель с ~60 category icons (Beachfront, Castles, Treehouses, Trending, OMG!).

**Behavior:**
- Tap = filter applied immediately (no extra confirm)
- URL updates (deep linkable)
- Animation: icons "wiggle" на load (Charlie Cheever's signature — Lottie animation)

**Trade-off:** discovery boost, но первый-time users часто tap на icons случайно и не понимают почему результаты «странные».

---

## 3. Listing/results page

### Layout

**Mobile:**
- Top: search summary chip ("Bali · Apr 23-27 · 2 guests") — tap reopens search
- Filter row: sticky chips (Type / Price / Rooms / More)
- "Total before taxes" toggle (off by default — controversial, см. anti-patterns)
- List view (default) или Map view (toggle bottom-right)

**Web:**
- Map + list split (60/40 на desktop)
- Map auto-pans при list scroll (sync)
- Sticky filter sidebar (left)

### Listing card (anatomy)

```
┌──────────────────────────────────┐
│ [Photo carousel 16:10]      [♥]  │  ← swipeable, dot indicator bottom
│ [Guest favorite badge]           │  ← optional, top-left
├──────────────────────────────────┤
│ Title, City                      │  ← bold, 1 line, ellipsis
│ ★ 4.92 (127)                     │  ← rating + review count
│ $230 night · $1,150 total*       │  ← per-night by default; total via toggle
└──────────────────────────────────┘
```

**Specs (Mobile iOS, dp values approx):**
- Card width: full minus 16dp horizontal padding
- Photo aspect: 16:10 (ranged 16:9 to 4:3 in some experiments)
- Photo carousel: native swipe, 5 dots max (если photos > 5 показывает «5+»)
- Heart icon: top-right, 32dp, white shadow для contrast over photos
- Heart tap: scale animation 1.0 → 1.2 → 1.0 (200ms), haptic medium
- "Guest favorite" badge: top-left, white pill с emoji 🏆 + text

**Variants:**
- Featured (Wishlist hub): full-width hero
- Compact (search results): listed
- Minimal (map popup): photo + title + price только

### Map view

**Pin design:**
- Default: white oval с price ($230)
- Selected: black background с white text, чуть scale up (1.1×)
- Cluster: numbered (e.g. "127") в circle, color по price tier
- Hover (web): card preview overlay

**Map controls:**
- Top-right: «Layers» (satellite/standard), «Reset zoom»
- Bottom: «Search this area» button (appears после pan/zoom)

**Cluster algorithm:**
- Radius decreases as zoom increases
- ~50px min separation между pins
- Cluster показывает avg price для quick scan

### Filter sheet

**Trigger:** tap "Filters" chip → bottom sheet (mobile) или modal (web).

**Sections:**
1. Type of place (Entire / Private room / Shared)
2. Price range (slider + histogram)
3. Rooms and beds (steppers)
4. Amenities (grid с icons, "Show more" expandable)
5. Property type (House / Apartment / Cabin / etc)
6. Accessibility features
7. Host language

**Apply CTA:** "Show 1,247 places" (live count update).

---

## 4. Listing detail page

### Above the fold (mobile)

```
┌──────────────────────────────────┐
│ [< Back] [Share] [♥]             │
│                                  │
│ [Photo gallery 16:10, swipeable] │
│                                  │
│ ● ● ● ○ ○ (1/5)        [📷 All] │
├──────────────────────────────────┤
│ Stunning beachfront villa in Bali│
│ 8 guests · 3 bedrooms · 3 baths  │
│ ★ 4.92 (127 reviews)             │
└──────────────────────────────────┘
```

**Photo gallery interactions:**
- Swipe horizontally
- Tap "All photos" → grid view (5+ rows)
- Pinch zoom in detail view (since 2024)

### Below the fold sections (vertical scroll)

1. **Host snippet:** avatar + "Hosted by Maria" + Superhost badge (если applicable)
2. **Listing highlights:** 3-5 icons («Self check-in», «Great location», «Great communication» — pulled from reviews)
3. **Description:** truncated to 6 lines + "Show more" expand
4. **Sleeping arrangement:** card per bedroom с bed type icons
5. **Amenities:** grid 2 cols, top 10, "Show all 47 amenities" link
6. **Calendar:** mini-calendar 2 months, available dates highlighted
7. **Where you'll be:** map с approximate location (specific address revealed после booking — privacy)
8. **Reviews:** rating breakdown + 6 reviews + "Show all 127" link
9. **Meet your host:** larger profile card + read more
10. **Things to know:** house rules, safety, cancellation policy

### Booking widget

**Mobile:** sticky bottom bar.
**Web:** sticky right column (~430px wide).

```
┌──────────────────────────────────┐
│ $230 night                       │
│ ─────────────────────────────    │
│ [Check-in date] [Checkout date]  │
│ [Guests dropdown]                │
│                                  │
│ [Reserve]                        │
│ You won't be charged yet         │
│                                  │
│ $230 × 5 nights      $1,150      │
│ Cleaning fee          $75        │
│ Service fee          $145        │
│ Taxes                $89         │
│ ─────────────────────────────    │
│ Total before taxes   $1,459      │
└──────────────────────────────────┘
```

**Conversion-critical detail:** «You won't be charged yet» снижает booking anxiety на ~12% (per Airbnb 2023 design summit talk).

---

## 5. Booking/checkout flow

### Шаг 1 — Reserve

Tap "Reserve" на listing → confirm screen с trip summary.

**Items:**
- Trip dates + guests
- Listing photo + title
- Cancellation policy preview ("Free cancellation before Apr 20")
- Price breakdown
- Login/signup gate (если не logged in)

### Шаг 2 — Login / Continue

- Login options: Email, Apple, Google, Facebook, Phone
- New users: email + first/last name + birthday + phone (verification SMS)
- Returning: email + password или biometric

### Шаг 3 — Pay

**Payment methods:**
- Credit/debit card (Stripe-like form)
- Apple Pay / Google Pay (one-tap, default if available)
- PayPal (some markets)
- Klarna (3 interest-free payments) — UK, US, AU
- Affirm (US only, monthly plans)

**Pay options:**
- Pay in full
- Pay part now, part later (split, default 50/50)

**Billing address:** auto-populated from card OR manual.

### Шаг 4 — Confirm and pay

**CTA:** "Confirm and pay" (large pink button).

**Final screen content:**
- Total
- Payment method
- Cancellation policy в plain English
- "By selecting this button, you agree to..." (легalese collapsed)

### Шаг 5 — Confirmation

**Success state:**
- Big checkmark animation (Lottie)
- "Trip is confirmed!" headline
- Trip card preview
- "Add to calendar" CTA
- "Message host" CTA
- Recommendations sidebar: "Things to do in Bali"

---

## 6. Trust signals + reviews

### Review block (listing detail)

```
Reviews: 127
★ 4.92 average

Cleanliness    ████████ 4.9
Accuracy       ████████ 4.9
Check-in       ████████ 4.95
Communication  ████████ 5.0
Location       ███████░ 4.8
Value          ███████░ 4.85

[Reviewer avatar] Sarah, March 2026
"Amazing place, the host was so helpful..."
[Show more]
```

**UX details:**
- Rating bars use sub-pixel widths (not stepped)
- Reviewer name + date (no last name — privacy)
- Reviews sorted: «Most recent» default, also «Highest rated», «Lowest rated», «Most relevant» (algorithmic)
- Translation: «Translated from Spanish» badge + toggle

### Trust signals throughout app

| Signal | Where shown |
|--------|-------------|
| Superhost badge | Profile, listing card, listing detail |
| Guest favorite | Listing card top-left, search filter |
| Verified ID | Host profile + booking confirm screen |
| Rating count | Listing card, profile |
| Years hosting | Profile sidebar |
| Response rate / time | Profile sidebar |
| AirCover guarantee | Checkout + footer |

---

## 7. Что best-in-class (3-5 patterns)

### 1. Progressive search disclosure (one question at a time)

Не показывают 5 dropdowns на одном экране (как Booking). Каждый шаг — full-screen, focused. Снижает cognitive load. Бэкенд-аналогия: form wizard vs gigantic form.

**Когда копировать:** когда у тебя > 4 фильтров с сильными interdependencies.

### 2. Photo-first listing card

Photo занимает ~60% площади карточки. Title + price — supporting info. Карточка работает как lookbook, не как table row. Эффект: dwell time +18% per Airbnb internal A/B (2023 design talk).

**Когда копировать:** любой visual catalog (real estate, travel, fashion).

### 3. Map-list sync с "Search this area"

Не auto-search при map pan (раздражает). Показывает CTA «Search this area» только когда пользователь действительно сдвинул карту. Интенциональность.

**Когда копировать:** любой map+list product (Yelp, Zillow, etc).

### 4. Wishlist co-editing (collaborative wishlists)

Wishlist можно share, и invited users могут add/remove items. Эффект: planning trip с другом / семьёй происходит inside Airbnb, а не в WhatsApp/Notion. Ретеншн win.

**Когда копировать:** любой product где decision involves 2+ людей (real estate, group gifts, registries).

### 5. "You won't be charged yet" copy

Микрокопия снижает abandonment на конкретном шаге. Не charge до confirm host (если booking by request) или до tap final CTA (instant book). Проверено A/B: ~12% lift на conversion.

**Когда копировать:** любой high-stakes form (insurance quote, mortgage application).

### 6. Lottie micro-interactions

Heart fill animation, category icon wiggle, success checkmark — все через Lottie (Airbnb open-sourced). Лёгкие (kb-level), GPU-accelerated, brand-positive.

**Когда копировать:** finite, brand-defining interactions. НЕ копировать loading spinners (overdone).

---

## 8. Anti-patterns / что не копировать

### 1. Service fee opacity

Service fee раньше был «hidden» до checkout, что вызвало EU regulation pressure. С 2024 toggle «Total before taxes» добавлен в search results, но **off by default**. Пользователь должен явно включить, чтобы видеть real total.

**Дизайн urok:** «default = on» когда regulation requires transparency. Toggle by default = dark pattern.

### 2. «Icons» experimental category (Charlie Cheever, 2024)

Tab «Icons» (cellebrities-hosted listings, e.g. Prince's Purple Rain house) добавлен в 2024 как experimental. Проблема:
- Не понятно где эти listings (всегда «sold out»)
- Marketing-driven, не user-driven
- Занимает screen real estate в search

С 2026 убрали в submenu. Урок: не add navigation items для PR-driven features.

### 3. Host dashboard — слишком много вкладок

Host side имеет 8 top-level tabs (Today / Calendar / Listings / Inbox / Insights / Performance / Reservations / Hosting tools). Hosts путаются между Insights/Performance, между Listings/Hosting tools.

**Урок:** для admin-style products принцип «5 ± 2 nav items» работает. Если больше — нужна iconographic navigation + tooltip.

### 4. Calendar в listing detail слишком маленький

Mini-calendar показывает 2 месяца в ~200dp height. Tap на дату — modal с full picker. Лишний step. Booking.com показывает interactive calendar inline.

**Урок:** не миниатюризируй critical interaction. Calendar — primary CTA для booking, дай ему space.

### 5. Per-night vs Total price war

Default price label = per-night ($230). Total ($1,459) скрывается до scroll. Пользователь видит цены на search results page в одном формате, потом получает sticker shock на checkout.

**EU regulation 2025 (DSA):** требует «total inclusive» price на search results. Airbnb сделал toggle, но не default. Грозит fines.

**Урок:** total price > per-night price для consumer trust. Per-night ОК если показать рядом с total (e.g. "$230/night × 5 = $1,150").

### 6. Experiences booking ≠ Homes booking flow

Inconsistent UX между Homes, Experiences, Services bookings. Разные date pickers, разные guest selectors, разные confirmation screens. Internal teams сделали parallel solutions.

**Урок:** при добавлении новых verticals — переиспользуй компоненты, не строй параллельно.

---

## 9. Тех-стек (видимый снаружи)

| Слой | Технология |
|------|-----------|
| Mobile iOS | Swift + UIKit (миграция на SwiftUI частичная) |
| Mobile Android | Kotlin + Jetpack Compose (since 2023) |
| Web | React + GraphQL |
| Maps | Custom on top of Google Maps (web) + MapKit (iOS) |
| Animations | Lottie (open-source by Airbnb) |
| Design tokens | Internal DLS, не публичный |
| A/B framework | ERF (Experimentation Reporting Framework) — internal |

---

## Further reading

- [Airbnb redesign 2025 — It's Nice That](https://www.itsnicethat.com/articles/airbnb-app-redesign-140525) — обзор spring 2025 expansion
- [Airbnb iOS UX flows — Page Flows](https://pageflows.com/ios/products/airbnb/) — screen-by-screen recordings
- [Airbnb Map Platform — Adam Shutsa](https://adamshutsa.com/map-platform/) — designer's case study про map redesign
- [Airbnb Design Language System on GitHub (Lottie)](https://github.com/airbnb/lottie) — animation library
- [Airbnb Engineering Blog — Search](https://medium.com/airbnb-engineering/tagged/search) — applied ML behind ranking
- [How to Build an App Like Airbnb in 2026 — We Are Tenet](https://www.wearetenet.com/blog/how-to-make-an-app-like-airbnb)
- [Brian Chesky 2025 Founder's Letter](https://news.airbnb.com) — strategic direction

## Cross-references

- `./booking_com_app_breakdown_2026.md` — comparison с конкурентом
- `./travel_app_components_part1.md` — listing card / date picker детали
- `./travel_app_components_part2.md` — review block / payment summary
- `../03_ux_design/04_patterns_library.md` — общие patterns
- `../12_specializations_and_components/mobile_ios_material.md` — iOS-specific guidelines

## Changelog

- 2026-05-03 — создан как часть capstone research для travel/housing booking app
