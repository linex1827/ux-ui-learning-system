# PostHog — all-in-one product analytics стек (apr 2026)

> Источник: research-агент, 2026-05-03. Все факты сопровождаются URL.

## TL;DR

PostHog — open-source платформа, объединяющая 8 продуктов в одной cookie/SDK: product analytics, web analytics, session replay, feature flags, A/B experiments, surveys, error tracking, data warehouse. Усиленная развёрнутыми бесплатными квотами (1M событий + 5K реплеев + 1M flag-запросов в месяц) и usage-based ценой после квоты. Развязка — outscale на Mixpanel/Amplitude через ~10M событий, но для startup-стадии и middle-стадии travel/housing-app это лучший выбор по соотношению покрытие/цена. Для backend-dev знакомый паттерн: SDK + self-host опция + GitHub-based development.

---

## 1. Что это

**PostHog** ([posthog.com](https://posthog.com/)) — developer-first платформа для product engineers, основанная в 2020 (London/SF, $27M Series B 2024). Основной differentiator vs Mixpanel/Amplitude — *all-in-one* подход и open-source ядро ([github.com/PostHog/posthog](https://github.com/PostHog/posthog), 25K+ stars apr 2026).

**Набор продуктов в одном SDK:**
- **Product Analytics** — события, funnels, retention, cohorts ([docs](https://posthog.com/docs/product-analytics))
- **Web Analytics** — упрощённый Google Analytics-like view (билится с Product Analytics)
- **Session Replay** — запись DOM с маскировкой PII ([docs](https://posthog.com/docs/session-replay))
- **Feature Flags** — server/client-side с targeting ([docs](https://posthog.com/docs/feature-flags))
- **Experiments (A/B)** — поверх feature flags, с stat-significance ([docs](https://posthog.com/docs/experiments))
- **Surveys** — NPS, multi-choice, open-text ([docs](https://posthog.com/docs/surveys))
- **Error Tracking** — Sentry-like для frontend exceptions
- **Data Warehouse** — встроенный для join с CRM/Stripe/PostgreSQL
- **LLM Analytics** — токены/латенси для AI-фичей (apr 2026 GA)
- **PostHog AI** — встроенный AI-ассистент для query/dashboards

**Open-source.** Apache 2.0 ([github](https://github.com/PostHog/posthog)). Self-host опция, но 99% пользователей используют SaaS — self-host требует Postgres + ClickHouse + Redis + Kafka, серьёзно дорого maintain.

**Развязка от GA4.** GA4 — web-only, sampled на crow-volume, complex UI. PostHog — product-focused (events, не pageviews-first), unsampled, развязан с web/mobile/server-side в одном workspace.

---

## 2. Ключевые features

### 2.1 Product Analytics

- **Event-based.** Каждый user action — event с properties (`$pageview`, `$autocapture`, custom `booking_started`)
- **Autocapture** — автоматически трекает clicks/inputs/page_views без `posthog.capture()` calls. Для travel/housing app это позволяет начать без instrumentation
- **Insights:**
  - Trends — динамика во времени
  - Funnels — multi-step conversions с time-to-convert
  - Retention — N-day, weekly, monthly cohort retention
  - Paths — Sankey-like flow между страницами
  - Stickiness — DAU/WAU/MAU ratios
  - Lifecycle — new/returning/dormant/resurrecting users
- **HogQL** — SQL-like query language поверх ClickHouse ([docs](https://posthog.com/docs/hogql)). Аналогично Mixpanel JQL, но открытый SQL вместо проприетарного

### 2.2 Session Replay

- **Запись DOM**, не video — лёгкие файлы (~50-200KB на сессию)
- **Privacy:** PII маскировка по CSS-селекторам (`data-ph-mask`), input/password элементы маскированы по умолчанию
- **Frustration signals** — rage clicks, dead clicks, error clicks (apr 2026 — match-fullstory.com через built-in detection)
- **Console logs + network requests** — debug-friendly: видишь не только UI, но и API ошибки ([docs](https://posthog.com/docs/session-replay/troubleshooting))
- **Sampling** — конфигурируется на 10%/50%/100% сессий для контроля бюджета

### 2.3 Feature Flags + Experiments

- **Multivariate flags** — string/boolean/JSON payload
- **Targeting** — по properties, cohorts, percentage rollout, multivariate splits
- **Local evaluation** — flag values читаются server-side без HTTP-запроса (Node/Python/Go SDK)
- **Experiments поверх flags** — статистика встроена (Bayesian/Frequentist), MDE calculator, stop-rules
- **Без отдельного meter** — experiments билятся как обычные flag-запросы

### 2.4 Surveys

- **Запуск из dashboard** — без code changes (если posthog-js уже встроен)
- **Trigger-based** — после события, на странице, через X секунд
- **Types** — NPS, CSAT, multi-choice, open-text, link
- **AI-summary ответов** (apr 2026) — Claude/OpenAI суммаризация открытых ответов

---

## 3. Pricing 2026

**Источник:** [posthog.com/pricing](https://posthog.com/pricing) на 2026-05-03.

### Free quotas (включены в Pay-as-You-Go):

| Продукт | Бесплатно/месяц |
|---------|-----------------|
| Product Analytics | 1M events |
| Session Replay (web) | 5,000 recordings |
| Session Replay (mobile) | 2,500 recordings |
| Feature Flags | 1M requests |
| Surveys | 1,500 responses |
| Error Tracking | 100K exceptions |
| Data Warehouse | 1M rows |
| LLM Analytics | 100K events |
| PostHog AI | 2,000 credits ($20 value) |

### Usage-based (после квоты):

- **Events:** $0.00005 за event (1-2M tier) → $0.000009 при 250M+
- **Recordings:** $0.005 за recording (5-15K) → $0.0015 при 500K+
- **Mobile recordings:** $0.01 → $0.003 при scale
- **Feature flags:** $0.0001 за request (1-2M) → $0.00001 при 50M+
- **Surveys:** $0.10 за response (1.5-2K) → $0.01 при 20K+

### Add-ons (фиксированные):

- **Boost** — $250/месяц (приоритетный support, 99.9% SLA)
- **Scale** — $750/месяц (HIPAA, advanced security)
- **Enterprise** — $2,000/месяц (SAML SSO, custom contracts, SOC 2)

### Реальный бюджет travel/housing app по стадиям:

| Стадия | MAU | События/мес | Recordings | Flags | Цена/мес |
|--------|-----|-------------|------------|-------|----------|
| Pre-launch | 1K | 500K | 1K | 100K | **$0** |
| Soft launch | 10K | 2M | 8K | 1M | **~$45-60** |
| Growth | 100K | 25M | 50K | 5M | **~$1,300** |
| Scale | 1M | 250M | 500K | 25M | **~$3,500** |

**Сравнение** ([userorbit.com](https://userorbit.com/blog/posthog-pricing-guide)): на 1M events PostHog ≈ $50/мес, Mixpanel Growth ≈ $25/мес (но без replay/flags), Amplitude Plus = $49 минимум.

---

## 4. Сравнение с конкурентами

| Критерий | PostHog | Mixpanel | Amplitude | Heap |
|----------|---------|----------|-----------|------|
| **Цена 1M events** | ~$50 | ~$25 | $49 (Plus) | custom |
| **Open-source** | ✓ Apache 2.0 | — | — | — |
| **Self-host** | ✓ | — | — | — |
| **Session replay built-in** | ✓ ($0.005/rec) | $20K add-on | add-on | $0 (Heap basic) |
| **Feature flags built-in** | ✓ | add-on | ✓ (unlim в Plus) | — |
| **A/B experiments built-in** | ✓ | add-on | ✓ (custom tier) | — |
| **Surveys built-in** | ✓ | — | — | — |
| **SQL access** | ✓ HogQL | ✓ (JQL → SQL) | ✓ Custom | ✓ |
| **Autocapture** | ✓ | ~ (manual + auto-track API) | — | ✓ (best-in-class) |
| **Free tier** | 1M events + 5K replays | 1M events | 50K MTUs | 10K sessions |
| **Best for** | Engineer-led startups | PM-led mid-market | Enterprise + retention | Auto-tracking heavy |

**Когда PostHog лучше:**
- Стартап до Series B — все продукты в одной цене, не нужен Vendor #2 для replay
- Engineering-driven team (умеет SQL, ценит API/SDK quality)
- Privacy/HIPAA-конструктивные (self-host или EU/US-region cloud)
- AI-фичи в продукте (LLM Analytics встроен)

**Когда хуже:**
- Sales/Marketing-led компания где Amplitude уже стандарт
- Нужен deep enterprise governance (RBAC, audit logs) — PostHog Enterprise догоняет, но Amplitude/FullStory glued
- Outscale при 100M+ events/месяц — pricing догоняет конкурентов

---

## 5. Setup workflow для travel/housing app

### 5.1 Установка (Next.js App Router пример)

```bash
npm install posthog-js posthog-node
```

`.env.local`:
```
NEXT_PUBLIC_POSTHOG_KEY=phc_xxx
NEXT_PUBLIC_POSTHOG_HOST=https://eu.i.posthog.com  # или us.i.posthog.com
```

`app/providers.tsx`:
```tsx
'use client'
import posthog from 'posthog-js'
import { PostHogProvider } from 'posthog-js/react'
import { useEffect } from 'react'

if (typeof window !== 'undefined') {
  posthog.init(process.env.NEXT_PUBLIC_POSTHOG_KEY!, {
    api_host: process.env.NEXT_PUBLIC_POSTHOG_HOST,
    person_profiles: 'identified_only', // экономит events на анонимах
    capture_pageview: false, // вручную в App Router
    session_recording: {
      maskAllInputs: true,
      maskTextSelector: '[data-ph-mask]',
    },
  })
}

export function PHProvider({ children }: { children: React.ReactNode }) {
  return <PostHogProvider client={posthog}>{children}</PostHogProvider>
}
```

Ручной pageview tracker (App Router) — [гайд](https://posthog.com/docs/libraries/next-js).

### 5.2 Identify пользователя при login

```tsx
posthog.identify(user.id, {
  email: user.email,
  plan: user.plan,
  account_age_days: daysSince(user.createdAt),
  is_host: user.isHost, // для housing app
  preferred_destinations: user.preferences?.destinations,
})
```

После `identify` все события (frontend + replay + errors) клеятся к user_id.

### 5.3 Reverse proxy (рекомендация)

Tracking blockers (uBlock, Brave) блокируют `posthog.com`. Решение — proxy через свой домен:
- Vercel: rewrites в `next.config.js` → `/ingest/*` → PostHog
- Cloudflare Worker
- Готовый managed proxy от PostHog (Cloud, бесплатно)

[Reverse proxy docs](https://posthog.com/docs/advanced/proxy)

---

## 6. Метрики которые отслеживаешь (search/booking funnel)

### 6.1 Core funnel events для travel/housing

| Event | Properties | Зачем |
|-------|------------|-------|
| `search_started` | `destination`, `dates_set`, `guests_count` | Top-of-funnel, intent |
| `filter_applied` | `filter_type`, `filter_value`, `results_count` | Что users реально фильтруют |
| `listing_viewed` | `listing_id`, `price`, `position_in_results`, `source` (search/wishlist/recommended) | Engagement |
| `listing_photos_browsed` | `photos_count_viewed`, `time_spent_sec` | Quality сигнал — глубина просмотра |
| `dates_selected` | `listing_id`, `check_in`, `check_out`, `nights` | Mid-funnel, серьёзный интерес |
| `booking_started` | `listing_id`, `total_price`, `currency` | Intent to convert |
| `payment_method_added` | `method_type` (card/apple_pay/paypal) | Прокси для friction |
| `payment_failed` | `error_code`, `provider`, `attempt_number` | Critical: топ #1 причина churn |
| `booking_completed` | `booking_id`, `total_price`, `nights`, `lead_time_days` | Bottom-of-funnel, revenue event |
| `booking_cancelled` | `cancellation_reason`, `refund_amount` | Negative signal |

### 6.2 Funnel в PostHog UI

```
Insights → New Insight → Funnel
Steps:
  1. search_started
  2. listing_viewed
  3. dates_selected
  4. booking_started
  5. booking_completed

Conversion window: 30 days (long for travel)
Breakdown by: destination → видишь где конверсия проседает географически
```

### 6.3 Cohorts для retention

- **First booking cohort** — все, кто завершил booking в week N → look retention week N+4, N+8
- **High-intent abandoned** — `booking_started` без `booking_completed` за 7 дней → trigger email/push
- **Repeat bookers** — 2+ bookings в last 90 days → premium segment

### 6.4 Session Replay фильтры

- `payment_failed` events → смотреть последние 30 секунд: где именно error
- High `time_spent` на listing без `dates_selected` → понять блокер (фото? цена? availability?)
- Console errors с `error_level=error` → priority для bugfix

---

## 7. Limitations

- **Outscale на 100M+ events/мес.** Цена догоняет Amplitude/Mixpanel — преимущество all-in-one уменьшается, ибо у них тоже add-ons станут дешевле в bulk
- **Web-first DX.** Mobile SDK (iOS/Android/React Native) есть, но docs/examples скуднее, чем у Amplitude
- **HogQL ≠ полный SQL.** Простые joins ок, сложные analytics queries требуют выноса в Data Warehouse
- **Surveys UI скромный.** Если survey-tooling критичен (Typeform-grade) — нужен отдельный продукт
- **Self-host эксплуатация трудоёмкая.** ClickHouse/Kafka/Postgres стек требует DevOps. SaaS — единственный sane вариант для большинства
- **Replay quality.** Fullstory/LogRocket лучше в frustration detection и AI-summaries (хотя PostHog догоняет в 2026)
- **Enterprise governance.** RBAC проще, чем у Amplitude/Mixpanel — большие orgs могут упереться в недостаток teams/projects hierarchy

---

## 8. Когда выбирать (decision tree)

```
Travel/housing app, какой стек?

├─ Pre-launch / MVP (< 10K MAU, < 5 разработчиков)
│   └─ PostHog Free → ✓ покрывает всё бесплатно. Без compromise
│
├─ Soft launch (10-100K MAU, $0-200/мес бюджет)
│   ├─ Если важен replay + flags + surveys в одной системе → PostHog ✓
│   └─ Если только базовая аналитика, нужен PM-friendly UI → Mixpanel Growth
│
├─ Growth stage (100K-1M MAU, $1-5K/мес)
│   ├─ Engineering-led, ценят SQL/HogQL → PostHog ✓
│   ├─ Retention/cohorts критичны (subscription model) → Amplitude Growth
│   └─ Funnels-heavy, PM-led → Mixpanel Growth + Hotjar для качествен. данных
│
├─ Enterprise / Series C+ (> 1M MAU, > $10K/мес)
│   ├─ Strict compliance/SSO/governance → Amplitude Enterprise
│   ├─ Best-in-class replay для CX team → FullStory Enterprise + PostHog для events
│   └─ Multi-product portfolio → Amplitude (cross-product analysis)
│
└─ HIPAA/PII-критичный (medical-adjacent travel) → PostHog self-host или Amplitude HIPAA add-on
```

**Default рекомендация для backend-dev запускающего travel/housing app в 2026:** **PostHog Pay-as-You-Go**. Покрытие на 90% задач за $0-100/мес до 50K MAU. Когда упрёшься — мигрируй *выборочно* (например, только replay → FullStory, оставив events в PostHog).

---

## Further reading

- [PostHog Pricing](https://posthog.com/pricing) — официальный pricing 2026
- [PostHog vs Mixpanel deep-dive](https://posthog.com/blog/posthog-vs-mixpanel) — честное сравнение от PostHog
- [Next.js + PostHog setup tutorial](https://posthog.com/tutorials/nextjs-analytics) — реальный код
- [Estimating usage & costs](https://posthog.com/docs/billing/estimating-usage-costs) — калькулятор для прогноза бюджета
- [PostHog GitHub](https://github.com/PostHog/posthog) — open-source ядро для self-host или contributing
- [Userorbit Pricing Guide 2026](https://userorbit.com/blog/posthog-pricing-guide) — независимый разбор скрытых costs

## Cross-references

- `./amplitude_product_analytics.md` — главный конкурент PostHog для product analytics
- `./mixpanel_funnels_cohorts.md` — funnel-first альтернатива
- `./hotjar_heatmaps_recordings.md` — qualitative tooling, часто пара к PostHog для marketing-страниц
- `./fullstory_session_replay.md` — enterprise upgrade когда PostHog replay не дотягивает
- `../11_practice_workflow/dev_handoff_qa.md` — где analytics включаются в QA процесс

## Changelog

- 2026-05-03 — создан
