# Travel/Housing App — Capstone Playbook

## TL;DR

End-to-end practical playbook для capstone проекта (week 9-10): travel/housing app. От research до case study, через design system, prototype и A/B-ready prod build. Не теория — рабочая последовательность с file references, конкретными tools, временными бюджетами. Backend-dev с 10 yrs читает это как architecture spec: входы / выходы / dependencies каждой фазы.

---

## 1. Project overview

### Что строится

Travel/housing app — booking-first product, по сложности conversational flow эквивалентен `Airbnb / Booking.com / Vrbo`. Объём capstone — **достаточно для middle-portfolio**, не для production launch.

**Минимальный feature set:**

| Feature | Screens | Critical path |
|---|---|---|
| Search (destination + dates + guests) | 1 home + 1 search modal | ✓ |
| Results list + map toggle | 1 list + 1 map | ✓ |
| Listing detail | 1 photo carousel + amenity + reviews + booking widget | ✓ |
| Date + guest picker | 2 modals | ✓ |
| Checkout (3-step) | 3 screens (details / payment / confirmation) | ✓ |
| Trips dashboard | 1 list + 1 detail | ~ |
| Auth (email/social) | 2 screens | ~ |
| Settings + profile | 2 screens | — |

**Total: 8-10 «hero» screens** + edge states (empty / error / loading / 0-results) для каждого. По сути ~25 unique frame files в Figma.

### Target user

Один primary persona (не три!). Backend-dev должен выбрать **узкую нишу**, не «все туристы»:

- **Option A (рекомендуется):** Digital nomad / remote worker — ищет stays 1-3 месяца. Use case: «Lisbon на октябрь, $1500-2500/мес, fast WiFi обязательно, недалеко от coworking».
- **Option B:** Family travelers — weekend escapes для семей с детьми. Use case: «Найти cabin в 2-3 hours drive от дома, 2 спальни, есть hot tub».
- **Option C:** Business traveler — short stays (1-3 ночи), близко к office, late check-in. Use case: «Berlin Mitte, 3 ночи, прямой бронь без deposit».

**Почему один persona:** middle-портфолио должно показать depth, не breadth. Один persona = более глубокие decisions, понятная case study.

### Business model assumption

Для design decisions важно понимать **business model** (это меняет UX dramatically):

- **Marketplace (Airbnb)** — host content + commission. UX: trust signals (verified host, reviews, photos), wishlist sharing, host-to-guest messaging.
- **OTA aggregator (Booking)** — hotel inventory + commission. UX: urgency tactics, loyalty program, price comparison, fast rebooking.
- **Vacation rental (Vrbo)** — entire homes only, family-skewed. UX: bedroom counts, suitability filters (kid-friendly, accessible), longer stays.

**Для capstone выбери ONE.** Иначе UX patterns конфликтуют.

### Time budget

| Phase | Days | Hours |
|---|---|---|
| 1. Research | 1 | 6-8 |
| 2. IA + flows | 1 | 6-8 |
| 3. Wireframes | 2 | 12-16 |
| 4. Design system | 2 | 12-16 |
| 5. High-fidelity screens | 3 | 18-24 |
| 6. Prototype + interactions | 1 | 6-8 |
| 7. Accessibility + testing | 1 | 6-8 |
| 8. Code prototype | 1 | 6-8 |
| 9. Case study writing | 1 | 6-8 |
| **Total** | **13 days** | **78-104 hrs** |

Это **2-week capstone** (week 9-10 LEARNING_PATH). Если backend-dev работает full-time на основной job — растянется на 3 недели реально.

---

## 2. Research phase

**Цель:** не «придумать дизайн», а собрать корпус **proven patterns** + identify **anti-patterns** конкретного домена.

### 2.1. Mobbin — primary source

**Setup:** Mobbin Pro $25/мес (3-day free trial хватит на capstone, потом cancel).

**Что искать:**

| Search query | Что collect | Как использовать |
|---|---|---|
| `airbnb` | 50+ screens — search, results, listing, booking flow | Reference для marketplace UX |
| `booking` | 50+ screens — same flow, OTA-style | Anti-patterns (urgency, dark patterns) |
| `vrbo` | 30+ screens | Vacation rental specifics |
| `travel` (category) | 200+ apps в категории | Discovery — что есть в нише |
| `date picker mobile` | 30+ patterns | Calendar UX (один из тяжёлых компонентов) |
| `map filter` | 20+ patterns | Map+list dual UX |
| `checkout flow` | 50+ patterns (не только travel) | Universal checkout patterns |

**Workflow:**
1. Создай Mobbin board «Capstone Research» — добавь 80-120 screenshots.
2. Каждый screenshot — **annotate в Figma** (не Mobbin): что используешь, почему, что делать иначе.
3. Не «inspiration board» — **decision board**. Каждый screen = одно UX-решение.

**Cross-ref:** [`../08_reference_libraries/mobbin_deep_dive.md`](../08_reference_libraries/mobbin_deep_dive.md) — workflow, advanced filtering.

### 2.2. Page Flows — flow analysis

**Setup:** Page Flows $30/мес (single sub) или free tier (limited).

**Что искать:**
- `Airbnb signup flow` — onboarding (email vs OAuth, what's required upfront)
- `Booking checkout flow` — 7-step видео разбор
- `Vrbo guest checkout` — comparison
- `Hopper booking` — non-traditional UX

**Workflow:**
1. Watch **3-5 full flow videos** (5-10 мин each)
2. **Note timestamp anti-patterns** — где user struggle, где friction, где success
3. **Sketch your flow** в FigJam — **before** looking at competitor flows. Then compare.

**Cross-ref:** [`../08_reference_libraries/page_flows_user_journeys.md`](../08_reference_libraries/page_flows_user_journeys.md).

### 2.3. Refero — research-grade

**Setup:** Refero free tier хватает на capstone.

**Использовать для:**
- **Filter patterns** — Refero categorizes by feature, проще чем Mobbin при специфическом запросе
- **Empty states** — Mobbin рендерит populated screens; Refero чаще captures edge cases

**Cross-ref:** [`../08_reference_libraries/refero_research_tool.md`](../08_reference_libraries/refero_research_tool.md).

### 2.4. Baymard Institute — guidelines

**Setup:** Premium $129/мес (если бюджет) или free articles.

**Critical reads (free):**
- [Top 10 Design Mistakes in Travel Booking](https://baymard.com/blog/) — 11/100 sites pass
- [Date Picker Usability](https://baymard.com/blog/date-picker-usability)
- [Mobile E-commerce Form Filling](https://baymard.com/blog/mobile-form-input-fields)

**Premium (если есть):**
- 788 e-commerce guidelines — 200+ применимы к travel checkout
- Travel benchmark — Booking, Airbnb, Expedia, Hotels.com scores per UX criterion

**Что extract:**
- 15-20 must-comply guidelines для booking flow (date picker, payment, confirmation)
- 5-10 anti-patterns которые **избегать**

**Cross-ref:** [`../02_ux_research/baymard_institute_2026.md`](../02_ux_research/baymard_institute_2026.md).

### 2.5. Competitive teardowns

Этот проект уже имеет ready-to-use breakdowns:

- [`./airbnb_app_breakdown_2026.md`](./airbnb_app_breakdown_2026.md) — Airbnb UX pattern by pattern
- [`./booking_com_app_breakdown_2026.md`](./booking_com_app_breakdown_2026.md) — Booking.com (anti-patterns + best-in-class search)
- [`./agoda_expedia_vrbo_breakdown.md`](./agoda_expedia_vrbo_breakdown.md) — comparative analysis
- [`./tripadvisor_hopper_breakdown.md`](./tripadvisor_hopper_breakdown.md) — non-traditional UX (Hopper price prediction, TripAdvisor reviews-first)

**Workflow:**
1. Read all 4 breakdowns end-to-end — **2-3 hours total**
2. Extract «universal patterns» (что есть везде) vs «differentiators» (что unique у каждого)
3. Decide: твой product = closer to which competitor's UX philosophy?

**Output этой phase:**

```
research-deliverable/
├── mobbin-board.fig (80-120 annotated screenshots)
├── page-flows-notes.md (3-5 flows analyzed)
├── baymard-guidelines.md (15-20 guidelines extracted)
├── competitor-decisions.md (your position vs Airbnb/Booking/Vrbo)
└── research-summary.md (1-pager — что узнал, что использовать)
```

**Time:** 1 day = 6-8 hrs (не растягивай! research can eat all time).

---

## 3. IA + flows

**Цель:** прежде чем Figma — sitemap + 3 critical user flows на whiteboard / в FigJam.

### 3.1. Information architecture

**Что выкладывается:**

```
App
├── Home (search-first или discovery-first?)
├── Search → Results
│   ├── List view
│   └── Map view
├── Listing detail
│   ├── Photo carousel
│   ├── Amenities
│   ├── Reviews
│   ├── Host info (если marketplace)
│   ├── Map
│   └── Booking widget (sticky)
├── Booking flow (3-step)
│   ├── Trip details
│   ├── Payment
│   └── Confirmation
├── Trips
│   ├── Upcoming
│   ├── Past
│   └── Cancelled
├── Wishlist (опционально)
├── Profile
│   ├── Account
│   ├── Payment methods
│   └── Settings
└── Auth (signin / signup / forgot)
```

**Decision points для IA:**

| Choice | Option A | Option B | Trade-off |
|---|---|---|---|
| Bottom nav tabs | 4 (Search / Trips / Inbox / Profile) | 5 (+ Wishlist) | 4 = cleaner; 5 = больше discovery |
| Map vs List | Toggle button | Split-screen | Toggle = mobile-first; split = tablet/web |
| Auth gating | Required signup перед booking | Guest checkout | Required = retention; guest = conversion |
| Search UI | Modal (Airbnb-style) | Sticky form (Booking-style) | Modal = focus; sticky = quick re-search |

**Tool:** [FigJam](https://www.figma.com/figjam/) — free tier хватает, **используй sticky notes + connectors** для IA tree.

**Альтернативы:** [Whimsical](https://whimsical.com/) (free 4 boards), [FlowMapp](https://flowmapp.com/) (free 1 project), [Miro](https://miro.com/) (free 3 boards).

**Cross-ref:**
- [`../03_ux_design/information_architecture.md`](../03_ux_design/information_architecture.md) — IA fundamentals
- [`../07_design_tools/flowmapp_sitemaps.md`](../07_design_tools/flowmapp_sitemaps.md) — sitemap-specific tool
- [`../07_design_tools/whimsical_flowcharts_mindmaps.md`](../07_design_tools/whimsical_flowcharts_mindmaps.md) — Whimsical для IA

### 3.2. User flows (3 critical)

**Flow 1: Search → Book** (happy path, ~70% of usage)

```
Home
  → Tap search
  → Modal: Where? → When? → Who?
  → Results (list view)
  → Filter (price + guests)
  → Tap listing
  → Photo carousel
  → Read amenities + reviews
  → Tap "Reserve" (sticky CTA)
  → Step 1: Confirm dates + guests
  → Step 2: Add payment
  → Step 3: Confirmation
  → Trips (auto-redirect after 3s)
```

**Flow 2: Browse → Save → Compare** (discovery, ~20% usage)

```
Home (curated discovery — нет search)
  → Tap collection (e.g. "Beachfront homes")
  → Browse 10-15 listings
  → Save 3 to wishlist (heart icon)
  → Open wishlist
  → Compare 3 (date check, price)
  → Tap one → enter book flow
```

**Flow 3: Trip management** (returning user, ~10% usage)

```
Trips tab
  → Upcoming → tap trip
  → Trip detail (dates, address, host contact, cancellation policy)
  → Action: "Message host" → opens chat
  OR Action: "Cancel" → confirms refund policy → confirms cancel
```

**Tool:** FigJam или [Overflow](https://overflow.io/) для interactive flows.

**Cross-ref:**
- [`../03_ux_design/user_flows.md`](../03_ux_design/user_flows.md) — flow diagram fundamentals
- [`../07_design_tools/overflow_user_flows.md`](../07_design_tools/overflow_user_flows.md) — Overflow specific
- [`../10_analytics_experimentation/funnel_design_for_booking_apps.md`](../10_analytics_experimentation/funnel_design_for_booking_apps.md) — funnel implications

**Output этой phase:**

```
ia-flows/
├── sitemap.figjam (1 board)
├── flow-1-search-book.figjam
├── flow-2-discover-save.figjam
├── flow-3-trip-mgmt.figjam
└── ia-decisions.md (rationale per choice)
```

**Time:** 1 day = 6-8 hrs.

---

## 4. Wireframes + prototype

**Цель:** low-fidelity скелеты всех screens **до** того как тратить время на visual polish. Boring grayscale — feature, не bug.

### 4.1. Wireframe principles

- **Greyscale only.** Никаких цветов. Boxes + text + simple icons.
- **Real text, не lorem.** Если listing card — пиши «Beachfront Villa, Bali — $230/night». Это влияет на typography decisions.
- **All states.** Default + empty + error + loading + success. Backend-dev edge case mindset = твоё преимущество.
- **Annotate decisions.** Side comments в Figma: «map pin clusters > 50 listings», «date picker допускает only forward dates».

### 4.2. Figma setup для wireframes

**File structure:**

```
Capstone — Wireframes (Figma file)
├── Page: Cover (project intro)
├── Page: Wireframes
│   ├── Frame: Search flow (5-7 frames)
│   ├── Frame: Listing detail (3 frames)
│   ├── Frame: Booking checkout (4 frames)
│   ├── Frame: Trips (3 frames)
│   └── Frame: Edge states (10+ frames)
├── Page: Components (reusable wireframe blocks)
└── Page: Notes (decisions, questions)
```

**Tools setup:**
- Auto Layout с самого начала (даже на wireframe stage — экономит время на rework)
- Variables: `wf-grey-100/300/500/700/900` (5 greys), `wf-radius-sm/md/lg`, `wf-spacing-1/2/3/4/6/8`
- Components for: Header, BottomNav, ListingCard wireframe, FormField, Button

### 4.3. Booking calendar — обязательно ProtoPie

Standard Figma prototyping не справляется с date range selection (двойной tap, hover state, disabled dates, range visualization). Для **этого одного** компонента — ProtoPie.

**Setup:**
- ProtoPie Free (limited) — 3 prototypes, no triggers
- ProtoPie Pro $13/мес — нужен для capstone (один месяц)

**Что моделировать:**
- Tap start date → highlights start
- Tap end date → fills range
- Tap start снова → resets
- Disabled dates (host availability) — не tappable, greyed
- Months scroll (12 vertical scroll calendar)

**Альтернатива:** [Framer](https://framer.com/) free tier — code-based, можно реальный calendar собрать.

**Cross-ref:**
- [`../03_ux_design/wireframing_prototyping.md`](../03_ux_design/wireframing_prototyping.md) — fidelity ladder
- [`../07_design_tools/protopie_advanced_prototypes.md`](../07_design_tools/protopie_advanced_prototypes.md) — ProtoPie deep
- [`../07_design_tools/prototyping_tools.md`](../07_design_tools/prototyping_tools.md) — comparison

**Output этой phase:**

```
wireframes/
├── capstone-wireframes.fig (Figma)
├── booking-calendar.pie (ProtoPie file)
└── wireframe-decisions.md (key UX choices made)
```

**Time:** 2 days = 12-16 hrs.

---

## 5. Design system mini

**Цель:** не «production DS», а **достаточно для capstone** — tokens + 8-10 components + 1 theme. Будет частью portfolio.

### 5.1. Foundation: tokens

**Setup в Figma:**

Figma Variables (бесплатно с late 2023). Создай 4 collections:

**Collection 1: Primitives**

```
color/
  blue/100..900 (9 stops)
  red/100..900
  green/100..900
  yellow/100..900
  gray/100..900
  white, black

dimension/
  4, 8, 12, 16, 20, 24, 32, 40, 48, 64, 80, 128

radius/
  none, sm (4), md (8), lg (12), xl (16), full (9999)
```

**Collection 2: Semantic** (alias to primitives)

```
color-bg/
  default = white
  subtle = gray/50
  muted = gray/100

color-text/
  primary = gray/900
  secondary = gray/600
  tertiary = gray/400
  inverse = white
  brand = blue/600
  danger = red/600
  success = green/600

color-border/
  default = gray/200
  hover = gray/300
  focus = blue/500

color-action/
  primary-bg = blue/600
  primary-text = white
  secondary-bg = white
  secondary-text = gray/900
```

**Collection 3: Component-level** (alias to semantic)

```
button/
  primary-bg = color-action/primary-bg
  primary-text = color-action/primary-text
  ...

input/
  bg = color-bg/default
  border = color-border/default
  focus-border = color-border/focus
  ...
```

**Collection 4: Modes** (light + dark theme via mode switching)

**Cross-ref:**
- [`../05_design_systems/design_tokens.md`](../05_design_systems/design_tokens.md) — DTCG standard
- [`../05_design_systems/dtcg_design_tokens_2026_state.md`](../05_design_systems/dtcg_design_tokens_2026_state.md) — текущий state
- [`../05_design_systems/atomic_design.md`](../05_design_systems/atomic_design.md) — mental model

### 5.2. Components — minimum viable set

| Component | Variants | Hours |
|---|---|---|
| Button | 4 styles × 3 sizes × 5 states (60 perms) | 4 |
| Input (text/email/password) | 3 types × 3 states | 2 |
| Select / Dropdown | 1 + states | 2 |
| Checkbox + Radio | 4 states each | 1 |
| ListingCard | 4 layouts (grid/list/map-pin/wishlist) × 3 states | 6 |
| MapPin | 3 types (default/cluster/selected) | 1 |
| DatePicker | range / single / disabled / loading | 4 |
| GuestSelector | stepper + collapsed + expanded | 2 |
| FilterChip | default/selected/disabled | 1 |
| BottomNav | 4 tabs × 2 states | 1 |
| Header (search) | scrolled/expanded | 1 |
| Modal/Sheet | 3 sizes | 2 |
| **Total** | | **27 hrs** |

**Realistic для 2 days = 12-16 hrs:** возьми top 8 (Button / Input / ListingCard / MapPin / DatePicker / GuestSelector / BottomNav / Modal). Остальное — на ходу.

### 5.3. Реальные DS для inspiration

- [`../05_design_systems/airbnb_dls_dna_evolution.md`](../05_design_systems/airbnb_dls_dna_evolution.md) — Airbnb DLS
- [`../05_design_systems/spotify_encore_mcp_first_ds.md`](../05_design_systems/spotify_encore_mcp_first_ds.md) — modern DS
- [`../05_design_systems/shopify_polaris_evolution.md`](../05_design_systems/shopify_polaris_evolution.md) — e-commerce DS

**Не копируй прямо** — слишком сложно. Бери mental model.

### 5.4. Travel-specific components

[`./travel_app_components_part1.md`](./travel_app_components_part1.md) и [`./travel_app_components_part2.md`](./travel_app_components_part2.md) — **уже готовые specs** для 14 travel components:

Part 1: ListingCard, MapPin, PriceTag, DatePicker, GuestSelector, FilterChip, AmenityIcon
Part 2: ReviewCard, HostCard, BookingWidget, TripCard, PhotoCarousel, ChatBubble, EmptyState

**Бери specs as-is** — adapt к своему style.

**Output этой phase:**

```
design-system/
├── capstone-ds.fig (Figma library)
│   ├── Page: Foundation (tokens visualized)
│   ├── Page: Components
│   └── Page: Examples (component in context)
├── token-specs.md (если экспортируешь via Tokens Studio)
└── ds-readme.md (как использовать DS, governance lite)
```

**Time:** 2 days = 12-16 hrs.

---

## 6. Visual design

**Цель:** перевести wireframes → high-fidelity, используя свой DS.

### 6.1. Typography

**Recommendation:** **2 families max.**

- **Display + body:** [Inter](https://rsms.me/inter/) — free, hyper-legible, 9 weights. Default choice 2026.
- **Альтернатива brand:** [Geist](https://vercel.com/font) (Vercel), [General Sans](https://www.fontshare.com/fonts/general-sans) (free), [Söhne](https://klim.co.nz/retail-fonts/soehne/) ($) — paid но beautiful.
- **Numerical (если price-heavy):** Inter + tabular-nums feature OR [JetBrains Mono](https://www.jetbrains.com/lp/mono/).

**Type scale (modular, 1.25 ratio):**

```
display: 48 / 60 / 72 (page titles, hero)
h1: 32 / 40
h2: 24 / 32
h3: 20 / 28
body-lg: 18 / 28
body: 16 / 24
body-sm: 14 / 20
caption: 12 / 16
```

**Line-height = 1.5x font-size** для body, 1.2-1.3x для headings.

**Cross-ref:** [`../04_ui_design/typography.md`](../04_ui_design/typography.md).

### 6.2. Color palette

**Decision: travel/housing apps tend to:**
- **Marketplace (Airbnb-style):** rosey-pink / coral primary (warm, lifestyle)
- **OTA (Booking-style):** strong blue (corporate, trust)
- **Adventure (Hopper):** purple gradients (whimsical)

**Для capstone — выбери ONE personality.** Обоснуй в case study.

**Token structure (apply to your DS Collection 2 «Semantic»):**

| Token | Marketplace | OTA | Adventure |
|---|---|---|---|
| brand-primary | `coral/600` (#FF5A5F) | `blue/600` (#003580) | `purple/600` (#7C3AED) |
| brand-secondary | `teal/500` | `yellow/400` | `pink/400` |
| accent-success | `green/500` | `green/500` | `green/500` |
| accent-danger | `red/500` | `red/500` | `red/500` |
| accent-warning | `yellow/500` | `yellow/500` | `yellow/500` |

**OKLCH** (modern color space) — используй [oklch.com](https://oklch.com/) для генерации accessible palettes. Преимущество над HSL: perceptually uniform.

**Contrast checks (mandatory):**
- Body text on bg: ≥ 4.5:1 (WCAG AA)
- Large text (18+pt) on bg: ≥ 3:1
- UI elements (icons, borders): ≥ 3:1

Используй [Stark plugin](https://www.getstark.co/) в Figma — runs contrast check on selection.

**Cross-ref:**
- [`../04_ui_design/color_theory.md`](../04_ui_design/color_theory.md)
- [`../06_accessibility/contrast_typography_a11y.md`](../06_accessibility/contrast_typography_a11y.md)

### 6.3. Spacing system

**8pt grid:**

```
Spacing tokens:
xs = 4, sm = 8, md = 16, lg = 24, xl = 32, 2xl = 48, 3xl = 64
```

**Применение:**
- Inside button: padding 12 (vertical) + 24 (horizontal)
- Между card-elements: 16
- Между sections: 32-48
- Page margins (mobile): 16-20

**Cross-ref:** [`../04_ui_design/layout_grids_spacing.md`](../04_ui_design/layout_grids_spacing.md).

### 6.4. Visual hierarchy

Backend-dev typical issue: всё выглядит «equal weight». Решение — **3 visual layers per screen:**

- **Primary** (1 element) — what user MUST see/do (e.g. «Reserve» button on listing detail)
- **Secondary** (2-4 elements) — supporting info (price, dates, rating)
- **Tertiary** (rest) — context (host name, amenities, breadcrumb)

Tools для hierarchy:
- **Size:** primary 16-24pt, secondary 14-16pt, tertiary 12-14pt
- **Color:** primary high-contrast brand, secondary high-contrast neutral, tertiary medium-contrast neutral
- **Weight:** primary 600-700, secondary 500-600, tertiary 400

**Cross-ref:**
- [`../04_ui_design/visual_hierarchy.md`](../04_ui_design/visual_hierarchy.md)
- [`../04_ui_design/design_principles.md`](../04_ui_design/design_principles.md)

**Output этой phase:**

```
high-fidelity/
└── capstone-hifi.fig (Figma)
    ├── Page: Cover + style guide
    ├── Page: Search flow (8 frames)
    ├── Page: Listing detail (3 frames)
    ├── Page: Checkout (4 frames)
    ├── Page: Trips (3 frames)
    └── Page: Edge states (10+ frames)
```

**Time:** 3 days = 18-24 hrs.

---

## 7. Booking flow detailed UX

Это **critical path** для travel app. Backend-dev должен дать максимум attention. Baymard research shows: **88% travel apps fail на checkout.**

### 7.1. Baymard top 15 must-comply guidelines

1. **Show price breakdown line by line** before submit. Never «$1,250 total» без detail.
2. **Persist date + guest selection** через все checkout steps. User не должен заново вводить.
3. **Allow cancellation policy view** прямо в checkout (modal или expanding section). Не ссылка наружу.
4. **Pre-fill returning user details** (если auth есть). 60% checkout time = re-typing same info.
5. **One-page checkout > multi-step** для simple bookings (2-3 nights). Multi-step = только для complex (groups, special requests).
6. **Show total above payment fields**, не только в summary sidebar.
7. **Display security trust signals** near payment (PCI badge, lock icon, supported cards).
8. **Inline validation errors** для card number, CVV, expiry. Не «submit → red banner».
9. **Disable submit button** during processing с spinner — иначе double-submit, double-charge.
10. **Confirmation page** — reservation #, dates, address, host contact ALL visible. Email тоже отправь, но не полагайся.
11. **Allow guest checkout** если возможно (no signup). 35% conversion uplift.
12. **Save card for future** opt-in (not opt-out) с clear language.
13. **Currency switching** в header, не buried в settings.
14. **Mobile keyboard types:** number для phone, email для email, default для name. Trivial но 50% сайтов fail.
15. **Cancel/back at every step** не destructive (не теряет filled data).

**Source:** [Baymard checkout guidelines (free articles)](https://baymard.com/blog/topics/checkout) + Premium 200+ guidelines.

**Cross-ref:** [`../02_ux_research/baymard_institute_2026.md`](../02_ux_research/baymard_institute_2026.md).

### 7.2. Anti-patterns (избегать)

- **Pre-checked add-ons** (insurance, breakfast, transport). EU GDPR-violation в большинстве cases. Booking.com известен этим.
- **Urgency theater**: «Booked 12 times today» если число fake. Lawsuit risk + trust loss.
- **Drip pricing** — показ цены без taxes/fees, потом surprise на checkout. Now illegal in EU (2024 directive).
- **Confirm-shaming** на cancel: «Are you sure? You'll lose [benefit]». Plain "Cancel reservation" + "Keep reservation" — fine.
- **Sticky CTA перекрывает content** на mobile при scroll. Если sticky — semi-transparent при scroll, full opacity при stop.
- **Forced account creation** перед просмотром listings (Vrbo guilty). Block 30%+ users immediately.
- **Saved card auto-charge** для re-bookings без explicit prompt.

### 7.3. Microinteractions для booking flow

- **Date picker:** smooth scroll к выбранному месяцу при open. Subtle bounce при tap.
- **Guest stepper:** disabled "+" если max reached, с tooltip объясняющим why.
- **Price calc update:** animate новый total при change dates/guests (< 200ms transition).
- **Submit button:** spinner inline, label change «Reserve» → «Confirming...» → «Confirmed!».
- **Confirmation:** confetti / check animation 1-2sec, потом auto-redirect на trip detail.

**Cross-ref:**
- [`../03_ux_design/microinteractions_principles.md`](../03_ux_design/microinteractions_principles.md)
- [`../03_ux_design/forms_inputs.md`](../03_ux_design/forms_inputs.md)
- [`../03_ux_design/empty_error_loading_states.md`](../03_ux_design/empty_error_loading_states.md)
- [`../10_analytics_experimentation/funnel_design_for_booking_apps.md`](../10_analytics_experimentation/funnel_design_for_booking_apps.md)

---

## 8. Accessibility

**Цель:** capstone должен pass **WCAG 2.1 AA** + EAA 2025 ready. Это hiring differentiator для backend-dev'а.

### 8.1. Stark — primary tool

Stark plugin для Figma. Проверяет:
- Contrast (auto-flags failures)
- Color blindness simulation (8 types)
- Touch target size (≥ 44×44pt iOS, ≥ 48×48dp Android)
- Focus order (для prototype)

**Setup:** [Stark Pro](https://www.getstark.co/) free 14-day trial. Capstone fits в free.

**Workflow:**
1. Run Stark contrast check на каждом page после high-fidelity готов
2. Fix all "fails" — usually text-on-background или icon-on-background
3. Run color blind sim — особенно protanopia (red-green) и deuteranopia
4. Document fixes в case study

### 8.2. axe DevTools

axe plugin для browser (если делаешь code prototype). Free.

**Что catches:**
- Missing alt text
- Improper heading hierarchy
- Form labels not associated with inputs
- ARIA misuse
- Keyboard trap risks

**Cross-ref:**
- [`../06_accessibility/wcag_principles.md`](../06_accessibility/wcag_principles.md)
- [`../06_accessibility/accessibility_testing_tools.md`](../06_accessibility/accessibility_testing_tools.md)
- [`../06_accessibility/keyboard_screenreader_aria.md`](../06_accessibility/keyboard_screenreader_aria.md)

### 8.3. Screen reader test

Минимум проверь VoiceOver (iOS) на 3 critical screens:

1. **Search modal** — все form fields announced? Date picker accessible?
2. **Listing detail** — photo carousel labelled? Reviews readable in order?
3. **Checkout step 2** — payment form fully announced? Errors read aloud?

**Setup:** iPhone + VoiceOver (Settings → Accessibility → VoiceOver). 30 мин practice prior.

**Cross-ref:** [`../06_accessibility/screen_readers_voiceover_talkback_nvda.md`](../06_accessibility/screen_readers_voiceover_talkback_nvda.md).

### 8.4. EAA 2025 compliance

European Accessibility Act applies к digital products in EU since June 2025. Travel apps — **explicitly covered**. Capstone-level compliance:

- [ ] All interactive elements keyboard-accessible
- [ ] Focus indicators visible (≥ 2px outline contrast 3:1)
- [ ] Forms have programmatic labels
- [ ] Error messages associated with fields
- [ ] No content relies solely on color (use icons + text)
- [ ] Captions/transcripts for video content (если есть)
- [ ] Reduce-motion preference respected

**Cross-ref:** [`../06_accessibility/eaa_2025_compliance.md`](../06_accessibility/eaa_2025_compliance.md).

**Output этой phase:**

```
accessibility/
├── stark-audit.pdf (Stark report)
├── axe-results.json (если code prototype)
├── voiceover-test-notes.md
└── a11y-checklist.md (WCAG 2.1 AA + EAA — what passes, what doesn't)
```

**Time:** 1 day = 6-8 hrs.

---

## 9. Prototype testing

**Цель:** validate с **5+ real users** через Maze. Цена unmoderated тестирование = $0-99/мес.

### 9.1. Maze setup

**Free tier:** 3 active projects, 3 tasks per project, unlimited testers. Хватает на capstone.

**Workflow:**
1. Connect Figma file → Maze (one-click integration)
2. Define 5 tasks (см. ниже)
3. Generate share link → distribute (Twitter, Reddit r/usability_testing, friends)
4. Wait 48-72 hrs → review results

### 9.2. 5-task script

**Task 1: Search**
- *Mission:* «Find a place to stay in Lisbon for next weekend, 2 guests, under $200/night.»
- *Success:* User reaches results screen with correct filters applied.
- *Time benchmark:* < 60 sec.

**Task 2: Compare listings**
- *Mission:* «Из first 5 results, выбери место с лучшим rating и просмотри photos.»
- *Success:* User opens listing detail, scrolls through photo carousel.
- *Time:* < 90 sec.

**Task 3: Read reviews**
- *Mission:* «Узнай, что guests говорят про cleanliness this place.»
- *Success:* User finds reviews section, scrolls / filters reviews.
- *Time:* < 45 sec.

**Task 4: Book**
- *Mission:* «Забронируй on the first night you're available, добавь note для host.»
- *Success:* User completes 3-step checkout (test mode — fake card OK).
- *Time:* < 3 min.

**Task 5: Cancel**
- *Mission:* «Cancel your reservation.»
- *Success:* User finds Trips → Cancel flow.
- *Time:* < 60 sec.

**Maze metrics autocollects:**
- Success rate per task (target: ≥ 70%)
- Avg time per task
- Misclick rate
- Heatmap of tap locations
- Drop-off funnel

### 9.3. Что делать с findings

**Pattern:** обычно у backend-dev's prototype — **2-3 task-blocking issues** при first test. Это normal.

**Action:**
1. Fix top 3 issues (≤ 4 hrs work)
2. Re-test (Maze ре-shareable link)
3. Document «before / after» в case study

**Cross-ref:**
- [`../02_ux_research/usability_testing.md`](../02_ux_research/usability_testing.md) — methodology
- [`../07_design_tools/research_tools.md`](../07_design_tools/research_tools.md) — Maze + alternatives

**Output этой phase:**

```
testing/
├── maze-task-results.pdf
├── findings-summary.md (top 5 issues + fixes)
└── before-after-screens.fig (visual diff)
```

**Time:** 1 day = 6-8 hrs (24-72 hrs wait для testers, but active work small).

---

## 10. Code prototyping

**Цель:** перейти от Figma к **runnable code prototype** одного flow. Это hugely differentiator backend-dev'а в дизайнерском portfolio.

### 10.1. Tool choice — v0 by Vercel

**Why v0:**
- Free tier (limited generations / mes)
- Generates React + shadcn/ui — modern stack backend-dev знает
- Output — production-ready code (Tailwind, TypeScript)
- Deploy to Vercel one-click

**Альтернативы:**

| Tool | Output | Free tier | Best for |
|---|---|---|---|
| [v0.dev](https://v0.dev) | React + shadcn | 200 messages/mo | Flexible, code-first |
| [Bolt.new](https://bolt.new) | Full app (React/Vue/Astro) | 10 messages/day | Complete app в browser |
| [Lovable](https://lovable.dev) | React + Supabase | 5 messages/day | App + backend |
| [Figma Make](https://figma.com) | React | $16/mo (Pro req) | Figma-native |

**Recommendation для capstone:** v0 (free + best React quality).

### 10.2. Workflow

**Не пытайся cloning ALL screens.** Возьми **1 critical flow** (search → results → listing → booking step 1).

```
1. Open v0 → "Build a travel booking search results page with map toggle, 
   filter sidebar, listing cards. Use shadcn/ui. Travel/housing context."
2. Iterate prompts (3-5 rounds) пока не выглядит близко к Figma
3. Export as code → put in GitHub
4. npm install → run locally → screenshot for portfolio
5. Deploy via Vercel free → live demo URL
```

**Time investment:** 4-6 hrs total.

### 10.3. Storybook (optional, advanced)

Если хочешь показать **DS in code** — Storybook хост components.

**Setup:**
1. `npx storybook init` в Next.js project
2. Один story per component (Button, Input, ListingCard)
3. Deploy via Vercel → public URL для portfolio

**Cross-ref:**
- [`../09_ai_design_tools/v0_vercel_react_ui.md`](../09_ai_design_tools/v0_vercel_react_ui.md)
- [`../09_ai_design_tools/bolt_new_lovable.md`](../09_ai_design_tools/bolt_new_lovable.md)
- [`../09_ai_design_tools/ai_tools_comparison_2026.md`](../09_ai_design_tools/ai_tools_comparison_2026.md)
- [`../07_design_tools/storybook_chromatic_workflow.md`](../07_design_tools/storybook_chromatic_workflow.md)
- [`../07_design_tools/handoff_devmode_storybook.md`](../07_design_tools/handoff_devmode_storybook.md)

**Output этой phase:**

```
code-prototype/
├── github-repo (linked в case study)
├── vercel-live-demo (URL)
├── storybook-deployed (optional, URL)
└── code-prototype-screenshots/
```

**Time:** 1 day = 6-8 hrs.

---

## 11. Analytics setup

**Цель:** показать «I know how to measure UX, не just design it». Backend-dev — это твоё territory.

### 11.1. PostHog free tier

**Why PostHog:**
- Free: 1M events/mo, 5K replays/mo, unlimited users
- Open source — selfhost option
- All-in-one: events + replays + heatmaps + feature flags + funnels

**Setup для code prototype:**
1. Sign up posthog.com
2. `npm install posthog-js`
3. Init в `_app.tsx` с your project key
4. Track key events (см. ниже)

### 11.2. Booking funnel events

```typescript
// Стандартные events для booking funnel:
posthog.capture('search_initiated', { destination, dates, guests })
posthog.capture('results_viewed', { count, filters_applied })
posthog.capture('listing_clicked', { listing_id, position })
posthog.capture('listing_detail_viewed', { listing_id, time_on_screen })
posthog.capture('booking_started', { listing_id, total_price })
posthog.capture('payment_step_reached', { listing_id })
posthog.capture('booking_confirmed', { listing_id, payment_method })
posthog.capture('booking_abandoned', { step, reason })
```

**Funnel в PostHog dashboard:**
```
search_initiated → results_viewed → listing_clicked → 
booking_started → payment_step_reached → booking_confirmed
```

Покажи в case study какой dropoff на каждом шаге, как ты бы оптимизировал.

### 11.3. Альтернативы для portfolio mention

Backend-dev должен знать **landscape** даже если не используешь все:

| Tool | Best for | Free tier |
|---|---|---|
| PostHog | All-in-one | 1M events/mo |
| Amplitude | Product analytics depth | 10M events/mo |
| Mixpanel | Funnel analysis | 20M events/mo |
| Hotjar | Heatmaps + recordings | 35 sessions/day |
| FullStory | Session replay enterprise | Demo only |
| Statsig | Feature flags + experiments | 1M events/mo |

**Cross-ref:**
- [`../10_analytics_experimentation/posthog_all_in_one.md`](../10_analytics_experimentation/posthog_all_in_one.md)
- [`../10_analytics_experimentation/funnel_design_for_booking_apps.md`](../10_analytics_experimentation/funnel_design_for_booking_apps.md)
- [`../10_analytics_experimentation/analytics_landscape_2026.md`](../10_analytics_experimentation/analytics_landscape_2026.md)

**Output этой phase:**

```
analytics/
├── posthog-dashboard-screenshot.png (funnel visualized)
├── events-spec.md (что трекаешь и почему)
└── analytics-takeaways.md (если есть real users — findings)
```

**Time:** 4-6 hrs (включено в other phases).

---

## 12. Case study writing

**Цель:** **главный portfolio artifact.** Не Figma file — story decisions. Hiring managers читают это first.

### 12.1. Structure (1500-2000 words)

```
# [Project Name]
*Subtitle: «A booking app for digital nomads»*

[Hero image: 3-4 высоко-fidelity screens collaged]

## Context
- 2-3 sentences: что built, для кого, why
- 1 sentence: твоя role («solo designer, 2 weeks»)

## Problem
- 1 paragraph: pain point persona faces
- 1 paragraph: existing solutions failure (briefly Airbnb/Booking weaknesses)

## Research (200-300 words)
- Mobbin study findings (3-5 bullet patterns)
- Page Flows analysis (1-2 competitor flows you analyzed)
- Baymard guidelines applied (top 5)
- Persona definition (one persona, not three)

## Design decisions (400-600 words)
- IA choice and why (e.g. «4 tabs not 5»)
- Search UX choice (modal vs sticky)
- Booking flow steps (3-step rationale)
- 2-3 specific component decisions с before/after или alternative considered

## Visual design (200-300 words)
- Color palette + reasoning (1 paragraph)
- Typography choice (1 paragraph)
- DS approach (mini DS, tokens, components count)

## Prototype + testing (200-300 words)
- Maze test: 5 tasks, results
- Top 3 findings + how fixed
- Before/after screens

## Accessibility (100-200 words)
- WCAG 2.1 AA passes
- Stark audit results
- VoiceOver test summary

## Code prototype (100-200 words)
- v0 + React + shadcn
- Live demo link
- GitHub link

## Outcomes (100 words)
- Key takeaways
- What you'd do differently
- What's next (if продолжишь — what version 2 looks like)

[Footer: full screen designs at the end, не inline]
```

### 12.2. Writing tips для backend-dev

**Don't:**
- Walls of text
- "I created..."  «I designed...» «I made...» — repetitive
- Generic statements: «User-centered approach»
- Show every screen
- Assume reader knows tools (briefly mention Figma, ProtoPie, v0)

**Do:**
- Visual breaks every 100 words (image / quote / heading)
- Specific decisions: «I chose 4 tabs because Airbnb's 5-tab approach showed 8% lower discoverability в их 2024 redesign A/B test»
- Trade-offs explicit: «I considered guest checkout but chose required signup для retention; in v2 I'd test guest checkout А/B»
- Include 1-2 «what didn't work» — shows critical thinking
- Numbers when possible: «80 Mobbin screenshots analyzed», «12 Maze testers», «3 round of iterations»

### 12.3. Hosting

**Options:**
- **Read.cv** — clean, designer-friendly, free
- **Notion (public page)** — backend-dev'у comfortable, looks fine
- **Custom Next.js на Vercel** — extra credit, shows DE skills
- **Behance** — большая audience но cluttered
- **Personal portfolio site** — best long-term

**Recommendation:** Read.cv для capstone (1 day setup) + plan для personal site post-job-hunt.

**Cross-ref:**
- [`../13_career/case_study_writing.md`](../13_career/case_study_writing.md)
- [`../13_career/portfolio_structure.md`](../13_career/portfolio_structure.md)
- [`../13_career/portfolio_for_design_engineer.md`](../13_career/portfolio_for_design_engineer.md)
- [`../13_career/design_engineer_career_path.md`](../13_career/design_engineer_career_path.md)

**Output этой phase:**

```
case-study/
├── case-study.md (1500-2000 words)
├── hero-image.png (collage of 3-4 screens)
├── before-after-images/
├── final-screen-designs/ (10-15 high-res PNG)
└── readcv-published-link
```

**Time:** 1 day = 6-8 hrs writing + 2-3 hrs visual prep.

---

## Red flags для capstone

- **Pinning down scope late.** Скоп должен быть locked в день 1. Если «hmm, может добавить chat feature» в день 8 — disaster.
- **Tool churn.** Не switch from Figma to Penpot mid-project. Не switch from v0 to Bolt mid-prototype.
- **Skipping research phase.** «Я знаю travel apps» — 60% backend-dev's капстона fail because they skip Mobbin research и build с памяти.
- **Pixel-perfect on day 1 wireframes.** Wireframes должен быть ugly. Spending 2 days на «pretty» wireframes = wasting half budget.
- **No accessibility until end.** Контраст и focus states закладываются в DS, не «patched» в финале.
- **Case study последним днём.** Это 8-12 часов работы — bake into schedule, не «I'll write quickly после».
- **Comparing себя с senior portfolios.** Твой capstone — middle-level. Behance топ-portfolios — 5-10 yrs designers.

---

## Further reading

- [Airbnb Design — case study examples](https://airbnb.design/case-studies/) — gold standard
- [Refactoring UI — Hierarchy chapter](https://www.refactoringui.com/) — Wathan + Schoger
- [Baymard — Travel/Booking UX research (free articles)](https://baymard.com/blog/topics/travel-booking)
- [Mobbin — Travel category 200+ apps](https://mobbin.com/browse?platform=ios&category=travel)
- [Read.cv — designer portfolios examples](https://read.cv/explore)
- [Brad Frost — Atomic Design (book free)](https://atomicdesign.bradfrost.com/)

## Cross-references

- [`./airbnb_app_breakdown_2026.md`](./airbnb_app_breakdown_2026.md) — Airbnb pattern reference
- [`./booking_com_app_breakdown_2026.md`](./booking_com_app_breakdown_2026.md) — Booking.com pattern reference
- [`./travel_app_components_part1.md`](./travel_app_components_part1.md) — 7 critical components specs
- [`./travel_app_components_part2.md`](./travel_app_components_part2.md) — 7 more components specs
- [`../02_ux_research/baymard_institute_2026.md`](../02_ux_research/baymard_institute_2026.md) — Baymard methodology
- [`../05_design_systems/atomic_design.md`](../05_design_systems/atomic_design.md) — DS mental model
- [`../06_accessibility/wcag_principles.md`](../06_accessibility/wcag_principles.md) — WCAG 2.1 AA
- [`../09_ai_design_tools/v0_vercel_react_ui.md`](../09_ai_design_tools/v0_vercel_react_ui.md) — v0 workflow
- [`../10_analytics_experimentation/funnel_design_for_booking_apps.md`](../10_analytics_experimentation/funnel_design_for_booking_apps.md) — funnel design
- [`../13_career/case_study_writing.md`](../13_career/case_study_writing.md) — case study structure

## Changelog

- 2026-05-03 — создан в Phase 1 reorg как central reference для capstone (week 9-10 LEARNING_PATH). End-to-end playbook от research до case study, 12 sections, ~600 строк.
