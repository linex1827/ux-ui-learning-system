# Page Flows — видео-записи real user journeys (2026-05-03)

## TL;DR

Page Flows (бывший Screenlane + Page Collective, ребрендинг 2024) — единственная reference-библиотека, фокусирующаяся на **видео-записях** реальных user flows из топ-апликаций (Booking, Disney, Sonos, Airbnb, Dropbox, Slack, Vimeo). 79 000+ screens, 20 000+ apps, 1262+ recorded flows. Pricing 2026: **$39/quarter** или **$99/year ($8.25/мес)** для individual, **$199/year** для team. Главная ценность — увидеть **interaction timing**, micro-animations и full context, который статические Mobbin-screens не передают. Critical для checkout/booking/onboarding research.

---

## 1. Что это (overview)

**Page Flows** ([pageflows.com](https://pageflows.com)) — design inspiration platform, специализирующаяся на **screen recordings с annotations**. В отличие от Mobbin (статические screenshots) и Refero (AI-driven static), Page Flows показывает:

- **Реальное video** прохождения flow (загрузка, transitions, hover states, error feedback)
- **Step-by-step annotations** в каждом видео (что произошло, почему важно)
- **Curated by category** (onboarding, checkout, signup, search, settings)
- **Email templates** (transactional emails real apps — welcome, abandoned cart, password reset)
- **UI elements** library поверх flow recordings

**История:** Screenlane (founded ~2018) и Page Collective merged в 2024 под брендом Page Flows. Это объясняет, почему «300K+ designers worldwide» в маркетинге — комбинированная аудитория двух tool'ов.

**Killer feature:** flow recordings показывают то, что нельзя увидеть в Mobbin — **timing, transitions, micro-interactions, real loading states, real error feedback**. Booking.com checkout flow на Page Flows = 3-минутное видео с 18 annotations vs 12 disconnected screens на Mobbin.

---

## 2. Scope и data (numbers)

На май 2026 (по pageflows.com pricing page):

| Метрика | Значение | Примечание |
|---------|----------|------------|
| Total recorded flows | **1262+** | Полные journeys end-to-end |
| Apps представлено | **20 000+** | Включая mid-market, не только FAANG |
| Total screens | **79 000+** | Frame-extract из видео + standalone |
| UI elements | **Unlimited search** | Buttons, modals, navigation, paywalls |
| Email templates | **Unlimited** | Transactional emails real apps |
| Update frequency | Weekly | Новые flows + re-records популярных |
| Free trial | $2.95 за 3 дня | Non-refundable, full access |
| Designers worldwide | 100 000+ (per marketing) | Combined Screenlane + Page Collective heritage |

**Структура контента (5 entrypoint'ов):**

```
Page Flows
├── User Flows         ← главное: video recordings (1262+)
│   ├── Onboarding
│   ├── Sign up / Login
│   ├── Checkout
│   ├── Search
│   ├── Settings
│   └── Cancellation / Refund (rare in alternatives!)
├── Screens            ← static frames из flows + standalones
├── UI Elements        ← atomic patterns
├── Email Templates    ← real transactional emails
└── Landing Pages      ← marketing pages, не product
```

**Notable companies featured (verified via Page Flows pricing page и reviews):** Booking, Disney, Sonos, Vimeo, Google, Airbnb, Dropbox, Slack, Notion, Linear, Stripe, Shopify, Apple Music.

---

## 3. Pricing 2026

**Источник:** [pageflows.com/pricing/](https://pageflows.com/pricing/) (verified май 2026).

### 3.1 Individual plans

| План | Цена | Per month | Что входит |
|------|------|-----------|------------|
| **Quarterly** | $39 / quarter | $13/мес | Full access, no team features |
| **Yearly** (popular) | **$99 / year** | **$8.25/мес** | Full access, **15% saving**, marked «Popular» |

### 3.2 Team plan

| План | Цена | Что входит |
|------|------|------------|
| **Team Annual** | **$199/year** for 3 users | Все Individual features + shared workspace, expandable до 10 seats |

### 3.3 Trial

- **$2.95 за 3 дня** full access
- Non-refundable
- Cancel перед окончанием → no charge
- **NB:** не free trial — есть минимальный barrier (anti-abuse)

### 3.4 Что включено в любой план

- Unlimited access к user flow recordings
- Unlimited email templates
- Unlimited screens + UI elements
- Enhanced search + filtering
- Batch download screens
- Unlimited bookmarks

### 3.5 Pricing сравнение

| Tool | Annual | Per month | Notes |
|------|--------|-----------|-------|
| Mobbin Pro | $168 | $14 | 600K screens, no video |
| **Page Flows** | **$99** | **$8.25** | **Video flows, narrower base** |
| Refero Pro | ~$120 (estimated) | ~$10 | AI/MCP integration |
| UX Archive Plus | $84 | $7 | Personal repository |
| Nicelydone | Free tier forever | $0 | SaaS only |

**Verdict:** Page Flows — самый дешёвый из платных «production reference» tools, но **уже** по scope. Не замена Mobbin — **дополнение**.

---

## 4. Когда использовать (use cases)

### 4.1 Когда Page Flows > Mobbin

| Сценарий | Почему Page Flows |
|----------|-------------------|
| Изучаю **checkout flow** топ-app'a | Видео показывает timing, validation feedback, payment errors |
| Хочу понять **onboarding rhythm** | Pacing — 3 экрана, или 7? Когда permission requests? |
| Анализирую **subscription paywall** | Animation, hover states, microcopy timing |
| Research **booking flow** Booking/Vrbo | См. секцию 8 — критично для travel project |
| Готовлю **critique** или client meeting | Показать видео > 8 screens на стене |
| Изучаю **email-to-app handoff** | Email templates + inflow в апликацию (rare combination) |

### 4.2 Когда Page Flows НЕ нужен

- Нужно **много** static patterns (Mobbin 6× больше base)
- Изучаю **mobile-first** apps (Page Flows слабее на mobile vs Mobbin)
- Хочу **SaaS dashboards** (Nicelydone лучше)
- Хочу **AI/agent integration** (Refero лучше)
- Bootstrap budget (Banani.co free; UX Archive free tier работающий)

### 4.3 Time-investment per use case

```
Pattern check (1 flow): 5-8 мин на видео + 3 мин annotations
Deep flow analysis: 15-25 мин (re-watch, screenshot, document)
Competitive analysis 5 apps: 1-1.5 часа
Per-feature research: 30-60 мин
```

---

## 5. Workflow practical (как backend-dev'у применить)

### 5.1 Booking flow research (canonical example для travel project)

**Задача:** изучить, как top travel apps решают «date selection → guest selection → payment → confirmation» flow.

**Page Flows workflow:**

```
1. Search «Booking» → находим Booking.com flow recordings
2. Open «Reservation flow» (3 мин видео + 12 annotations)
3. В parallel tabs: Vrbo (vacation rental), Airbnb (homes), Expedia (bundle)
4. Watch 4 видео sequentially → note differences:
   - Booking.com: aggressive urgency badges + timer
   - Vrbo: cancellation policy upfront
   - Airbnb: trust signals (host info inline)
   - Expedia: multi-product checkout (hotel+car+flight)
5. Document в Figma/Notion: 5-column comparison table
6. Identify 3 best patterns для своего travel app
```

**Output:** не «вот красивая картинка», а structural understanding **why each app made each choice**.

### 5.2 Email + onboarding handoff workflow

Уникальная фича Page Flows — **email templates + flows together**.

```
1. Open Email Templates → search «welcome email»
2. Find Slack welcome email
3. Cross-reference: Page Flows → Slack onboarding flow
4. Map: какой email инициирует какой in-app step
5. Insight: лучшие apps делают email = первая step онбординга
```

Это уровень insight'а, который backend-dev мог пропустить (думая что email — backend territory). Senior UX designer владеет этим integrated view.

### 5.3 Critique-prep workflow

Для каждого design decision на критике:

```
- 1 video reference из Page Flows показать
- 2 screen references из Mobbin показать
- 1 academic source из NN/g или Baymard

= structurally defensible argument
```

Page Flows здесь — **emotional resonance** (видео > статика).

### 5.4 Не забывайте про **Cancellation flows**

Cancellation/refund flows — **rare** в Mobbin (curators недокаптивают), но есть в Page Flows. Для travel/housing project это **критично** (cancellation policy = key UX decision). Найдите Vrbo/Airbnb/Booking cancellation videos обязательно.

---

## 6. Сравнение с альтернативами

| Аспект | Page Flows | Mobbin | Refero | UX Archive | Nicelydone |
|--------|------------|--------|--------|------------|------------|
| **Format** | **Video recordings** | Static screens | Static + AI | Static | Static |
| **Annotations** | **Yes, per-step** | Limited (comments) | Structured metadata | User notes | — |
| **Update freq** | Weekly | Weekly | Weekly | Community | Weekly |
| **Email templates** | **Yes** | — | — | — | — |
| **Mobile coverage** | Medium | **High (60%)** | Medium | iOS-focus | Low |
| **Web coverage** | **High (60%)** | Medium (30%) | High | Low | High (SaaS) |
| **Pricing/year** | **$99 / $199 team** | $168 / $480/seat | ~$120 | $84 / $144 | Free + paid |
| **Best for** | **Booking/checkout/onboarding** | Industry-wide patterns | AI-augmented research | Personal pattern repos | SaaS work |

**Stack recommendation:** **Mobbin + Page Flows** — стандартный mid-market dual stack, $267/year. Покрывает 80% UX research needs.

---

## 7. Limitations / red flags

### 7.1 Известные ограничения

- **Меньше apps чем Mobbin** — 20K vs 1150 (apps), но Mobbin curates сильнее, а Page Flows захватывает long-tail. Numbers misleading.
- **Video filesize нагрузка** — каждое видео = MB-уровни data; на slow connection painful.
- **No Figma plugin** — нельзя просто paste в Figma, как в Mobbin. Workflow = manual screenshot из видео.
- **Trial $2.95** не free — friction для casual evaluation.
- **Search slabee чем Mobbin** — особенно при cross-pattern queries.

### 7.2 Pricing red flags

- **$2.95 trial non-refundable** — даже если не понравилось.
- **3-user team minimum** — для duo-designers (2 человека) приходится платить за 3 seat.
- **Нет student discount** (vs Mobbin 50% × 2 года, Refero 40%).

### 7.3 Workflow red flags

- **Аnnotations иногда устарелые** — flow re-recorded, аннотации не обновлены. Verify date в углу видео.
- **Email templates static** — нельзя test responsive variants или dark mode.
- **No API/MCP** — purely manual browsing. Если нужно automation — Refero (см. [`./refero_research_tool.md`](./refero_research_tool.md)).
- **Region-bias** — большинство US/EU apps. Asian apps (Klook, Grab) представлены меньше чем в Mobbin.

### 7.4 Когда Page Flows точно НЕ нужен

- Bootstrap budget < $100/year на reference tools (используй Banani + UX Archive free tier)
- Только static screens нужны (Mobbin сильнее)
- Pure SaaS work (Nicelydone дешевле и шире)

---

## 8. Travel/housing app applicability (это user's project)

Page Flows — **must-have для travel/booking project**, потому что booking flow — это процесс, который статичные screenshots **передают плохо**.

### 8.1 Specific Page Flows resources для travel

| URL | Что там |
|-----|---------|
| [pageflows.com/airbnb/](https://pageflows.com/airbnb/) | Airbnb iOS app flow examples |
| [pageflows.com/web/products/airbnb/](https://pageflows.com/web/products/airbnb/) | Airbnb web UX patterns |
| [pageflows.com/b2b/airbnb/](https://pageflows.com/b2b/airbnb/) | Airbnb host (B2B) flows |
| [pageflows.com/resources/vrbo-booking/](https://pageflows.com/resources/vrbo-booking/) | Vrbo booking deep dive (article + flow) |

### 8.2 Critical flows для capture (week 7-8 LEARNING_PATH)

**Watch & document каждый:**

1. **Airbnb date selection** — slide bottom sheet, calendar, flexible vs exact dates
2. **Booking.com search → results → property → booking** — full happy path, ~4 min video
3. **Vrbo cancellation flow** — почему важен upfront cancellation policy
4. **Hopper price prediction** — graph interaction, alert setup
5. **Tripadvisor reviews → booking handoff** — social proof inflow
6. **Klook activity time slot selection** — group sizing, availability
7. **Expedia bundle (flight + hotel)** — multi-product checkout complexity

**Метрика готовности:** к концу week 8 backend-dev должен уметь **рисcketch** каждый из этих flows на бумаге без подсматривания. Это и есть «насмотренность».

### 8.3 Specific patterns to extract

- **Urgency/scarcity messaging** (Booking.com timing, font size, color of «X people viewing»)
- **Trust signals placement** (host info, reviews, awards — где, в каком порядке)
- **Date picker UX** (5+ apps comparison — sliding, modal, inline, calendar density)
- **Photo gallery interaction** (swipe, tap-to-expand, fullscreen)
- **Map vs List view toggle** (button placement, transition animation)
- **Filter sheet pattern** (bottom sheet vs full screen vs sidebar)
- **Confirmation/post-booking flow** (email + push + in-app)

### 8.4 Integration с Mobbin workflow

```
Mobbin: «вот 240 booking screens — обзор» (breadth)
Page Flows: «вот как Booking.com их связывает в 4-min flow» (depth + timing)

= integrated understanding patterns
```

**Без Page Flows:** видишь screens, не понимаешь почему они в этом порядке.

---

## Further reading

- [Page Flows pricing](https://pageflows.com/pricing/) — verified май 2026
- [Page Flows team pricing](https://pageflows.com/team-pricing/) — $199/year for 3
- [Page Flows User Flow examples](https://pageflows.com/user-flow/) — categorized library
- [Page Flows UI/UX examples](https://pageflows.com/ui-ux-design/) — pattern entry-point
- [Vrbo booking flow analysis](https://pageflows.com/resources/vrbo-booking/) — для travel project
- [Trustpilot reviews of Page Flows](https://www.trustpilot.com/review/pageflows.com) — independent feedback

## Cross-references

- [`./mobbin_deep_dive.md`](./mobbin_deep_dive.md) — primary tool, Page Flows complement
- [`./refero_research_tool.md`](./refero_research_tool.md) — AI/MCP-альтернатива (без видео)
- [`./ux_archive_pattern_repo.md`](./ux_archive_pattern_repo.md) — community-driven альтернатива
- [`../01_foundation/ux_ui_tools_landscape_2026.md`](../01_foundation/ux_ui_tools_landscape_2026.md) — карта 11 слоёв, Page Flows в L0
- [`../03_ux_design/user_flows.md`](../03_ux_design/user_flows.md) — теория user flows которую Page Flows показывает на видео
- [`../03_ux_design/interaction_patterns.md`](../03_ux_design/interaction_patterns.md) — patterns extracted из видео
- [`../02_ux_research/baymard_institute_2026.md`](../02_ux_research/baymard_institute_2026.md) — academic research vs reference browsing

## Changelog

- 2026-05-03 — создан
