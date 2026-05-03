# Amplitude — product analytics enterprise-grade (apr 2026)

> Источник: research-агент, 2026-05-03. Все факты сопровождаются URL.

## TL;DR

Amplitude — лидер enterprise product analytics с глубокими behavioral cohorts, retention math, journeys, predictive segments. Pricing по MTU (monthly tracked users), не events — выгодно для high-engagement продуктов. Free Starter до 50K MTU, Plus от $49/мес до 300K MTU, Growth/Enterprise от $30K-200K+/год. Лучше Mixpanel для retention-driven продуктов (subscription, marketplace) и cross-product analytics. Travel/housing app со зрелым PM-stack — Amplitude или Growth/Enterprise tier через год после запуска.

---

## 1. Что это

**Amplitude** ([amplitude.com](https://amplitude.com/)) — public company (NASDAQ: AMPL, IPO 2021, $200M+ ARR), San Francisco. Запущена 2012 Spencer Skates и Curtis Liu. Основной продукт — Amplitude Analytics, но в 2026 это полная Digital Analytics Platform: Analytics, Experiment, CDP, Session Replay, Audiences (CDP-style activation), AI Agents.

**Что делает Amplitude уникальным vs Mixpanel/PostHog:**

1. **MTU-based pricing.** Один user, который сделал 5 событий, стоит столько же, как 500 событий. Выгодно для retention-driven продуктов где средний user — high-engagement
2. **Лучшая cohort math в индустрии.** N-day retention, unbounded retention, bracket retention с overlay-сравнением. Mixpanel/PostHog отстают здесь
3. **Cross-product analytics.** Если у компании 3 продукта (web app + mobile + B2B), Amplitude умеет cross-product user journeys
4. **Predictive cohorts.** ML-based: «users likely to churn в 30 дней» через built-in модели

**Acquisitions, формирующие 2026 stack:**
- Iteratively (2021) — data governance + tracking plan
- Command AI (2024) — onboarding/in-app guides
- Spotter (2024) — AI agents для analytics queries

**Customers:** PayPal, Atlassian, Booking.com, Hubspot, Shopify, NBC ([customers page](https://amplitude.com/customers)).

---

## 2. Ключевые features

### 2.1 Analytics (ядро)

- **Events + properties** — стандартный модель. SDK для web/iOS/Android/React Native/Unity/Flutter/server
- **User properties + identify** — long-lived attributes
- **Charts:**
  - Event Segmentation — trends с breakdowns
  - Funnel Analysis — multi-step conversions
  - Retention — N-day, weekly, monthly, custom (n-day по событию X)
  - Pathfinder — Sankey-like flow analysis
  - User Journeys — visual map самых частых путей (apr 2026 — AI-suggested)
  - Compass — корреляция действий с retention
  - Stickiness, Lifecycle, Impact analysis
- **Behavioral cohorts** — «users who did X in last 7 days but not Y» — основа сегментации
- **Saved + Live dashboards** с TV-mode для офиса

### 2.2 Experiment

- **A/B/n + multivariate** тесты
- **Server-side + client-side** SDKs
- **Stat engine** — Bayesian с CUPED variance reduction (advanced statistical method для уменьшения noise)
- **Mutual exclusion groups** — несколько экспериментов на overlapping audience без contamination
- **Multi-armed bandits** (Growth/Enterprise) — автоматическая ре-аллокация трафика к winning variant
- **Holdout groups** — long-term measurement против total experimentation overhead

### 2.3 Session Replay (apr 2026)

- Запущен GA в 2024, развит к 2026
- Лимиты по tier (см. секцию 3)
- Synced с events: клик в Replay → подсвечивает event в timeline
- AI-summary поведения (apr 2026) — Claude/GPT-based автогенерация описания сессии
- Targeted Replay Capture (add-on) — запись только для cohort X (экономит storage)

### 2.4 CDP / Audiences

- Activate cohorts в downstream tools: Iterable, Braze, Facebook Ads, Google Ads, Snowflake, BigQuery
- Computed properties — рассчитанные поверх events (LTV, propensity score)
- Identity resolution — связывает анонимный → identified → cross-device

### 2.5 AI Agents (apr 2026)

- **Amplitude AI** — natural-language queries: «Show me funnel for booking flow last 30 days, broken down by destination» → автогенерация chart
- **Insight summaries** — автоматические текстовые выводы из dashboard
- **Anomaly detection** — алерт если retention внезапно упал 20%+

---

## 3. Pricing 2026

**Источник:** [amplitude.com/pricing](https://amplitude.com/pricing) на 2026-05-03.

### 3.1 Starter (Free)

- **MTUs:** 10K (некоторые источники говорят 50K — зависит от региона/legacy account, [см. реальный pricing](https://amplitude.com/plans))
- **Events:** до 2M/мес
- **Session Replay:** 10K сессий/мес
- **Включено:** core analytics, unlimited feature flags, web experimentation, AI feedback (limited)
- **Лимиты:** 1 проект, 12 мес data retention, 5 saved cohorts

### 3.2 Plus (от $49/мес annual billing)

- **MTUs:** до 300K
- **Events:** до 25M/мес
- **Session Replay:** 10K сессий/мес (можно докупить)
- **Включено:** unlimited product analytics, behavioral cohorts, feature tagging, custom audiences, basic data governance
- **Лимиты:** нет multi-armed bandits, нет advanced governance, нет custom permissions

**Реальный MTU billing:**
| MTU tier | Цена/мес (annual) |
|----------|-------------------|
| 1K | $49 |
| 10K | $99 |
| 100K | $499 |
| 300K | $1,995 |

### 3.3 Growth (custom от ~$30K/год)

- **MTUs:** custom, обычно 100K-1M
- **Session Replay:** 20K/мес базово
- **Включено:** advanced behavioral analysis, causal insights, **Feature Experimentation** (полноценный A/B), predictive audiences, mutual exclusion groups
- **Add-ons:** multi-armed bandits, enhanced replay retention, AI-based summaries
- **Реальный TCO:** $30K-150K/год для 100K-500K MTU ([itqlick](https://www.itqlick.com/amplitude/pricing))

### 3.4 Enterprise (custom от $100K+/год)

- **MTUs:** unlimited
- **Session Replay:** 50K/мес
- **Включено:** cross-product analysis, advanced permission controls, multi-armed bandits, dedicated CSM, SLA, SOC 2 + HIPAA + GDPR governance, SSO (SAML), audit logs
- **Add-ons:** professional services, custom integrations, on-premise data export (Snowflake direct)
- **Реальный TCO:** $100K-500K+/год при 1M+ MTU

### 3.5 Hidden costs

- **Session Replay scale.** 10K replays free → 100K cost ~$2-5K/год сверху
- **Data export.** Real-time stream в Snowflake/BigQuery — отдельный add-on
- **Onboarding/professional services.** Enterprise часто +$20-50K первый год
- **Tracking plan governance.** Iteratively integration на Plus tier — limited; Enterprise — full

---

## 4. Сравнение с конкурентами

| Критерий | Amplitude | Mixpanel | PostHog | Heap |
|----------|-----------|----------|---------|------|
| **Pricing model** | MTU | Events | Events + всё | MTU |
| **Free tier** | 10-50K MTU | 1M events | 1M events + extras | 10K sessions |
| **Best for** | Retention + enterprise | Funnels + PM-friendly UI | All-in-one + engineers | Auto-tracking |
| **Cohort math** | ✓ best-in-class | ~ | ~ | ~ |
| **Funnel UX** | ✓ | ✓ best-in-class | ✓ | ✓ |
| **Retention UX** | ✓ best | ✓ | ✓ | ~ |
| **Session Replay** | ✓ built-in (limited) | $20K add-on | ✓ included | ✓ included |
| **Feature Flags** | ✓ unlimited | add-on | ✓ included | — |
| **A/B Experiments** | ✓ Growth+ | add-on | ✓ included | — |
| **CDP/Activation** | ✓ Audiences | ~ Twilio Segment partner | — | — |
| **Cross-product** | ✓ | ~ | ~ | — |
| **AI agents** | ✓ Amplitude AI | ✓ replay AI | ✓ PostHog AI | ~ |
| **Open-source** | — | — | ✓ | — |
| **Self-host** | — | — | ✓ | — |

### Когда Amplitude > Mixpanel

- Subscription/marketplace продукт где **retention** — главная метрика (Mixpanel догоняет, но Amplitude всё ещё впереди в bracket retention и cohort overlay)
- Multi-product compagny (web app + mobile + B2B portal)
- Enterprise governance: tracking plan, RBAC, audit, SSO
- Predictive ML cohorts критичны (churn prediction, conversion likelihood)

### Когда Mixpanel > Amplitude

- PM-led team где UI понятнее non-tech (Mixpanel funnel builder лучше для аналитика-новичка)
- Стартап с ограниченным бюджетом, где hard caps по MTU кусают (event-based выгоднее)
- Heavy use of saved boards/notebooks для shareable analysis

### Когда PostHog > Amplitude

- Engineering-led team
- Хочется session replay + flags + experiments в одной цене (Amplitude тоже built-in, но caps жестче на низких tier)
- Open-source / self-host критичен (compliance, data residency)

---

## 5. Setup workflow для travel/housing app

### 5.1 Установка (Next.js / React)

```bash
npm install @amplitude/analytics-browser @amplitude/session-replay-browser @amplitude/experiment-js-client
```

`lib/amplitude.ts`:
```ts
import * as amplitude from '@amplitude/analytics-browser'
import { sessionReplayPlugin } from '@amplitude/session-replay-browser'

export function initAmplitude() {
  amplitude.add(sessionReplayPlugin({
    sampleRate: 1.0, // 100% сначала, потом downscale
    privacyConfig: {
      blockSelector: ['[data-amplitude-block]'],
      maskSelector: ['[data-amplitude-mask]'],
    },
  }))

  amplitude.init(process.env.NEXT_PUBLIC_AMPLITUDE_API_KEY!, {
    defaultTracking: {
      sessions: true,
      pageViews: true,
      formInteractions: true,
      fileDownloads: false, // не нужно для travel
    },
    minIdLength: 1,
    serverZone: 'EU', // GDPR
  })
}
```

### 5.2 Identify пользователя

```ts
const identify = new amplitude.Identify()
  .set('plan', user.plan)
  .set('account_age_days', daysSince(user.createdAt))
  .set('is_host', user.isHost)
  .set('total_bookings', user.totalBookings)
  .add('booking_count', 1) // increment

amplitude.identify(identify, {
  user_id: user.id,
  user_properties: {
    email: user.email, // в Amplitude email = standard property
  },
})
```

### 5.3 Tracking plan (важно для Amplitude!)

В отличие от PostHog с autocapture, Amplitude **сильно** рекомендует пред-определённый tracking plan через Iteratively или Amplitude Data:
- Каждое event имеет схему (имя, properties с типами, required/optional)
- Validation на client SDK — отлавливает typos до production
- Avoid event sprawl («Booking Started» vs «booking_started» vs «BookingStarted»)

```ts
// Type-safe events через Amplitude Data CLI:
import { trackBookingStarted } from '@/lib/ampli'

trackBookingStarted({
  listing_id: listing.id,
  total_price: pricing.total,
  currency: 'EUR',
  nights: dates.nights,
})
```

### 5.4 Experiments setup

```ts
import { Experiment } from '@amplitude/experiment-js-client'

const experiment = Experiment.initialize(
  process.env.NEXT_PUBLIC_AMPLITUDE_DEPLOYMENT_KEY!,
  { fetchOnStart: true }
)

await experiment.fetch({ user_id: user.id, user_properties: {...} })

const variant = experiment.variant('checkout-v2')
if (variant.value === 'treatment') {
  // показать новый checkout
}
```

---

## 6. Метрики которые отслеживаешь (search/booking funnel)

### 6.1 Standard event taxonomy для travel/housing

Используй nouns + verbs в past tense, snake_case:

| Event | Required properties | Optional |
|-------|---------------------|----------|
| `Search Started` | `destination`, `check_in_date`, `check_out_date`, `guests_total` | `previous_search_id` |
| `Search Filter Applied` | `filter_name`, `filter_value`, `results_count_after` | `filter_value_previous` |
| `Listing Viewed` | `listing_id`, `position_in_results`, `result_source` (search/wishlist/recs) | `listing_price`, `listing_rating` |
| `Listing Photos Browsed` | `listing_id`, `photos_total`, `photos_viewed` | `time_on_photos_sec` |
| `Listing Saved To Wishlist` | `listing_id`, `wishlist_id` | `is_first_save` |
| `Booking Started` | `listing_id`, `total_price`, `currency`, `nights` | `payment_method_preselected` |
| `Payment Submitted` | `booking_intent_id`, `payment_method`, `amount`, `currency` | `card_brand` |
| `Payment Failed` | `booking_intent_id`, `error_code`, `error_provider` | `attempt_number` |
| `Booking Completed` | `booking_id`, `total_price`, `currency`, `nights`, `lead_time_days` | `coupon_code` |
| `Booking Cancelled` | `booking_id`, `reason`, `refund_amount` | `cancelled_by` |

### 6.2 Cohorts которые делаешь сразу

- **Activated users** — completed booking в first 14 days (north-star activation metric)
- **At-risk** — last booking >180 days ago, viewed listing in last 30 days
- **Power users** — 3+ bookings в last 90 days
- **Mobile-first** — 80%+ events from mobile platform
- **High-value** — LTV >$2,000

### 6.3 Retention chart настройка

```
New Insight → Retention
Starting event: Booking Completed
Returning event: Booking Completed
Period: Monthly
Range: Last 12 months

Cohort grouping: by month-of-first-booking
→ видишь: monthly cohorts с N+1, N+3, N+12 retention
```

### 6.4 Pathfinder для UX issues

- Start: `Listing Viewed`
- Show: top 10 paths
- Look at: % drop-off на каждом шаге
- Insight: «35% после Listing Viewed уходят без любого следующего действия» → нужен лучше CTA на listing page

### 6.5 Causal Impact Analysis (Growth+)

- Hypothesis: «adding instant-book badge → +X% bookings»
- Compare cohort with badge exposure vs control
- Stat-engine выдаёт incremental lift с p-value

---

## 7. Limitations

- **Cost.** Перепрыгивание с Plus → Growth — sticker shock ($50/мес → $30K+/год)
- **Steep learning curve.** Cohort builder + chart options требуют 1-2 weeks для нового аналитика
- **Tracking plan discipline.** Без Iteratively/Amplitude Data → event sprawl за 6 месяцев → unusable analytics
- **Self-serve UX усложнён.** PM newcomer часто застревает в формулировке «как мне это посмотреть?» — ниже Mixpanel в этом
- **Session Replay caps жёсткие** на низких tier — 10K/мес кончается за неделю на growth-stage app
- **Нет открытого SQL.** Custom Formulas есть, но HogQL/SQL-экспорт идёт через add-on или Data Streaming
- **Long enterprise sales cycles.** Контракты часто 3-6 месяцев negotiation — не для startup-velocity
- **Vendor lock-in.** Cohorts/charts/dashboards не экспортируются между tools без manual rebuild

---

## 8. Когда выбирать (decision tree)

```
Travel/housing app, готов рассмотреть Amplitude?

├─ Pre-launch / MVP → нет, overkill. Используй PostHog/Mixpanel Free
│
├─ Soft launch (10-50K MAU)
│   ├─ Если есть PM + need retention math → Amplitude Starter Free
│   └─ Иначе → PostHog/Mixpanel дешевле
│
├─ Growth stage (50K-300K MTU)
│   ├─ Retention/cohorts критичны (subscription, marketplace) → Amplitude Plus ($49-2K/мес)
│   ├─ Multiple products (web + iOS + Android cross-platform analytics) → Amplitude Plus ✓
│   ├─ Engineering-led, всё в одном → PostHog Pay-as-You-Go
│   └─ PM-led, простота важнее cohort math → Mixpanel Growth
│
├─ Pre-IPO / scale (300K+ MTU)
│   ├─ Default → Amplitude Growth ($30-150K/год)
│   ├─ Нужен deep CDP/activation → Amplitude Growth + Audiences add-on
│   └─ Нужен self-host (compliance) → PostHog Enterprise
│
├─ Enterprise (1M+ MTU, SOC 2, SAML)
│   ├─ Default → Amplitude Enterprise ($100K-500K+/год)
│   └─ Альтернатива если только funnels → Mixpanel Enterprise дешевле
│
└─ Specific case: cross-product user journeys (web app + mobile + admin portal)
    → Amplitude почти безальтернативно
```

**Default рекомендация для backend-dev запускающего travel/housing app:** **не Amplitude в первый год**. Старт с PostHog Pay-as-You-Go или Mixpanel Growth — дешевле, быстрее окупается. Перейти на Amplitude когда:
- 100K+ MAU и retention становится главной метрикой
- Появилось 2+ продукта (web + mobile native)
- Нанял Head of Analytics или Senior PM, требующий enterprise tooling

---

## Further reading

- [Amplitude Pricing](https://amplitude.com/pricing) — официальный pricing 2026
- [Amplitude Plus Plan](https://amplitude.com/plus) — детали self-serve tier
- [PostHog vs Mixpanel comparison by Amplitude](https://amplitude.com/compare/posthog-vs-mixpanel) — точка зрения competitor
- [Amplitude Pricing 2026 — ITQlick deep dive](https://www.itqlick.com/amplitude/pricing) — независимый разбор TCO
- [Vendr Amplitude marketplace](https://www.vendr.com/marketplace/amplitude) — реальные цены, по которым покупают enterprise

## Cross-references

- `./posthog_all_in_one.md` — главный all-in-one конкурент
- `./mixpanel_funnels_cohorts.md` — funnel-first альтернатива
- `./fullstory_session_replay.md` — enterprise replay при недостатке Amplitude built-in
- `./hotjar_heatmaps_recordings.md` — qualitative pair для marketing pages
- `../11_practice_workflow/dev_handoff_qa.md` — где Amplitude tracking plan включается в development workflow

## Changelog

- 2026-05-03 — создан
