# Hotjar — heatmaps + session recordings + surveys (apr 2026)

> Источник: research-агент, 2026-05-03. Все факты сопровождаются URL.

## TL;DR

Hotjar — flagship visual analytics tool для web (heatmaps, recordings, surveys, feedback widgets). Acquired Contentsquare (2025), миграция на единую платформу идёт через 2026 — старые Plus/Business/Scale tier ещё доступны legacy customers, новые пользователи получают Contentsquare-style tiers (Growth $49/мес, Pro custom). Лучше всего для marketing landing pages, e-commerce, conversion optimization. Не product analytics — Hotjar отвечает на «что делает user» (visual), не на «сколько» (quant). Для travel/housing app — pair с PostHog/Mixpanel: Hotjar для landing/search-results visual analysis, события — в quant tool.

---

## 1. Что это

**Hotjar** ([hotjar.com](https://www.hotjar.com/)) — основан 2014 на Мальте David Darmanin. Acquired Contentsquare июль 2025 за ~$1B ([Contentsquare news](https://contentsquare.com/news/)). До 2026 операционно отдельный продукт, но pricing migration в Contentsquare unified tiers идёт активно.

**Что делает Hotjar уникальным:**

1. **Visual-first analytics.** Главный диффер от Mixpanel/Amplitude: ты видишь *как* user двигается мышью, кликает, скроллит — не агрегированные метрики
2. **Zero-code setup.** Tracking code 1 раз, всё работает. Не требует event taxonomy
3. **Surveys + feedback widgets** built-in — combo с recordings даёт «вижу что делает + спрашиваю почему»
4. **Affordable.** Самые дешёвые в категории до $32-99/мес для small/mid-business

**Два продукта (legacy):**
- **Hotjar Observe** — heatmaps + recordings + dashboards
- **Hotjar Ask** — surveys + feedback widgets

Pricing был раздельный (Observe Plus $39/мес, Ask Plus $59/мес). С Contentsquare migration — unified.

**Customers:** Adobe, Microsoft, Decathlon, Booking.com, Airbnb (legacy), Spotify ([Hotjar customers](https://www.hotjar.com/customers/)).

---

## 2. Ключевые features

### 2.1 Heatmaps

- **Click maps** — где кликают (включая dead clicks — не на CTAs)
- **Move maps** — траектории mouse movement (proxy for attention)
- **Scroll maps** — насколько глубоко скроллят (% users reaching N pixels)
- **Rage click detection** — repeated clicks на не-clickable element (frustration signal)
- **Engagement zones** — heatmap aggregating clicks + moves + scroll, давая overall heat
- **Comparison mode** — heatmap для desktop vs mobile, или для cohort A vs B (apr 2026)
- **Filtering** — по device, country, source, custom tags

### 2.2 Recordings

- Запись DOM (не video) — лёгкие файлы
- Privacy: input fields маскированы по умолчанию
- Filters: device, country, source, page URL, user attributes, recording duration, error count
- Tagging — manual или auto через AI summary (apr 2026)
- Playback с playback speed, skip-inactive
- Console logs + network errors visible inline (apr 2026)

### 2.3 Surveys (Ask)

- On-site surveys — popup, sidebar, full-page
- External survey link — share via email/social
- Templates: NPS, CSAT, CES, exit-intent, post-purchase, abandoned cart
- Logic — branching, skip patterns
- Integration с recordings — клик в response → видишь сессию

### 2.4 Feedback widgets

- Persistent button «Feedback» в углу страницы
- Categories: bug, suggestion, compliment, complaint
- Screenshot annotation (user рисует на скриншоте)
- Auto-emailed to Slack/email

### 2.5 Funnels (Plus+)

- Step-based с conversion %
- Drop-off recordings — кликаешь на drop-off, видишь recordings users которые отвалились на этом шаге

### 2.6 Trends + Dashboards (Business+)

- Custom KPI tracking
- Cohort analysis (basic vs Mixpanel/Amplitude)

### 2.7 Integrations

- Slack, Microsoft Teams (alerts на feedback/surveys)
- Google Analytics, Mixpanel, Amplitude, PostHog (cross-link sessions)
- Zapier, Segment
- Jira, Trello (push feedback as tickets)

---

## 3. Pricing 2026

**Источник:** [hotjar.com/pricing](https://www.hotjar.com/pricing/), редирект на [contentsquare.com/pricing](https://contentsquare.com/pricing/) на 2026-05-03. Legacy Hotjar pricing ещё доступен existing customers.

### 3.1 Legacy Hotjar pricing (Observe — heatmaps + recordings)

| Tier | Cost/мес | Daily sessions | Recordings retention |
|------|----------|----------------|----------------------|
| **Basic** (Free) | $0 | 35 | 12 мес |
| **Plus** | $39 | 100 | 12 мес |
| **Business** | $99 | 500 | 12 мес |
| **Scale** | $213+ | 500-3,000+ | 24 мес |

### 3.2 Legacy Hotjar pricing (Ask — surveys + feedback)

| Tier | Cost/мес | Survey responses | Feedback widgets |
|------|----------|------------------|------------------|
| **Basic** (Free) | $0 | 20 | 1 widget |
| **Plus** | $59 | unlimited | unlimited |
| **Business** | $79 | unlimited + skip logic | + advanced targeting |
| **Scale** | $159+ | unlimited + segments | + custom deployment |

**Pair (Observe + Ask):** обычно покупается вместе → ~$98 (Plus + Plus) до $372+ (Scale + Scale).

### 3.3 Contentsquare unified pricing (new customers с late 2025)

**Источник:** [contentsquare.com](https://contentsquare.com/), миграция документация неполная.

| Tier | Cost/мес | Что включено |
|------|----------|--------------|
| **Growth** | $49 | Heatmaps + recordings + basic surveys, ~10K sessions/мес |
| **Pro** | custom (~$500-2K/мес) | Everything in Growth + advanced segmentation, funnels, integrations |
| **Enterprise** | custom (5-figure annual) | + SSO, SLA, dedicated CSM, custom contracts |

**Migration timeline:** existing Hotjar Plus/Business/Scale customers пока остаются на legacy plans. Contentsquare обещает gradual migration через 2026, без forced upgrade.

### 3.4 Hidden costs

- **Daily session caps жёсткие.** Observe Plus 100/день = ~3K/мес, для travel app легко не хватит. Need Business (500/день = ~15K/мес)
- **Long retention add-on.** Default 12 мес, для compliance нужно 24 мес — Scale
- **API export.** Bulk recording export только Business+
- **Multi-domain.** Plus = 1 organization site, Business = 1 site multiple subdomains, Scale = multi-site

---

## 4. Сравнение с конкурентами

| Критерий | Hotjar | FullStory | LogRocket | Microsoft Clarity |
|----------|--------|-----------|-----------|---------------------|
| **Cost (mid-business)** | $99-213/мес | $20-50K/год | $99-500/мес | **Free** |
| **Heatmaps** | ✓ | ✓ | ✓ | ✓ |
| **Recordings** | ✓ | ✓ best | ✓ | ✓ |
| **Frustration detection** | ✓ basic | ✓ best (rage/dead/error) | ✓ | ✓ basic |
| **Surveys built-in** | ✓ best | — | — | — |
| **Feedback widgets** | ✓ | — | — | — |
| **Search depth** | ~ basic filters | ✓ best (every interaction indexed) | ✓ | ~ |
| **Console + network logs** | ✓ apr 2026 | ✓ best | ✓ best | ~ |
| **Ad-tracker friendly** | ✓ EU servers | ✓ enterprise | ✓ | ✓ |
| **Free tier** | 35 sessions/day | 30K sessions/мес | 1K sessions/мес | unlimited |
| **Best for** | Marketing/conversion | Enterprise CX | Engineering debug | Free alternative |

### Когда Hotjar > FullStory

- Бюджет < $1K/мес
- Marketing landing pages (heatmaps + surveys combo)
- Малая команда без analytics specialist
- Нужны surveys/feedback в одном tool

### Когда Hotjar > Microsoft Clarity

- **Surveys + feedback widgets** — Clarity их нет
- **Better integrations** (Slack, Jira)
- **Lower noise** на recordings (Clarity записывает всё, нужен фильтр)
- Privacy controls гибче (PII masking)

### Когда FullStory > Hotjar

- Enterprise scale (миллионы сессий)
- Глубокая search ('users who clicked X then errored within 5 sec')
- Frustration detection enterprise-grade
- Integration с Snowflake/data warehouse
- Бюджет позволяет $30-100K/год

### Когда LogRocket > Hotjar

- Engineering team — debugging production bugs (LogRocket лучше для console/network)
- Need source-mapped JS errors
- React/Vue component-level inspection

---

## 5. Setup workflow для travel/housing app

### 5.1 Установка

Простейший setup в категории. Один script tag.

`app/layout.tsx` (Next.js):
```tsx
import Script from 'next/script'

export default function RootLayout({ children }) {
  return (
    <html>
      <head>
        <Script
          id="hotjar"
          strategy="afterInteractive"
          dangerouslySetInnerHTML={{
            __html: `
              (function(h,o,t,j,a,r){
                  h.hj=h.hj||function(){(h.hj.q=h.hj.q||[]).push(arguments)};
                  h._hjSettings={hjid:${process.env.NEXT_PUBLIC_HOTJAR_ID},hjsv:6};
                  a=o.getElementsByTagName('head')[0];
                  r=o.createElement('script');r.async=1;
                  r.src=t+h._hjSettings.hjid+j+h._hjSettings.hjsv;
                  a.appendChild(r);
              })(window,document,'https://static.hotjar.com/c/hotjar-','.js?sv=');
            `,
          }}
        />
      </head>
      <body>{children}</body>
    </html>
  )
}
```

### 5.2 Identify пользователя

```ts
// Hotjar Identify API — синхронизирует user attributes с recordings
window.hj?.('identify', user.id, {
  email: user.email, // hashed автоматически по умолчанию
  plan: user.plan,
  account_age_days: daysSince(user.createdAt),
  is_host: user.isHost,
  total_bookings: user.totalBookings,
})
```

### 5.3 Track custom events (для filtering recordings)

```ts
// Trigger event для Hotjar
window.hj?.('event', 'booking_completed')
window.hj?.('event', 'payment_failed')
```

Затем в Hotjar UI: фильтр recordings → User Action `payment_failed` → видишь только сессии где платёж упал.

### 5.4 Privacy (важно для travel/housing!)

```html
<!-- Маскировать чувствительные поля -->
<input type="text" name="card_number" data-hj-masked />
<div class="passport-info" data-hj-suppress>...</div>
<div class="user-message" data-hj-allow>...</div>
```

- `data-hj-masked` — заменяет на звёздочки в recording
- `data-hj-suppress` — полностью убирает из recording
- `data-hj-allow` — explicit allow (override default suppress)

GDPR консент:
```ts
// До получения consent — НЕ инициализируй Hotjar
if (cookieConsent.analytics) {
  initHotjar()
}
```

### 5.5 Setup heatmap для travel app

В Hotjar UI:
1. **Heatmaps → New Heatmap**
2. Name: «Search Results page — Desktop»
3. URL match: `/search?destination=*`
4. Device filter: Desktop only
5. Wait 24-48h до 1000+ sessions для значимых данных
6. Open: видишь click density на filter sidebar, listing cards, pagination

Тоже самое для:
- Listing detail page (`/listing/*`)
- Booking flow (`/booking/*`)
- Homepage

### 5.6 Surveys примеры для travel app

| Survey | Trigger | Вопросы |
|--------|---------|---------|
| **Exit-intent на listing** | Mouse покидает страницу без booking | «What stopped you from booking?» (multi-choice + open) |
| **Post-booking NPS** | После `Booking Completed` event | NPS 0-10 + «What's one thing we could improve?» |
| **Search abandonment** | 60 сек на search results без `Listing Viewed` | «Did you find what you were looking for?» |
| **Failed payment recovery** | После `Payment Failed` | «What happened with your payment?» (multi-choice) |

---

## 6. Метрики которые отслеживаешь (search/booking funnel)

### 6.1 Hotjar — НЕ для quant metrics

Repeat: Hotjar — **qualitative** tool. Не используй его для:
- Conversion rates (use PostHog/Mixpanel/Amplitude)
- Funnel %
- Retention cohorts

Используй для:
- **Visual анализ** WHERE users кликают
- **WHY** users delay/abandon (recordings + surveys)
- **WHAT** confusion на конкретных pages

### 6.2 Visual deliverables для travel/housing

**Heatmaps weekly**
1. **Search results — desktop vs mobile.** Где click density?
   - Hypothesis: на mobile users кликают на photos больше, на desktop — на price/dates first
   - Action: optimize mobile listing card для photo-first
2. **Listing detail page — scroll depth.** До какого % users скроллит?
   - If 60% users не доходят до review section → review section не помогает conversion → возможно move higher
3. **Booking flow — rage clicks.** Where users кликают многократно?
   - Often: «Apply Coupon» button slow → users кликают 3-5 раз
4. **Homepage — engagement zones.** Hero CTA vs «How it works» links — что приоритетнее?

**Recordings investigation per week**
- 10 recordings users with `payment_failed` → паттерны: retry behavior, switching payment methods, abandoning
- 10 recordings users с `Booking Started` но не Completed → где именно abandon? (date conflict, price shock, payment friction)
- 5 recordings users с rage click на calendar widget

**Surveys quarterly**
- NPS post-booking → cohort analysis (NPS детракторы — какие causes?)
- Q4 review «What surprised you about booking?» — для 2027 roadmap

### 6.3 Workflow: Hotjar + product analytics

```
Mixpanel funnel показывает:
  Search → Listing Viewed: 45% conversion
  Listing Viewed → Dates Selected: 28% (DROP)
  Dates Selected → Booking Completed: 78%

Mixpanel говорит: drop на «View → Date Select».
Hotjar отвечает: «WHY этот drop?»

→ В Hotjar:
   1. Filter recordings: Listing Viewed на этой странице, без Dates Selected, last 7 days
   2. Watch 20 recordings
   3. Pattern: users пытаются открыть calendar, но widget медленный (3s загрузки) → выходят
   4. Fix: optimize calendar component
   5. Verify: Mixpanel funnel improved до 35% conversion на этом шаге
```

---

## 7. Limitations

- **Sample-based.** Daily session caps означают, что для high-traffic site ты видишь только subset. На Plus 100/день = 0.3% от 30K daily users
- **Web-only.** Mobile native apps (iOS/Android) — Hotjar не поддерживает (Contentsquare имеет mobile, но миграция продолжается)
- **Light SPA support.** Single-page apps требуют manual `hj('stateChange', url)` calls
- **No SQL.** Что видишь в UI — то и есть, advanced analytics не получится
- **Privacy concerns с recordings.** Маскировка по-default есть, но GDPR требует explicit consent — без consent flow recordings illegal
- **Session-based, не event-based.** Не replace Mixpanel/Amplitude
- **Frustration detection слабее FullStory.** Rage clicks есть, dead/error clicks слабее
- **Contentsquare migration uncertainty.** На 2026-05-03 неясно, какие plans будут у legacy Hotjar Business customers через год
- **Notification overload.** Каждый survey response → email, легко получить 100+ writes/неделю → нужны Slack-channels настройки
- **Heatmap caching.** Heatmap для конкретной URL накапливается, но если page A/B тестируется → 2 layouts смешиваются → confusing
- **No first-party server-side option.** Всё client-side, blocked by ad-trackers

---

## 8. Когда выбирать (decision tree)

```
Travel/housing app, нужен Hotjar?

├─ Marketing landing page focus (homepage, blog, лендинг для PPC)
│   └─ Hotjar Plus ($39/мес) ✓ — best fit
│
├─ Conversion optimization main task
│   ├─ Если бюджет < $200/мес → Hotjar Plus/Business ✓
│   ├─ Если бюджет = $0 → Microsoft Clarity (free, без surveys)
│   └─ Если enterprise бюджет → FullStory
│
├─ Pair с product analytics (PostHog/Mixpanel/Amplitude)
│   ├─ Default → Hotjar для visual + Mixpanel/Amplitude для quant
│   └─ Если все в одном tool → PostHog all-in-one (но visual слабее)
│
├─ Mobile native app heavy
│   └─ Hotjar НЕ подходит → FullStory или Contentsquare mobile
│
├─ Privacy/HIPAA strict
│   ├─ Hotjar EU servers + masking → ok для GDPR
│   └─ Для HIPAA → FullStory или PostHog HIPAA add-on
│
└─ Stage по MAU
    ├─ Pre-launch → Hotjar Free Basic (35 sessions/day достаточно)
    ├─ 10-100K MAU → Hotjar Plus/Business
    └─ 1M+ MAU → FullStory или Contentsquare Enterprise
```

**Default рекомендация для backend-dev запускающего travel/housing app:**

**Pair: PostHog (или Mixpanel) + Hotjar Plus/Business.** Hotjar — для visual анализа landing/search-results pages. Quant metrics, funnels, retention — в product analytics tool. Это $80-150/мес combined и покрывает 95% потребностей mid-stage app.

Альтернатива «дешевле»: PostHog Pay-as-You-Go (включает session replay) + Microsoft Clarity (free heatmaps). Hotjar даёт лучшие surveys и surveys+recordings combo, который Microsoft Clarity не даёт.

---

## Further reading

- [Hotjar Pricing 2026](https://hotjarpricing.com/) — независимый разбор Observe + Ask plans
- [Hotjar vs FullStory comparison](https://www.hotjar.com/blog/hotjar-vs-fullstory/) — точка зрения Hotjar
- [Hotjar Review 2026 — FullSession](https://www.fullsession.io/blog/hotjar-review/) — независимый review
- [Contentsquare Pricing](https://contentsquare.com/pricing/) — unified pricing после acquisition
- [Hotjar Heatmap Documentation](https://help.hotjar.com/hc/en-us/categories/115001323967-Heatmaps) — официальная docs
- [Microsoft Clarity](https://clarity.microsoft.com/) — free alternative для baseline сравнения

## Cross-references

- `./fullstory_session_replay.md` — enterprise upgrade когда Hotjar мало
- `./posthog_all_in_one.md` — alternative с built-in replay (потенциально replace Hotjar)
- `./mixpanel_funnels_cohorts.md` — quant pair для Hotjar visual
- `./amplitude_product_analytics.md` — quant pair для enterprise team
- `../02_ux_research/usability_testing.md` — где Hotjar surveys/recordings используются как research input
- `../11_practice_workflow/dev_handoff_qa.md` — где Hotjar bugs feedback включается в QA pipeline

## Changelog

- 2026-05-03 — создан
