# Contentsquare — Experience Analytics для enterprise

> Источник: research-агент, 2026-05-03. Snapshot на момент создания.
> Покрывает: что это, ключевые модули (Experience Analytics + Heap product analytics + Hotjar SMB), Sense AI, pricing 2026, сравнение с Hotjar/FullStory, when-to-pick, application для travel/housing.

## TL;DR

**Contentsquare** (founded 2012, Paris/NY) — enterprise-tier digital experience analytics platform. **Behavioral analytics** (heatmaps, zoning, session replay, journey analysis) + **product analytics** (через приобретённый Heap, дек 2023) + **SMB layer** Hotjar (приобретён июль 2025). На май 2026 — три бренда под одним зонтом: **Contentsquare** (enterprise), **Heap** (mid-market product analytics), **Hotjar** (SMB heatmaps + surveys). Объединённая платформа в migration phase 2026. Pricing: непубличный, **$30K-500K+/год** (vs Hotjar $39-213/мес vs FullStory $80K-200K). Главный AI-продукт 2026 — **Sense** (autonomous AI agent, май 2025 announce, GA 2026). Ключевые отличия от FullStory: **zoning** (proprietary heat-aggregation), wider mobile coverage, **journey analysis** на 360-view. Используют 1,000+ enterprise клиентов: Best Buy, Sephora, ASOS, Walmart, L'Oreal, Booking.com (частично).

---

## 1. Что это

### 1.1 Позиционирование

Contentsquare = **«Digital Experience Analytics» (DXA)** category-defining vendor. Это не product analytics (как Mixpanel) и не session replay (как FullStory). Это **поведенческая аналитика на уровне UI**: где пользователь смотрит, кликает, скроллит, **как сегменты сравниваются**, что заставляет уйти с конкретного **элемента страницы**.

**Backend-dev mental model:**
- Mixpanel/Amplitude = APM для пользовательских действий (events as logs)
- FullStory = exception monitoring (session as stack trace)
- Contentsquare = **distributed tracing для UX** (где боль в каждой transaction)

### 1.2 История и поглощения

```
2012  Paris    Contentsquare founded by Jonathan Cherki (ex-Sephora)
2018  $42M Series C — расширение в US
2020  $190M Series D — covid digital boom
2021  $500M Series E — valuation $2.8B (Sixth Street, Bpifrance)
2023  Acquired Heap ($1.2B announce sep, complete dec) — product analytics
2025  Acquired Hotjar (was under Contentsquare since 2021 via Hotjar's parent
      acquisition; final integration jul 2025) — SMB layer
2026  Sense AI agent GA, unified platform migration в полном ходу
```

**Что важно:** платформа **в перестройке** (apr-jun 2026). Customers Hotjar мигрируют в новую модель. Старые URL (insights.hotjar.com) ещё работают, но новые tier-namings — Growth/Pro/Enterprise.

### 1.3 Что входит в стек 2026

```
┌─────────────────────────────────────────────────────────────┐
│ CONTENTSQUARE PLATFORM 2026 (post-merger)                    │
├─────────────────────────────────────────────────────────────┤
│ ENTERPRISE TIER                                                │
│ ├─ Experience Analytics (core: zoning, journey, replay)        │
│ ├─ Product Analytics (ex-Heap: events, funnels, retention)     │
│ ├─ Voice of Customer (surveys, on-site feedback)               │
│ ├─ Mobile App Analytics (iOS/Android SDK)                      │
│ └─ Sense AI (autonomous agent: чат + insights + actions)       │
├─────────────────────────────────────────────────────────────┤
│ SMB TIER (ex-Hotjar)                                            │
│ ├─ Observe (heatmaps + session recordings)                      │
│ ├─ Ask (surveys + feedback widgets)                             │
│ └─ Engage (user interviews + recruit)                           │
└─────────────────────────────────────────────────────────────┘
```

## 2. Ключевые features

### 2.1 Zoning (proprietary core feature)

**Что:** агрегированная heat-карта элементов страницы (button, image, text-block) с метриками: **click rate, hover rate, attractiveness, engagement, conversion impact, hesitation time, exposure rate**.

**Чем отличается от Hotjar heatmap:** Hotjar показывает **где кликнули** (raw points). Zoning показывает **что это за элемент** (semantic block) + **сколько он стоит в выручке**. Можно тыкнуть в любой UI-блок и увидеть «эта кнопка приносит $12K/мес, click-rate 4.2%, средний hover 1.8 сек».

**Backend-dev analog:** APM-span с custom attributes vs raw access logs. Семантика > сырых ивентов.

### 2.2 Session Replay

- Record video of session (с redaction чувствительных полей по policy)
- **Search by behavior** (не URL), e.g. «sessions where user rage-clicked and then bounced»
- Линковка с Datadog / Sentry / Zendesk: при ошибке → видео сессии
- Mobile native replay (iOS 4.44+, Android 4.41+ SDK на 2026)

### 2.3 Journey Analysis

- Multi-step funnel с automatic discovery (не только pre-defined sequence)
- **Sankey diagrams** flow между страницами/событиями
- Drop-off detection: «между шагом 3 и 4 теряется 47% mobile users»
- Cohort overlay: «mobile vs desktop drop-off на этом шаге»

### 2.4 Sense AI Agent (2026 flagship)

- **Conversational interface:** «Why are mobile bookings down 8% last week?»
- Sense **планирует** анализ (как human analyst): берёт zoning + journey + replay → формирует hypothesis → проверяет → возвращает actionable insight
- **Sense Project Context:** конфигурация под индустрию (travel, retail, fintech) и бизнес-цели
- **AI summaries** на zoning data — explain pattern в plain language
- Heatmap generation through chat: «show me tap heatmap для booking confirmation page on iOS»

### 2.5 Mobile Heatmaps (новое 2025-2026)

- **Tap heatmaps** — где пальцем нажимают (включая mis-taps)
- **Scroll heatmaps** — где остановились, что не дочитали
- **Available на Pro и Enterprise** (не Growth)
- **iOS 4.44.1+, Android 4.41.1+ SDK**

### 2.6 Frustration signals

Auto-detection поведенческих маркеров:
- **Rage clicks** — 3+ клика на элемент за <1сек
- **Dead clicks** — клик на не-кликабельный элемент
- **Error clicks** — клик после JS error
- **Form abandonment** — start form → не submit
- **U-turns** — back-back-back в сессии

## 3. Pricing 2026

### 3.1 Не-публичная модель

Contentsquare пишет «Contact for pricing» на сайте. Реальные annual contract values (по данным Vendr, GetApp, Capterra benchmarks 2026):

| Deployment size | Sessions/мес | ACV (annual contract value) |
|-----------------|--------------|----------------------------|
| Small | <500K | $30,000–$80,000 |
| Mid-market | 1M–3M | $50,000–$150,000 |
| Enterprise | 5M+ | $200,000–$500,000+ |
| Global enterprise (multi-region, mobile, replay, AI) | 10M+ | $500K–$1M+ |

### 3.2 Hotjar tier (мигрирует в Contentsquare)

| Tier | Price | Limits |
|------|-------|--------|
| Basic | $0 | 35 sessions/day, 3 heatmaps |
| Growth (new 2026) | $49/mo | мигрирует Plus customers |
| Pro (new 2026) | Custom | мигрирует Business/Scale |
| Enterprise | Custom | мигрирует largest accounts |

**Старая Hotjar модель** (Observe Plus $39, Business $99, Scale $213) ещё доступна в migration period 2026.

### 3.3 Что влияет на цену

- **Monthly sessions** (главный driver)
- **Number of properties** (websites/apps)
- **Modules** (Replay, Mobile, Voice of Customer, Heap product analytics)
- **AI features** (Sense — separate add-on на 2026)
- **Contract term** (12mo vs 24mo vs 36mo — 15-25% off)
- **Data retention** (default 13 mo, extended до 25 mo за extra)

### 3.4 Negotiation tips

- 20-35% off initial quote — стандарт при многолетнем коммите
- Q4 (oct-dec) — fiscal year end, лучшие скидки
- Bundling Heap + Contentsquare + Hotjar = better unit economics
- Avoid lock-in beyond 24mo: AI/feature roadmap меняется

## 4. Сравнение с альтернативами

### 4.1 Contentsquare vs Hotjar (внутри стека)

| Критерий | Hotjar (SMB) | Contentsquare (Enterprise) |
|----------|--------------|---------------------------|
| Цена/мес start | $39 | $2,500+ |
| Sessions/day | 35-500+ | unlimited (volume tiered) |
| Heatmaps | Раw clicks/scrolls | **Zoning** (semantic) |
| Replay search | Page URL, date | Behavior-based (rage, dead, error) |
| Mobile native | Limited | Full iOS/Android |
| Journey analysis | Funnels (Scale) | Full Sankey + cohorts |
| Surveys | Yes | Yes |
| Product analytics | No | Yes (через Heap) |
| AI agent | No | Sense (Pro+) |
| Best for | Marketers, SMB, MVP | Enterprise CX, multi-team, mobile |

### 4.2 Contentsquare vs FullStory

| Критерий | Contentsquare | FullStory |
|----------|---------------|-----------|
| Founded | 2012 (Paris) | 2014 (Atlanta) |
| Core focus | **Element-level zoning + journey** | **Session search + retroactive query** |
| Heatmaps | Zoning (proprietary, semantic) | Click maps, scroll maps |
| Journey | Sankey + multi-step, AI-assisted | Funnels via session search |
| Indexing | Aggregated zones | **Every interaction indexed** for retroactive search |
| Mobile | Strong (recent investment) | Strong (established) |
| AI 2026 | Sense agent (autonomous) | FullStory AI (similar push) |
| Pricing range | $30K-500K | $50K-200K |
| Integrations | Datadog, Adobe, Tealium, Segment | Datadog, Sentry, Jira, Slack |
| When better | Когда нужны **рекомендации по UI-элементам** для CRO | Когда нужны **debug** и customer support workflows |

### 4.3 Contentsquare vs Microsoft Clarity

**Clarity = бесплатный** (от Microsoft, no session limits). Базовые heatmaps + recordings + frustration signals. **Best for:** SMB, agencies, prototypes. **Не replaces** Contentsquare для:
- Mobile native
- Element-level zoning с monetary impact
- Journey analysis
- Multi-property, multi-team governance
- AI agent для analysis

### 4.4 Contentsquare vs PostHog

**PostHog** (open-source, engineer-led) ≠ Contentsquare (no-code, design/marketing-led). Разные buyers:
- PostHog buyer = engineering manager, CTO at startup/scale-up
- Contentsquare buyer = VP Customer Experience, Head of Digital, CMO

**Overlap:** оба делают session replay + product analytics. **Differ:** Contentsquare — semantic UI понимание, PostHog — event/SQL flexibility.

## 5. Setup / workflow

### 5.1 Implementation effort

```
Week 1-2:  Tag Manager / SDK install (web JS, mobile SDK)
Week 2-3:  Page categorization + zoning setup (manual + auto)
Week 3-4:  Goals/conversions defined в platform
Week 4-6:  Privacy compliance (GDPR config: PII masking, IP anonymization)
Week 6+:   Team training (Sense AI usage, journey analysis workshops)
```

### 5.2 Workflow для UI/UX дизайнера

**Daily:**
1. Open Sense → ask «what changed in conversion last 24h?»
2. Spotted issue → drill into zoning → see specific element under-performing
3. Pull 5-10 sessions where users hit that element → watch replays
4. Form hypothesis (e.g., «mobile CTA is below fold for iPhone SE»)

**Weekly:**
1. Pull journey report → identify top 3 drop-offs
2. For each: zoning analysis on the entry/exit page
3. Bring findings to PM/dev sync with screenshots/videos

**Monthly:**
1. Cohort comparison (new vs returning, mobile vs desktop)
2. A/B test hypothesis pipeline для следующего sprint
3. Voice of Customer survey insights — themes

### 5.3 Integration с существующим стеком

| Tool | Integration purpose |
|------|---------------------|
| Datadog | Error → linked session replay |
| Sentry | JS exception → session видео |
| Zendesk | Support ticket → user session видео |
| Salesforce | High-value account → behavior trail |
| Adobe Analytics | Bridge: page views → behavioral context |
| Segment | Centralized data routing |
| Optimizely / VWO | A/B variant → behavioral analysis |

## 6. Limitations

### 6.1 Цена

- **Самый дорогой tier среди session replay tools.** При <500K sessions/мес — Hotjar или Clarity дешевле в 10-50x.
- **Не подходит для startup pre-PMF** — overkill, Sense AI ROI не оправдает.

### 6.2 Vendor lock-in

- Аккумулированные **6-12 месяцев** zoning configurations и saved journeys — не экспортируются в другой инструмент. Migration cost огромный.
- SDK инструментов = ваши events связаны со схемой Contentsquare/Heap.

### 6.3 Privacy & compliance complexity

- GDPR/CCPA конфигурация требует legal involvement (что redact, IP anonymization rules, data residency)
- HIPAA-eligible нужен enterprise contract + BAA
- China deployment отдельный (data residency)

### 6.4 Sense AI на 2026 — ранний

- Hallucinations на edge-case datasets
- Не replaces senior analyst для complex root-cause
- Limited customization (что Sense знает про вашу domain — настраивается project context, но не deep)

### 6.5 Mobile-first weakness pre-2024

Contentsquare построен web-first. Mobile native catch-up — последние 2 года. На 2026 — paritet с FullStory, но <12 мес назад был behind.

### 6.6 Migration chaos 2026

Heap → Contentsquare consolidation, Hotjar → Contentsquare unified pricing — все мигрируют параллельно. Customers reporting:
- Confusion в support (different teams для different brands)
- Pricing surprises post-migration
- Data export/import между brands не seamless

## 7. Travel/housing app applicability

### 7.1 Когда брать для travel/housing

**Брать когда:**
- 1M+ monthly sessions (иначе overkill)
- Mobile-heavy (60%+ traffic) — нужны mobile heatmaps
- Multi-property booking flows (search → city → dates → guests → results → listing → booking)
- Enterprise team (PM + design + analytics + CRO + dev) совместная работа
- Need automated insight delivery (Sense AI для weekly digest)

**НЕ брать когда:**
- Pre-launch / <100K sessions/мес → Hotjar/Clarity достаточно
- B2B product, не consumer flow
- Engineering-led culture, no analyst support → PostHog лучше

### 7.2 Конкретные use-cases для booking app

#### Use-case 1: Identifying drop-off в booking funnel

Sense AI: «Show me journey from search results to payment confirmation, last 30 days, mobile only»
→ Sankey показывает 23% drop между «listing opened» и «booking started»
→ Zoning на listing page: CTA «Reserve» имеет click-rate 3.1% (industry avg 8-12%)
→ Sessions replays: users скроллят к amenities, потом возвращаются к photos, потом уходят
→ **Hypothesis:** CTA не sticky, теряется на длинной странице
→ A/B test: sticky CTA vs current → measure conversion

#### Use-case 2: Mobile keyboard issue в date picker

Frustration signal: rage clicks на date picker iOS Safari
→ Drill into 15 sessions с rage clicks
→ Pattern: keyboard перекрывает picker dropdown
→ Mobile zoning confirms: 47% taps попадают на keyboard, не date
→ Fix: native iOS date picker в WebView

#### Use-case 3: Pricing transparency hypothesis

Voice of Customer survey: «What stopped you from booking?»
→ Top theme: «hidden fees» (32% mentions)
→ Cross-check journey: 18% drop-off after «booking summary» reveal of taxes
→ Baymard data confirms: 39% abandon из-за extra costs
→ Action: показывать taxes inline в search results, не на final summary

### 7.3 Konkurencija на travel-сегменте

Booking.com, Airbnb, Expedia — **все используют комбинацию**:
- In-house experimentation platform (proprietary, не Contentsquare)
- Plus Adobe Analytics или Google Analytics 360 для baseline
- Plus FullStory ИЛИ Contentsquare для qualitative deep-dive
- Plus survey tool (Qualtrics, Typeform, in-house)

**Никто не полагается только на Contentsquare** для всей аналитики.

### 7.4 Rough sizing для booking app

```
MVP (week 1-12)              → Hotjar Plus ($39/mo) + GA4 (free)
Post-PMF (10K-100K MAU)      → Hotjar Business ($99) + Mixpanel ($49+)
Scale-up (100K-1M MAU)       → Heap (Contentsquare entry) или Amplitude
                              + Hotjar Scale ($213+)
Enterprise (1M+ MAU)         → Contentsquare full stack ($150K+/yr)
```

## Further reading

- [Contentsquare AI capabilities (2026)](https://contentsquare.com/platform/capabilities/ai/) — Sense agent, Insight Engine docs
- [Contentsquare 2026 release notes](https://support.contentsquare.com/hc/en-us/articles/42751336307217-Releases-and-Updates-for-2026)
- [Heap acquisition press release (dec 2023)](https://contentsquare.com/press/contentsquare-completes-acquisition-heap/)
- [Sense AI agent announcement (may 2025)](https://contentsquare.com/blog/contentsquare-announces-sense-ai-agent/)
- [Conversion Rates 2026 Benchmark Report](https://contentsquare.com/guides/digital-experience-benchmark/conversions/)
- [Hotjar vs FullStory comparison 2026](https://altimateguide.com/vs/hotjar-vs-fullstory)
- [Vendr Contentsquare pricing benchmarks](https://www.vendr.com/marketplace/contentsquare)
- [G2 Contentsquare reviews (1500+ reviews)](https://www.g2.com/products/contentsquare/reviews)

## Cross-references
- `./statsig_optimizely_experiments.md` — A/B testing platforms (Contentsquare integrates with both)
- `./analytics_landscape_2026.md` — Полная карта 8 tools, decision tree
- `./funnel_design_for_booking_apps.md` — Application Contentsquare для конкретных booking events
- `../02_ux_research/baymard_institute_2026.md` — research-backed benchmarks для cart/booking abandonment

## Changelog
- 2026-05-03 — создан
