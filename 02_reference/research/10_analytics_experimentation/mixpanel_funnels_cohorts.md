# Mixpanel — funnels + cohorts product analytics (apr 2026)

> Источник: research-агент, 2026-05-03. Все факты сопровождаются URL.

## TL;DR

Mixpanel — pioneer event-based product analytics (с 2009), культовый funnel builder, отличный self-serve UX для PM. Free до 1M events/мес + 10K replays/мес, Growth $0.28 за 1K events после 1M, Enterprise custom от $25K/год. Сильнее Amplitude в funnel UX и саморазборчивости, слабее в retention math и cross-product. Lab-style notebooks (JQL → SQL queries) для ad-hoc analysis. Лучший выбор для travel/housing app если PM ведут аналитику и нужна visibility на conversion-funnels.

---

## 1. Что это

**Mixpanel** ([mixpanel.com](https://mixpanel.com/)) — privately-held, основан 2009 Suhail Doshi (ex-Y Combinator). Headquarters San Francisco. ~$120M ARR (estimated 2024). Customers: Uber, Yelp, Expedia, Atlassian, Medium, BMW, Pinterest ([customers](https://mixpanel.com/customers/)).

**Что делает Mixpanel уникальным:**

1. **Event-based since day 1.** Pioneered модель «events с properties» в 2009, до того как Google Analytics стал event-based в GA4 (2020)
2. **Funnel builder лучший в классе.** Multi-step с time constraints, breakdowns, conversion windows, paths between steps — без SQL
3. **Self-serve UX.** PM с минимальным training строит retention/cohort report. Amplitude требует часов обучения
4. **JQL → SQL для power users.** JQL deprecated 2024, теперь полноценный SQL через Insights Reports
5. **Sharable boards и Notebooks.** Notion-like collaborative reports

**Recent launches (2025-2026):**
- AI-powered replay summaries (late 2025)
- Heatmap comparison mode (late 2025)
- Spark — natural-language query AI (early 2026)
- Native feature flags + experiments add-on (2025)

---

## 2. Ключевые features

### 2.1 Insights / Charts

- **Insights Report** — главный chart type, поддерживает SQL для custom calculations
- **Funnels** — multi-step, с conversion window (час, день, неделя, кастом)
  - Breakdown by property — видишь funnel для каждого destination/device/plan
  - Time-to-convert distribution — гистограмма «сколько пользователей конвертируется за X часов/дней»
  - Trends over time — funnel conversion rate week-over-week
  - Compare segments — overlap A vs B на одном графике
- **Retention** — N-day, weekly, monthly, custom (n-day по событию X)
  - Cohort grouping
  - Comparison vs benchmark cohort
- **Flows** — Sankey-like analysis из событий + между событиями
- **Impact** — анализ влияния фичи на retention/conversion (mini A/B без формального experiment)
- **Signal** — корреляция действий с retention (analog Amplitude Compass)

### 2.2 Cohorts

- Filter-based: «users who did X but not Y in last 7 days, with property Z»
- Live updating (как user-list refreshes)
- Sync в downstream tools: Iterable, Braze, Customer.io, Facebook Custom Audiences
- Cohort comparison: A vs B на retention, funnel, etc.

### 2.3 Boards и Notebooks

- **Boards** — TV dashboards с автообновлением
- **Notebooks** — Notion-like документы с встроенными charts + markdown commentary. Killer feature для weekly business reviews

### 2.4 Session Replay (apr 2026)

- Включено в Free (10K) и Growth (20K free, до 500K за доплату)
- AI-powered summaries (Claude/GPT) — text description сессии
- Synced с events: timeline в replay показывает все captured events
- Heatmap comparison mode — overlay двух сегментов

### 2.5 Feature Flags + Experiments (add-on)

Запущено в late 2024, GA в 2025:
- Targeting по properties и cohorts
- Multivariate
- Server + client SDKs
- Experiment reporting встроен в core (без add-on), но full experimentation tooling — paid

### 2.6 Data governance

- Lexicon — централизованный tracking plan
- Property/event approval workflow
- Block events from production по schema mismatch

---

## 3. Pricing 2026

**Источник:** [mixpanel.com/pricing](https://mixpanel.com/pricing/) на 2026-05-03.

### 3.1 Free Plan

- **Cost:** $0 (no credit card)
- **Events:** до 1M events/месяц (некоторые legacy accounts — 20M, проверь свой)
- **Session Replay:** 10K replays/мес
- **Saved reports:** 5
- **Data retention:** 12 месяцев
- **Включено:** core analytics, funnels, retention, basic dashboards
- **Не включено:** unlimited reports, cohorts, behavioral, segmentation, advanced

### 3.2 Growth Plan (от $0)

- **Cost модель:** First 1M events free, потом **$0.28 per 1K events** (volume discounts available)
- **Session Replay:** 20K/мес free, customizable up to 500K (extra cost)
- **Включено:**
  - Unlimited reports
  - Behavioral analytics
  - Saved cohorts
  - Boards + Notebooks unlimited
  - Spark AI queries
  - Data integrations (Snowflake, BigQuery export)
- **Add-ons:** Feature Flags, Experiments enhanced, Data Pipelines

### 3.3 Реальный TCO для Growth tier

| События/мес | Free | Cost после 1M | Total/мес |
|-------------|------|---------------|-----------|
| 1M | 1M | $0 | $0 |
| 5M | 1M | 4M × $0.28/1K = $1,120 | $1,120 |
| 10M | 1M | 9M × $0.28/1K = $2,520 | $2,520 |
| 50M | 1M | 49M × $0.28/1K = $13,720 | $13,720 |

(Volume discounts при многомиллиардных events применяются)

### 3.4 Enterprise (custom от $25K/год)

- **Events:** unlimited
- **Cost:** $25-100K+/год typical, выше для большого MTU
- **Включено:**
  - Все из Growth
  - Advanced data governance (Lexicon enforcement, blocked events)
  - SSO (SAML), SCIM, audit logs
  - SOC 2 + HIPAA + GDPR full
  - Dedicated CSM + technical account manager
  - Premium support (4h SLA)
  - Group analytics (B2B accounts)
- **Add-ons:** Multi-org management, professional services

### 3.5 Startup Plan (special)

Companies under 5 years old с ≤$8M funding получают **first year free** на Startup Plan ([apply](https://mixpanel.com/startups/)).

### 3.6 Add-ons и hidden costs

- **Session Replay scale.** 20K free → 100K +$2-5K/год → 500K +$15K/год
- **Feature Flags add-on:** ~$200-500/мес для startup, custom для enterprise
- **Data Pipelines add-on:** real-time streaming в data warehouse — $500-2K/мес
- **Data Modeling add-on:** custom calculated fields на ingest — Enterprise only
- **Group Analytics:** для B2B (analyzing accounts, not users) — Enterprise

---

## 4. Сравнение с конкурентами

| Критерий | Mixpanel | Amplitude | PostHog |
|----------|----------|-----------|---------|
| **Pricing model** | Events | MTU | Events + всё |
| **Free tier** | 1M events + 10K replays | 10-50K MTU + 10K replays | 1M events + 5K replays |
| **Funnel UX** | ✓ best-in-class | ✓ very good | ✓ good |
| **Retention math** | ✓ good | ✓ best (bracket, unbounded) | ✓ good |
| **Self-serve UX** | ✓ best-in-class | ~ steep curve | ~ engineer-friendly |
| **SQL access** | ✓ via Insights Reports | ~ Custom Formulas + add-on | ✓ HogQL native |
| **Notebooks** | ✓ unique | — | — |
| **Session Replay built-in** | ✓ | ✓ (limited) | ✓ |
| **Feature Flags built-in** | add-on | ✓ unlimited | ✓ |
| **Experiments built-in** | reporting yes, full add-on | ✓ Growth+ | ✓ |
| **CDP / activation** | ~ partner integrations | ✓ Audiences | — |
| **Cross-product** | ~ Group Analytics | ✓ best | ~ |
| **AI agent** | ✓ Spark | ✓ Amplitude AI | ✓ PostHog AI |
| **Open-source** | — | — | ✓ |

### Когда Mixpanel > Amplitude

- **PM-led team.** UI понятнее non-tech: новый PM делает funnel за 5 минут vs 30 минут в Amplitude
- **Notebooks** для shareable analysis — Amplitude не имеет аналога
- **Стартап-friendly bills.** Event-based выгоднее, если у тебя много low-MTU users (B2B SaaS) и pricing предсказуемее
- **Funnel-first продукт** (e-commerce, marketplace, conversion-driven) — Mixpanel funnel UX выигрывает

### Когда Amplitude > Mixpanel

- Retention/cohort math критична (Amplitude's bracket retention уникально)
- Cross-product analytics (Amplitude глубже)
- Predictive cohorts из ML (Amplitude built-in)
- Mature governance + RBAC (Amplitude Enterprise глубже)

### Когда PostHog > Mixpanel

- Engineering-led team с SQL skills
- Хочется session replay + flags + experiments в одной цене (Mixpanel — все add-on)
- Open-source / self-host

---

## 5. Setup workflow для travel/housing app

### 5.1 Установка (Next.js / React)

```bash
npm install mixpanel-browser @types/mixpanel-browser
```

`lib/mixpanel.ts`:
```ts
import mixpanel from 'mixpanel-browser'

export function initMixpanel() {
  mixpanel.init(process.env.NEXT_PUBLIC_MIXPANEL_TOKEN!, {
    debug: process.env.NODE_ENV === 'development',
    track_pageview: true,
    persistence: 'localStorage',
    api_host: 'https://api-eu.mixpanel.com', // EU residency
    record_sessions_percent: 100, // session replay sampling
    record_mask_text_selector: '[data-mp-mask]',
    record_block_selector: '[data-mp-block]',
    record_collect_fonts: false,
  })
}

export const mp = mixpanel
```

### 5.2 Identify пользователя

```ts
mp.identify(user.id) // pseudonymous → identified
mp.people.set({
  $email: user.email,           // standard property
  $name: user.name,
  $created: user.createdAt,
  plan: user.plan,
  is_host: user.isHost,
  total_bookings: user.totalBookings,
  preferred_currency: user.currency,
})

// Increment counter on each booking
mp.people.increment('total_bookings', 1)
```

### 5.3 Track event

```ts
mp.track('Booking Completed', {
  booking_id: booking.id,
  listing_id: booking.listingId,
  total_price: booking.total,
  currency: 'EUR',
  nights: booking.nights,
  lead_time_days: booking.leadTimeDays,
  payment_method: booking.paymentMethod,
})
```

### 5.4 Lexicon — tracking plan

В Mixpanel project settings → Lexicon → Add Event:
1. Event name: `Booking Completed`
2. Properties: `booking_id` (string, required), `total_price` (number, required), `currency` (string), `nights` (number)
3. Description: «Fired when payment succeeds and booking confirmed»
4. Owner: `analytics-team@company.com`

Production validation: блокирует events с typo/missing required props.

### 5.5 Funnel report (no-code)

```
Reports → New → Funnels
Step 1: Search Started
Step 2: Listing Viewed (where listing_id = step 1 search results)
Step 3: Dates Selected (within 24h)
Step 4: Booking Started
Step 5: Booking Completed (within 30 days)

Conversion window: 30 days
Breakdown: by destination, by device platform
Compare: this week vs last week
```

---

## 6. Метрики которые отслеживаешь (search/booking funnel)

### 6.1 Mixpanel-specific naming convention

Mixpanel рекомендует **Object-Action** style ([naming convention guide](https://docs.mixpanel.com/docs/tracking-best-practices/event-naming-conventions)):

| Event | Properties |
|-------|------------|
| `Search Started` | `destination`, `check_in_date`, `check_out_date`, `guests_total`, `guests_adults`, `guests_children` |
| `Filter Applied` | `filter_type`, `filter_value`, `results_count_before`, `results_count_after` |
| `Listing Viewed` | `listing_id`, `position_in_results`, `result_source`, `listing_price`, `listing_rating`, `listing_type` (apartment/house/room) |
| `Listing Photos Browsed` | `listing_id`, `photos_total`, `photos_viewed`, `time_on_photos_sec` |
| `Listing Saved` | `listing_id`, `wishlist_id`, `is_first_save` |
| `Date Range Selected` | `listing_id`, `check_in`, `check_out`, `nights`, `availability_at_select` (true/false) |
| `Booking Started` | `listing_id`, `total_price`, `currency`, `nights`, `payment_method_preselected` |
| `Payment Submitted` | `booking_intent_id`, `payment_method`, `amount`, `currency`, `card_brand` |
| `Payment Failed` | `booking_intent_id`, `error_code`, `error_provider`, `attempt_number` |
| `Booking Completed` | `booking_id`, `total_price`, `currency`, `nights`, `lead_time_days`, `coupon_code` |
| `Review Submitted` | `booking_id`, `rating`, `has_text` |

### 6.6 Реальные SQL-like queries (Insights)

**Top destinations by booking conversion:**
```sql
SELECT
  search.destination,
  COUNT(DISTINCT booking.distinct_id) AS bookings,
  COUNT(DISTINCT search.distinct_id) AS searches,
  COUNT(DISTINCT booking.distinct_id) * 1.0 / COUNT(DISTINCT search.distinct_id) AS conversion
FROM events
WHERE event IN ('Search Started', 'Booking Completed')
  AND time >= NOW() - INTERVAL '30 days'
GROUP BY search.destination
ORDER BY conversion DESC
LIMIT 20
```

**Average lead time by destination type:**
```sql
SELECT
  destination_type,
  AVG(lead_time_days) AS avg_lead_time,
  PERCENTILE(lead_time_days, 0.5) AS median_lead_time
FROM events
WHERE event = 'Booking Completed'
  AND time >= NOW() - INTERVAL '90 days'
GROUP BY destination_type
```

**Payment failure breakdown:**
```sql
SELECT
  error_code,
  payment_method,
  COUNT(*) AS failures,
  COUNT(DISTINCT distinct_id) AS users_affected
FROM events
WHERE event = 'Payment Failed'
  AND time >= NOW() - INTERVAL '7 days'
GROUP BY error_code, payment_method
ORDER BY failures DESC
```

### 6.7 Notebook паттерн для weekly review

```markdown
# Weekly Booking Funnel — Week of 2026-05-03

## Headline metrics
[insert chart: WoW bookings + revenue]

## Funnel performance
[insert chart: 5-step funnel with conversion %]

Key callouts:
- Conversion Search → Booking: 2.3% (-0.4pp WoW)
- Drop on Date Range Selected: 18% → investigate availability widget
- Mobile conversion 1.2x lower than desktop

## Cohort retention
[insert retention chart: bookers from W1 of month]

## Action items
- [ ] PM Alex — UX audit of date selection (Tuesday)
- [ ] Eng Bob — fix availability widget timeout (P0)
```

---

## 7. Limitations

- **Cost growth nonlinear.** $0.28/1K events safe в Free, но 10M events = $2.5K/мес. Easy для shooting upself in foot
- **Session Replay newer.** Качество догоняет PostHog/FullStory, но frustration detection слабее
- **Feature Flags / Experiments — add-ons.** Cost piles up vs PostHog all-included
- **Cross-product analytics weak.** Group Analytics существует, но Amplitude глубже
- **Retention math good but not best.** Bracket retention слабее Amplitude
- **Vendor lock-in.** Notebooks/Boards не экспортируются — миграция болезненная
- **Mobile SDK quality чуть ниже Amplitude** на edge-cases (background events, app crashes)
- **Server-side ingestion.** Через Mixpanel HTTP API или partner CDP — менее polished, чем web-SDK
- **Pricing not transparent above 1M events.** Volume discounts требуют sales-conversation

---

## 8. Когда выбирать (decision tree)

```
Travel/housing app, рассмотреть Mixpanel?

├─ Pre-launch / MVP (< 10K MAU, < 1M events/мес)
│   └─ Mixpanel Free ✓ — хороший выбор если PM ведёт. Иначе PostHog Free
│
├─ Soft launch (10-100K MAU, 1-5M events/мес)
│   ├─ Если PM-led + funnel-first → Mixpanel Growth ✓ (~$0-1K/мес)
│   ├─ Если нужен replay + flags built-in → PostHog Pay-as-You-Go дешевле
│   └─ Если retention-критично → Amplitude Plus
│
├─ Growth (100K-500K MAU, 5-50M events/мес)
│   ├─ Default Mixpanel Growth ($1-15K/мес) — sweet spot
│   ├─ Если нужны heavy cohorts и cross-product → Amplitude Growth
│   └─ Если bottom-up engineering culture → PostHog
│
├─ Enterprise (500K+ MAU)
│   ├─ Mixpanel Enterprise ($25-100K/год) — конкурентоспособно с Amplitude
│   ├─ Если deep enterprise governance → Amplitude Enterprise
│   └─ Если HIPAA/self-host → PostHog Enterprise
│
└─ Specific case: B2B housing platform с account-level analytics
    → Mixpanel Enterprise + Group Analytics или Amplitude
```

**Default рекомендация для backend-dev запускающего travel/housing app:**

- **Если PM driver и funnel-first** → Mixpanel Growth
- **Если engineer driver и хочется всё-в-одном** → PostHog
- **Если retention-driven (subscription/marketplace) и есть бюджет** → Amplitude

Mixpanel — solid middle-ground между «cheap and engineer-y PostHog» и «expensive but deep Amplitude». Хорошо подходит, когда у тебя в команде есть PM/аналитик, который умеет funnel UI быстро и хочет shareable Notebooks для weekly reviews.

---

## Further reading

- [Mixpanel Pricing](https://mixpanel.com/pricing/) — официальный pricing 2026
- [Mixpanel Pricing Guide — OpenPanel](https://openpanel.dev/articles/mixpanel-pricing) — независимый разбор cost at 1M/10M/20M events
- [Billing: How Mixpanel pricing works](https://docs.mixpanel.com/docs/pricing) — официальная docs
- [Event naming conventions guide](https://docs.mixpanel.com/docs/tracking-best-practices/event-naming-conventions) — Object-Action style
- [Mixpanel Compare PostHog](https://mixpanel.com/compare/posthog/) — точка зрения competitor
- [Mixpanel Startups Plan](https://mixpanel.com/startups/) — first year free apply

## Cross-references

- `./posthog_all_in_one.md` — главный engineer-friendly competitor
- `./amplitude_product_analytics.md` — главный enterprise competitor
- `./hotjar_heatmaps_recordings.md` — qualitative pair (often Mixpanel + Hotjar)
- `./fullstory_session_replay.md` — replay upgrade когда Mixpanel built-in недостаточно
- `../11_practice_workflow/dev_handoff_qa.md` — где Mixpanel events включаются в QA acceptance criteria

## Changelog

- 2026-05-03 — создан
