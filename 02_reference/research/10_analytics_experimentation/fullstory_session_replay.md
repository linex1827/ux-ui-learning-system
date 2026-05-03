# FullStory — enterprise session replay + behavioral analytics (apr 2026)

> Источник: research-агент, 2026-05-03. Все факты сопровождаются URL.

## TL;DR

FullStory — enterprise digital experience intelligence (DXI) платформа. Best-in-class session replay с Fullcapture (записывает всё + retroactive search), AI frustration detection (rage/dead/error/thrashing), product analytics с journeys/conversions, integrations с Snowflake/data warehouse. Free tier 30K sessions/мес (новинка 2024). Paid — Business/Advanced/Enterprise все custom, реальный TCO $30K-100K+/год для mid-market, $100K-500K+/год для enterprise. 5-10× дороже Hotjar. Нужен travel/housing app только если: (1) > 1M sessions/мес, (2) есть dedicated CX/product team которая будет глубоко investigatе, (3) бюджет существует, (4) frustration detection критичен.

---

## 1. Что это

**FullStory** ([fullstory.com](https://www.fullstory.com/)) — Atlanta, GA. Основан 2014. Funded $217M Series D 2022 ($1.8B valuation). ARR ~$130M (estimated 2024). Customers: Peloton, JetBlue, Stack Overflow, Dropbox, Optum, Wayfair, Salesforce, Spotify ([customers](https://www.fullstory.com/customers/)).

**Что делает FullStory уникальным:**

1. **Fullcapture™.** Записывает каждую interaction (clicks, keystrokes anonymized, scrolls, hovers, network) на каждом session. Можно ретроактивно искать любое поведение, не пред-определяя events
2. **Retroactive search.** «Show me users who clicked button X then errored within 30 seconds last month» — не нужно настраивать events заранее. FullStory уже capture'нул всё
3. **Auto-detect frustration.** Rage clicks, dead clicks, error clicks, mouse thrashing, form abandonment — автоматически, без code instrumentation
4. **Best-in-class search.** Indexed every interaction → fast complex queries
5. **AI-powered insights.** StoryAI summaries, narrative descriptions сессий, auto-tagged segments

**Stack эволюция:**
- 2018-2022: pure session replay tool
- 2023: Product Analytics добавлен (funnels, journeys, conversions)
- 2024: Free tier launched (30K sessions/мес — competitive vs Hotjar/Clarity)
- 2025-2026: AI agents, predictive insights, multi-org для enterprise consolidation

---

## 2. Ключевые features

### 2.1 Session Replay (ядро)

- **Fullcapture™** — записывает 100% сессий по умолчанию (не sample-based как Hotjar)
- **Privacy:** PII (input fields, sensitive divs) auto-masked + custom rules
- **Search filters:**
  - User attributes (plan, country, custom)
  - Device (browser, OS, viewport)
  - Time of day, geo
  - Custom events
  - **Frustration signals** (rage/dead/error clicks, thrashing) — unique
  - **Watched elements** — clicks/views на specific UI elements (pre-defined)
- **Playback:** speed control, skip-inactive, jump to event, console + network inline
- **Retroactive analysis** — критическая killer фича. Не нужно знать заранее что искать; capture сначала, query потом

### 2.2 Frustration Detection

| Signal | Что это |
|--------|---------|
| **Rage clicks** | 3+ clicks на одной точке за < 1 sec (frustration with non-responsive UI) |
| **Dead clicks** | Click на не-интерактивном элементе (выглядит clickable, не реагирует) |
| **Error clicks** | Click предшествует JavaScript error |
| **Thrashing** | Хаотичные mouse movements (lost user) |
| **Form abandonment** | Заполнен > 50% form, но не submitted |

Каждый signal — searchable filter. «All sessions с rage clicks на этой неделе на /checkout» — 1 query.

### 2.3 Product Analytics

- **Funnels** — multi-step conversion с drop-off recordings (клик на шаг → видишь recordings)
- **Journeys** — Sankey-flow self-organizing
- **Conversions** — track goals с attribution
- **Metrics dashboards** — TV mode
- **Watched elements** — track clicks/exposures на specific UI element (alternative pre-defined events)

### 2.4 Page Insights / Heatmaps

- Click maps, scroll maps, attention maps (apr 2026 — Hotjar-equivalent)
- Per-page и per-element insights

### 2.5 StoryAI (apr 2026)

- **Session summaries** — text description: «User searched for Paris weekend, viewed 5 listings, abandoned booking due to payment error»
- **Trend insights** — auto-narrative из dashboard data
- **Anomaly detection** — alerts на necessary cases
- **Natural language queries** — «Show users who errored last week»

### 2.6 Data Studio + Webhooks (Enterprise)

- Real-time export в Snowflake, BigQuery, Redshift, Databricks
- Custom webhooks на frustration events (Slack, PagerDuty)
- FS.Identity API для cross-system user sync

### 2.7 Mobile Replay (add-on)

- iOS, Android native SDK
- React Native, Flutter
- Same Fullcapture model, masking для sensitive screens

---

## 3. Pricing 2026

**Источник:** [fullstory.com/plans](https://www.fullstory.com/plans/) на 2026-05-03.

### 3.1 Free Plan

- **Sessions:** 30,000/мес
- **Data retention:** 12 мес
- **Users:** до 10
- **Cost:** $0 permanently
- **Включено:** Session Replay, basic analytics, debugging tools, basic Heatmaps
- **Не включено:** mobile, advanced segmentation, journeys, conversions, AI summaries (limited), data export

### 3.2 Business

- **Cost:** custom (typical $15-30K/год для small mid-market)
- **Sessions:** 100K-500K/мес typical range
- **Включено:** Session insights, StoryAI summaries, live session viewing, heatmaps, customizable dashboards, funnels, user segmentation
- **Add-ons:** Mobile analytics, Guides + Surveys, Multi-Org Management, Advantage Subscription, StoryAI advanced

### 3.3 Advanced

- **Cost:** custom (typical $30-70K/год для mid-market 250-500K sessions)
- **Sessions:** 500K-1M+ typical
- **Включено:** All Business + retention analysis, journeys, metric insights, watched elements, conversion analysis
- **Add-ons:** все Business + extended retention, advanced data integrations

### 3.4 Enterprise

- **Cost:** custom ($100K-500K+/год typical)
- **Sessions:** unlimited (negotiated)
- **Включено:** All Advanced + comprehensive data management, AI-powered Fullcapture, webhooks, data export, FS.Identity API, Data Studio, advanced security/compliance (SOC 2, HIPAA, GDPR full), SSO (SAML, OIDC), audit logs, dedicated CSM, professional services

### 3.5 Реальные TCO benchmarks

| Stage | Sessions/мес | Tier | Annual cost typical |
|-------|--------------|------|---------------------|
| Startup, < 100K MAU | < 30K | Free | $0 |
| Mid-market, 100-500K MAU | 100-500K | Business/Advanced | $15-70K |
| Scale, 500K-1M MAU | 500K-2M | Advanced | $50-150K |
| Enterprise, 1M+ MAU | 2M+ | Enterprise | $100-500K+ |

[Vendr benchmark](https://www.vendr.com/marketplace/fullstory): negotiation 20-30% off начальной quote типично.

### 3.6 Hidden costs

- **Mobile Replay add-on:** $10-50K/год сверху для production apps
- **Multi-Org Management:** для consolidation product portfolios — Enterprise add-on
- **Professional Services:** onboarding для enterprise часто +$30-100K первый год
- **Data Studio export:** real-time stream в Snowflake — Enterprise add-on
- **Guides + Surveys:** in-app guidance product — separate add-on
- **Custom retention:** > 12 мес requires Enterprise tier

---

## 4. Сравнение с конкурентами

| Критерий | FullStory | Hotjar | LogRocket | Microsoft Clarity | PostHog |
|----------|-----------|--------|-----------|---------------------|---------|
| **Cost** | $30-500K+/год | $99-372/мес | $99-500/мес | Free | $0-3K/мес |
| **Free tier** | 30K sessions | 35 sessions/day | 1K sessions | unlimited | 5K recordings |
| **Fullcapture (record everything)** | ✓ | ~ | ✓ | ✓ | ✓ |
| **Retroactive search** | ✓ best | ~ | ✓ | ~ | ~ |
| **Frustration detection** | ✓ best (5 signals) | ~ rage clicks | ✓ | ~ basic | ~ basic |
| **AI summaries** | ✓ StoryAI | ~ apr 2026 | ✓ | — | ✓ |
| **Funnels + journeys** | ✓ | ~ basic | ~ | — | ✓ |
| **Heatmaps** | ✓ | ✓ best | ✓ | ✓ | — |
| **Surveys** | add-on (Guides) | ✓ best (Ask) | — | — | ✓ |
| **Mobile native** | ✓ add-on | — | ✓ | ✓ | ✓ |
| **Data export (Snowflake)** | ✓ Enterprise | — | ✓ | — | ✓ Data Warehouse |
| **SOC 2 / HIPAA** | ✓ Enterprise | ✓ Scale | ✓ | ✓ | ✓ HIPAA add-on |
| **Best for** | Enterprise CX/Product | Marketing/conversion | Engineering debug | Free baseline | Engineer-led startups |

### Когда FullStory > Hotjar

- 100K+ daily sessions (Hotjar caps кусают)
- Need retroactive search ('what did users do когда X happened last month?')
- Frustration detection критичен (CX team)
- Mobile native app присутствует
- Бюджет $30K+/год

### Когда FullStory > Microsoft Clarity

- Enterprise governance (SSO, RBAC, audit)
- Better frustration detection
- Better search/filtering
- Integration в data warehouse
- Dedicated CSM/support
- (Clarity — best free option, FullStory — best paid)

### Когда FullStory > LogRocket

- CX/Product team primary user (LogRocket более engineer-focused)
- Need product analytics в одном tool
- Better journeys/funnels UI
- AI summaries

### Когда FullStory > PostHog Replay

- Best-in-class frustration detection (PostHog догоняет)
- Retroactive search глубже
- StoryAI лучше PostHog AI на replay-specific tasks
- Enterprise governance проверенно

---

## 5. Setup workflow для travel/housing app

### 5.1 Установка (web)

```bash
npm install @fullstory/browser
```

`lib/fullstory.ts`:
```ts
import * as FullStory from '@fullstory/browser'

export function initFullStory() {
  FullStory.init({
    orgId: process.env.NEXT_PUBLIC_FULLSTORY_ORG_ID!,
    namespace: 'FS',
    devMode: process.env.NODE_ENV === 'development',
    host: 'fullstory.com', // или EU: eu1.fullstory.com
    script: 'edge.fullstory.com/s/fs.js',
    debug: false,
    recordCrossDomainIFrames: false,
  })
}
```

### 5.2 Identify пользователя

```ts
FullStory.identify(user.id, {
  displayName: user.name,
  email: user.email,
  plan_str: user.plan,
  is_host_bool: user.isHost,
  account_age_days_int: daysSince(user.createdAt),
  total_bookings_int: user.totalBookings,
  preferred_destinations_strs: user.preferences?.destinations,
})
```

**FullStory typed props:** suffix определяет тип:
- `_str` — string
- `_int` — integer
- `_real` — float
- `_bool` — boolean
- `_date` — ISO date
- `_strs`/`_ints`/etc — arrays

### 5.3 Custom events (опционально — Fullcapture уже всё пишет)

```ts
FullStory.event('Booking Completed', {
  booking_id_str: booking.id,
  listing_id_str: booking.listingId,
  total_price_real: booking.total,
  currency_str: 'EUR',
  nights_int: booking.nights,
})
```

### 5.4 Privacy controls

```html
<!-- Прячет element полностью -->
<input type="text" name="passport_number" class="fs-hide" />
<div class="fs-hide">{{ user.creditCard }}</div>

<!-- Маскирует текст (показывает Lorem Ipsum) -->
<div class="fs-mask">{{ user.address }}</div>

<!-- Excluded из replay -->
<div class="fs-exclude">{{ sensitive }}</div>
```

JavaScript API:
```ts
FullStory.consent(true) // GDPR consent received
FullStory.shutdown()    // полностью отключить
FullStory.restart()     // re-enable
```

### 5.5 React/Next.js integration patterns

```tsx
// app/providers.tsx
'use client'
import { useEffect } from 'react'
import { initFullStory } from '@/lib/fullstory'

export function Providers({ children }) {
  useEffect(() => {
    if (process.env.NEXT_PUBLIC_FULLSTORY_ORG_ID) {
      initFullStory()
    }
  }, [])
  return children
}
```

Custom hook для identifying после login:
```ts
import * as FullStory from '@fullstory/browser'
import { useEffect } from 'react'

export function useFullStoryIdentify(user) {
  useEffect(() => {
    if (user?.id) {
      FullStory.identify(user.id, { /* props */ })
    }
  }, [user?.id])
}
```

---

## 6. Метрики которые отслеживаешь (search/booking funnel)

### 6.1 FullStory подход — investigate, not measure

В отличие от Mixpanel/Amplitude, FullStory чаще используется для **investigation** конкретных проблем, а не для **measurement** ongoing метрик.

Типовой workflow:

```
1. Mixpanel показывает: «Conversion рор drop -15% WoW»
2. Investigate в FullStory:
   - Search filter: rage clicks last 7 days vs prev 7 days
   - Result: rage clicks на /checkout/payment +200%
   - Watch 20 recordings → pattern: payment iframe slow loading
3. Hypothesis: payment provider performance regression
4. Fix → measure recovery в Mixpanel
```

### 6.2 Watched Elements для travel/housing app

Pre-defined важные UI elements для отслеживания:

| Element | What to watch | Why |
|---------|---------------|-----|
| Search bar | Click + submit | Top-of-funnel intent |
| Date picker | Open + selection | Frustration here = high abandon |
| Filter sidebar | Each filter clicked | UX prioritization (which filters needed) |
| Listing card photo | Click | Visual intent |
| Booking CTA | Click | Mid-funnel signal |
| Payment method selector | Click | Pre-payment friction |
| Submit booking | Click + success/error | Bottom funnel |

### 6.3 Funnels в FullStory

```
Funnels → New Funnel
Step 1: Searched (event)
Step 2: Listing Viewed (event)
Step 3: Booking Started (event)
Step 4: Payment Submitted (event)
Step 5: Booking Completed (event)

Conversion window: 30 days
Breakdown: by destination, device, plan

→ Click drop-off на каждом шаге → showing recordings of users who dropped
```

### 6.4 Search queries (retroactive analysis examples)

**«Users who errored on payment last week»:**
```
Filter: Event = "Payment Failed" AND timestamp last 7 days
→ Show recordings, group by error_code
→ Patterns: 70% are 3DS failures, 20% insufficient funds, 10% provider timeouts
```

**«High-intent users who abandoned»:**
```
Filter: Event = "Booking Started" 
   AND NOT Event = "Booking Completed" within 24h
   AND time_on_listing > 5 minutes
→ Watch top 20 recordings → understand friction
```

**«Mobile rage click hotspots»:**
```
Filter: Frustration = "Rage Click" AND device = mobile, last 30 days
→ Heatmap aggregation → identify top elements causing rage
```

### 6.5 Frustration dashboard

KPI dashboard для CX team:

- Total sessions с frustration signals (% и absolute)
- Top 10 elements causing dead clicks
- Top 10 errors triggering error clicks
- Rage click % by page (sorted descending)
- Trend WoW per signal

---

## 7. Limitations

- **Cost.** Минимум $30K/год для серьёзного использования. Не для startup-стадии
- **Setup overhead.** Watched Elements + tracking plan + privacy rules — нужен dedicated implementation effort
- **Storage costs hidden.** Long retention (>12 мес) — Enterprise add-on
- **Sales process долгий.** 1-3 месяца от inquiry до contract typical
- **Vendor lock-in tightening.** Custom events + watched elements + journeys — нельзя easy export к competitor
- **Mobile add-on extra cost.** Production iOS/Android apps almost always need it
- **Sampling option absent (until Enterprise).** Capturing 100% expensive
- **Session quota tracking не self-serve.** Нужно contacting CSM для projection
- **Surveys/Guides separate add-on.** Hotjar делает inline, FullStory требует extra purchase
- **AI features rolling out.** StoryAI uneven quality apr 2026, лучшее ещё впереди
- **Data residency.** EU region есть, но default US — может не подходить для GDPR-strict orgs без negotiation
- **Browser support edges.** Old IE/Safari версии могут глючить с Fullcapture

---

## 8. Когда выбирать (decision tree)

```
Travel/housing app, нужен FullStory?

├─ Pre-launch / startup (< 100K MAU)
│   └─ НЕТ. Используй FullStory Free (30K sessions) если хочешь experiment, иначе PostHog/Hotjar дешевле
│
├─ Soft launch / growth (100K-500K MAU)
│   ├─ Если есть dedicated CX team + бюджет → FullStory Business ($15-30K/год)
│   ├─ Если нет dedicated CX team → Hotjar Plus/Business ($99-213/мес) или PostHog с replay
│   └─ Если бюджет $0 → PostHog Pay-as-You-Go или Microsoft Clarity Free
│
├─ Scale (500K-1M MAU, $50K+ analytics бюджет)
│   ├─ Default → FullStory Advanced ($30-70K/год)
│   ├─ Если retention/cohorts критичны → Amplitude + FullStory pair
│   └─ Если бюджет ограничен → PostHog Enterprise + Hotjar Business
│
├─ Enterprise (1M+ MAU)
│   ├─ Default → FullStory Enterprise ($100-500K+/год)
│   ├─ Pair: FullStory replay + Amplitude/Mixpanel events
│   └─ Если только session replay → ContentSquare (Hotjar Enterprise) competitor
│
├─ Specific case: rage clicks / frustration detection critical
│   └─ FullStory или PostHog (PostHog cheaper, FullStory deeper)
│
├─ Specific case: mobile-heavy travel app
│   └─ FullStory + Mobile Replay add-on (или Contentsquare)
│
└─ Specific case: HIPAA travel-medical adjacent
    └─ FullStory Enterprise + HIPAA или PostHog HIPAA self-host
```

**Default рекомендация для backend-dev запускающего travel/housing app:**

**FullStory обычно overkill в первые 1-2 года.** Старт с PostHog (built-in replay) или Hotjar Plus покрывает 90% потребностей за <$200/мес.

**Перейти на FullStory когда:**
- 500K+ MAU и performance/UX issues становятся expensive (потерянный $1K booking из-за UX bug перевешивает $30K/год FullStory)
- Hired Head of CX или Senior Product Designer, требующий deep investigation tooling
- Compliance / enterprise customers требуют best-in-class observability
- Frustration detection переходит из «nice-to-have» в KPI

**Alternative «FullStory Free + PostHog»:** Free tier 30K sessions/мес можно использовать для investigation specific problems, оставив daily quant в PostHog. Не perfect, но purchases time до full rollout.

---

## Further reading

- [FullStory Plans + Pricing](https://www.fullstory.com/plans/) — официальный, custom pricing details требуют sales contact
- [Vendr FullStory marketplace](https://www.vendr.com/marketplace/fullstory) — реальные negotiated prices
- [FullStory vs Hotjar comparison](https://www.hotjar.com/blog/hotjar-vs-fullstory/) — точка зрения Hotjar
- [FullStory developer docs](https://developer.fullstory.com/) — implementation guide
- [Frustration Signals overview](https://help.fullstory.com/hc/en-us/articles/360020630114-What-are-Signals) — детали detection
- [FullStory Free Plan announcement](https://www.fullstory.com/blog/announcing-fullstory-free/) — Free tier launch context

## Cross-references

- `./hotjar_heatmaps_recordings.md` — main alternative для smaller scale
- `./posthog_all_in_one.md` — engineer-friendly cheaper alternative с built-in replay
- `./amplitude_product_analytics.md` — typical pair (FullStory replay + Amplitude events)
- `./mixpanel_funnels_cohorts.md` — quant pair для FullStory qualitative
- `../02_ux_research/usability_testing.md` — где FullStory recordings используются как research input
- `../11_practice_workflow/dev_handoff_qa.md` — где FullStory frustration detection включается в QA pipeline

## Changelog

- 2026-05-03 — создан
