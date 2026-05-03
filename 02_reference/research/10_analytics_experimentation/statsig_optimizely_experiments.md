# Statsig + Optimizely — Feature Flags + A/B Testing platforms

> Источник: research-агент, 2026-05-03. Snapshot.
> Покрывает: что есть Statsig (all-in-one platform), Optimizely (legacy enterprise), pricing 2026, side-by-side, when-which, integration с design workflow для travel/housing.

## TL;DR

Два полюса experimentation tooling 2026:
- **Statsig** (founded 2021, ex-Facebook eng) — **all-in-one** modern platform: feature flags + A/B testing + product analytics + session replay + warehouse-native. Free tier до 1M MTU. Pro $150/мес. Enterprise custom. Engineering-led, transparent pricing, generous free tier.
- **Optimizely** (founded 2010, public via merger) — **enterprise legacy**, два отдельных продукта: Web Experimentation (visual editor для marketers) + Feature Experimentation (server-side flags для devs). Opaque pricing, $36K-300K+ annual. Marketing-led, established, used by Fortune 500.

**Decision rule (apr 2026):** новый продукт + engineering team → Statsig (90% случаев). Существующий enterprise stack + non-tech CRO team → Optimizely. Никогда не «и тот и тот» (overlap почти полный).

---

## 1. Что это

### 1.1 Statsig — modern unified platform

**Founded:** 2021 в Сиэтле, by Vijaye Raji (ex-VP Engineering at Facebook, built FB experimentation at scale).
**Funding:** Series B $43M (2022), Series C $100M (2024), valuation ~$1.5B на 2026.
**Customers 2026:** OpenAI (uses for ChatGPT experiments), Notion, Figma, Microsoft, Atlassian, Cruise, SoFi, Eventbrite, Brex.

**Core thesis:** experimentation tools десятилетие были fragmentized: Optimizely для marketing, LaunchDarkly для flags, Mixpanel для analytics, FullStory для replay. **Statsig объединяет всё** в один продукт с **transparent pricing** + generous free tier.

**Что входит (all in one platform):**
- Feature flags / config (unlimited на всех tiers)
- A/B testing + multivariate experiments
- Product analytics (events, funnels, retention, cohorts)
- Session replay (50K/мес free)
- AI/LLM experiments (для prompt versioning)
- Warehouse-native deployment (data stays in Snowflake/BigQuery/Redshift)

### 1.2 Optimizely — enterprise legacy

**Founded:** 2010 в San Francisco, by Dan Siroker, Pete Koomen (ex-Google).
**Acquisitions:** Episerver (2020) → renamed «Optimizely» platform. Welcome (2021), Zaius (2021).
**Customers:** Microsoft, IBM, Visa, eBay, Levi's, BBC, Atlassian (transition tier), HP, Sony.

**Two product lines:**
1. **Web Experimentation** — visual editor для no-code A/B tests на front-end. Buyer: marketing/CRO team.
2. **Feature Experimentation** (бывший Optimizely Full Stack, бывший Rollouts) — server-side feature flags + A/B testing для dev. Buyer: engineering.

Plus **Personalization, Recommendations, Web Content** (CMS) — отдельные продукты под одним lic suite.

**Что важно:** Optimizely — **multiple products, multiple licenses**, separate UIs, separate pricing. Не unified.

## 2. Ключевые features

### 2.1 Statsig features

#### Feature flags
- **Unlimited на всех tiers** (free → pro → enterprise) — нет искусственного лимита
- Targeting: user attributes, segments, gradual rollout %, geo, custom rules
- Multi-environment (dev/staging/prod) с promotion workflow
- SDKs: 12+ languages (JS, React, Node, Python, Go, Java, Swift, Kotlin, Ruby, PHP, Rust, .NET)

#### A/B testing
- **Sequential testing** built-in (peeking-safe)
- **CUPED variance reduction** auto-applied
- **SRM (sample ratio mismatch) detection** автоматический
- Metrics with **deltas vs control** + significance + confidence intervals
- Bayesian + Frequentist оба supported
- **Holdout groups** для long-term tracking
- **Mutual exclusion** для overlapping tests

#### Product analytics
- Auto-capture (нет manual instrumentation)
- Funnels, retention, cohorts, paths
- Forwarded events: автоматически в Mixpanel/Amplitude/own warehouse если хочешь

#### Session replay
- 50K/мес FREE
- Frustration signals (rage click, dead click, error)
- PII redaction по policy
- Linked к experiments (см. как пользователь experiences variant)

#### Warehouse-native
- Data **не покидает** ваш Snowflake / BigQuery / Redshift
- Statsig делает compute поверх вашего warehouse (не «отправь нам данные»)
- Compliance win для regulated industries

#### LLM experiments (новое 2025-2026)
- Version prompts as configs
- A/B test prompt v1 vs v2 на real traffic
- Метрики: latency, cost, quality scores, user feedback
- Cache strategies as flag

### 2.2 Optimizely features

#### Web Experimentation (no-code)
- **Visual editor** drag-drop changes на live site
- Targeting: cookies, URL, geo, device, custom JS conditions
- Stats Engine — proprietary sequential testing (Always Valid p-values)
- Personalization: 1-to-1 audience-based content
- Cross-device tracking via stitching

#### Feature Experimentation (developer)
- Server-side flags (Datafile-based)
- Multi-environment
- SDKs: 9+ languages (similar coverage Statsig)
- Mutually exclusive groups
- Mutex tests with controlled traffic split

#### Stats Engine (Optimizely-specific)
- **Always Valid Inference** — proprietary peeking-safe statistics
- p-values ajustированы для unlimited interim looks
- More conservative than Bayesian, less than naive Bonferroni

#### Integrations
- Adobe Analytics, GA4, Tealium, Segment
- Salesforce, Marketo, HubSpot
- Slack, Teams для notifications
- Tag managers (GTM, Tealium iQ)

### 2.3 Side-by-side feature parity

| Feature | Statsig | Optimizely |
|---------|---------|------------|
| Feature flags | ✓ Unlimited all tiers | ✓ (Feature Exp product) |
| A/B testing | ✓ (built-in) | ✓ (separate Web/Feature Exp) |
| Visual editor | — (server-side focus) | ✓ (Web Experimentation) |
| Product analytics | ✓ (built-in) | — (separate Optimizely Data Platform) |
| Session replay | ✓ 50K/mo free | — (integration with FullStory) |
| Warehouse-native | ✓ Snowflake/BQ/Redshift | — (cloud only) |
| Bayesian stats | ✓ | ~ (Stats Engine — sequential, not pure Bayes) |
| Sequential testing | ✓ | ✓ Always Valid Inference |
| CUPED | ✓ Auto | — Manual via custom metrics |
| Free tier | ✓ Generous (1M MTU) | — None |
| LLM experiments | ✓ (new 2025-2026) | — |
| AI insights | ✓ Statsig AI assist | ✓ Opal AI (2024+) |

## 3. Pricing 2026

### 3.1 Statsig

```
┌─────────────────────────────────────────────────────────┐
│ FREE                                                     │
│  1M MTUs/мес                                              │
│  2M events/мес                                            │
│  Unlimited flags + config checks                          │
│  50,000 session replays/мес                               │
│  Analytics + experimentation included                     │
│  1-year analytics retention                               │
│  Unlimited seats                                          │
│  Community support                                        │
├─────────────────────────────────────────────────────────┤
│ PRO — $150/мес стартовая (auto-scales)                    │
│  Up to 1M MTUs base                                       │
│  5M events/мес included, then $0.05 / 1K events           │
│  5 feature seats included                                 │
│  All free features +                                      │
│  Priority support                                         │
│  Slack notifications                                      │
│  Custom dashboards                                        │
├─────────────────────────────────────────────────────────┤
│ ENTERPRISE — Custom (typical $30K-150K/yr)                │
│  Unlimited MTUs                                           │
│  Volume discount on events                                │
│  Warehouse-native deployment                              │
│  SSO + SAML + SCIM                                        │
│  Dedicated infrastructure option                          │
│  Custom data retention                                    │
│  SLAs (99.99% uptime)                                     │
│  Audit logs, advanced governance                          │
│  Dedicated CSM                                            │
└─────────────────────────────────────────────────────────┘
```

**Pricing калькулятор:** [statsig.com/pricing](https://statsig.com/pricing) — публичный.

### 3.2 Optimizely

**Все custom, никаких public prices.** Benchmarks (по Vendr, G2, TrustRadius 2026):

| Product | Small (typical ACV) | Mid-market | Enterprise |
|---------|--------------------|-----------:|-----------:|
| Web Experimentation | $36K-60K | $60K-150K | $150K-500K+ |
| Feature Experimentation | $25K-50K | $50K-120K | $120K-300K+ |
| Both bundled | — | $80K-200K | $200K-500K+ |
| + Personalization add-on | — | +$50K | +$150K |
| + Optimizely Data Platform | — | +$40K | +$100K+ |

**Total enterprise (full suite Web + Feature + Personalization + ODP):** $400K–$1M+ annual.

### 3.3 Cost comparison example

**Сценарий:** mid-market product, 500K MAU, 10M events/mo, 30 experiments/yr.

```
STATSIG (Pro):
  Base $150/мес = $1,800/yr
  Events overage: 10M-5M = 5M extra → 5,000 × $0.05 = $250/мес = $3,000/yr
  Session replay: included 50K free, additional ~$0.01/recording → ~$1,200/yr
  TOTAL: ~$6,000/yr

OPTIMIZELY (Web + Feature):
  Web Exp: $50,000/yr
  Feature Exp: $40,000/yr
  TOTAL: ~$90,000/yr (15x more)
```

**Catch:** Optimizely включает что-то Statsig не делает (visual editor, established Stats Engine reputation, mature integrations stack). Question — нужно ли.

## 4. Сравнение с альтернативами

### 4.1 Statsig vs LaunchDarkly (feature flags pure-play)

| Аспект | Statsig | LaunchDarkly |
|--------|---------|--------------|
| Core focus | All-in-one platform | Feature flags first |
| A/B testing | Built-in core | Add-on product |
| Analytics | Built-in core | — (integrate elsewhere) |
| Pricing | Generous free | $10/seat starter, $20+ at scale |
| Best for | Need full stack | Need only flags, very mature SDK ecosystem |

### 4.2 Optimizely vs VWO (Visual Web Optimizer)

| Аспект | Optimizely | VWO |
|--------|-----------|-----|
| Visual editor | Strong | Strongest (industry-leading UX) |
| Stats engine | Always Valid | Bayesian default |
| Pricing | Enterprise-only $36K+ | $355/mo Growth, $999 Pro, custom Enterprise |
| Integration ecosystem | Larger | Solid |
| Best for | Enterprise + Adobe stack | Mid-market CRO teams |

### 4.3 Statsig vs PostHog

Оба all-in-one. Различие:
- **PostHog:** open-source roots, self-host option, more analytics-first
- **Statsig:** experiments-first, more mature stats engine, warehouse-native

Reach: PostHog typically выбирают когда нужен **self-host для compliance**. Statsig — когда experiments-rigor важнее (CUPED, sequential, SRM auto).

### 4.4 Statsig vs GrowthBook

**GrowthBook** = open-source experimentation platform, MIT license. Self-host или cloud.

| Аспект | Statsig | GrowthBook |
|--------|---------|------------|
| Source | Closed | Open-source |
| Hosting | Cloud or warehouse-native | Self-host or cloud |
| Pricing | Generous free, paid tiers | Free OSS, paid cloud |
| Maturity | Larger team, more polished UX | Smaller team, more flexible |
| Stats | CUPED, sequential, Bayesian, Frequentist | Bayesian default + frequentist |
| Best for | Want production-grade with polish | Want open-source, full control |

## 5. Setup / workflow

### 5.1 Statsig setup (typical 1-week)

```
Day 1: Account создан, install JS SDK + server SDK (Node/Python/Go)
Day 2: Define metric instrumentation (auto-capture + custom events)
Day 3: Create first feature flag, ship to 1% users
Day 4: Verify exposure через dashboard, проверить metrics flow
Day 5: Launch first A/B test (variant assignment + metric tracking)
Week 2+: CUPED auto-enabled, sequential testing default
```

### 5.2 Optimizely setup (typical 4-8 weeks)

```
Week 1: Sales call → trial → contract negotiation
Week 2-3: Implementation kick-off, dedicated CSM assigned
Week 3-4: Snippet install (Web Exp) + SDK install (Feature Exp)
Week 4-5: Goal/metric definition workshops
Week 5-6: Audience targeting setup, first test design
Week 6-8: Stakeholder training (marketers + devs separately)
Week 8+: First test live
```

### 5.3 Workflow patterns для UI/UX дизайнера

#### Pattern 1: «Design → Flag → Experiment»

```
1. Designer ships variant в Figma
2. Dev wraps в feature flag (Statsig SDK call)
3. Statsig dashboard: toggle 5% rollout → monitor SRM
4. Auto-launch experiment: 50/50 split, target metric defined
5. Wait 2 weeks (sample size pre-calculated)
6. Read result → Bayesian probability variant > control
7. Ship 100% if win, kill flag if lose
```

#### Pattern 2: «Multi-arm для design exploration»

```
3-4 design variants (different button colors, copy, layout)
Statsig: multi-arm A/B/C/D test
Mutual exclusion с другими running tests
Holdout 5% control to never see any variant (long-term holdout)
```

#### Pattern 3: «Holdback для feature retirement»

```
Feature ship 95%, hold back 5% to legacy version
6 months: measure if removing legacy hurts retention
If no → safely retire legacy code
```

### 5.4 Integration с design tools

**Figma + Statsig:**
- No native integration на 2026
- Pattern: Storybook для variant components → Code Connect → Figma → Dev wraps в flag

**Figma + Optimizely:**
- Optimizely Browser Plugin: preview variants in browser
- No deeper Figma integration

**Best practice:** dev переводит Figma variants → React component с `useExperiment('flag_name')` hook → Statsig/Optimizely SDK assigns.

## 6. Limitations

### 6.1 Statsig limitations

- **Newer** = меньше публичных case studies vs Optimizely (10+ years)
- **Visual editor отсутствует** — нужен dev для каждого UI test (хорошо для quality, плохо для marketers)
- **Self-hosting нет** (warehouse-native ≠ self-host)
- Free tier 50K replays/мес = быстро hit cap при scale
- AI/LLM experiments features ещё young, edge cases

### 6.2 Optimizely limitations

- **Opaque pricing** — sales-driven, no calculator
- **Two products = two contracts** для Web + Feature Exp
- **Stats Engine** менее transparent чем Bayesian (proprietary)
- **Slow innovation pace** — enterprise-grade governance, но features lag Statsig
- **Visual editor frequent breakage** при SPA / heavy JS frameworks (React/Vue) — race conditions
- **Bundle creep** — нужны Web + Feature + Personalization + ODP для full picture

### 6.3 Common pitfalls (оба tools)

- **Sample size недо-расчёт** — запускают тест с MDE 1%, нужно 200K users/variant, traffic не хватает
- **Peeking** — несмотря на sequential testing, дизайнеры/PM смотрят metrics ежедневно и реагируют преждевременно
- **Multiple comparisons** — запускают 50 metrics одновременно, не корректируя α (false positive likely)
- **SRM ignored** — flag показывает SRM warning, ship anyway → результаты biased
- **Novelty effect** — first 1-2 weeks variants выглядят лучше, потом затухает (run minimum 14 days)

## 7. Travel/housing app applicability

### 7.1 Когда Statsig для booking app

**Брать Statsig когда:**
- Engineering team owns experimentation (PM + design support)
- Want unified platform (flags + experiments + analytics + replay)
- Pre-Series-C startup (free tier хватает, $150-1500/мес comfort zone)
- Need warehouse-native (data residency / compliance)
- Modern stack: React/Next, mobile native iOS/Android
- LLM features в product (chatbot, AI search) — нужен prompt experimentation

### 7.2 Когда Optimizely для booking app

**Брать Optimizely когда:**
- Established enterprise (Marriott, Hilton, Expedia tier)
- Existing Adobe stack (Adobe Analytics + Adobe Experience Cloud)
- Marketing/CRO team owns experimentation, не engineering
- Visual editor critical (CRO team хочет ship A/B без dev)
- Compliance: Optimizely SOC 2 Type II, GDPR, mature legal track record
- Personalization (1-to-1 audience targeting) — Optimizely strong here

### 7.3 Конкретные experiments для travel/housing

#### Search results page experiments

```
Hypothesis: «Showing total price (incl. taxes) inline reduces drop-off»

Statsig setup:
- Flag: search_total_price_inline (50/50)
- Metric: booking_started rate (primary)
- Secondary: filter_applied rate, listing_opened rate, payment_succeeded rate
- Sample size: 50K users/variant for MDE 2%
- Duration: 14 days (cover weekend variance)
- Expected: +3-5% booking_started rate
```

#### Filter UX experiment

```
Hypothesis: «Sticky filter bar (always visible) > collapsible»

Multi-variant:
A: Current (collapsible)
B: Sticky bar (top)
C: Sticky bar (left side)
D: Sticky bar with quick chips

Mutex: any one variant assignment
Metric: filter_applied → booking_started conversion
Holdout: 10% never sees any variant (long-term retention check)
```

#### Mobile date picker experiment

```
Hypothesis: «Native date picker > custom React date picker on mobile»

Server-side flag (because controls SDK behavior):
- mobile_native_date_picker: enabled/disabled, 50/50
- Metric: dates_selected rate, time-to-dates-selected
- SRM check: должен быть 50/50 — если 60/40, что-то с SDK race
- Sequential testing: можно safely peek через CUPED-adjusted metrics
```

#### Pricing transparency multi-step

```
Hypothesis: «Showing fees breakdown reduces payment_failed → payment_succeeded gap»

Test sequence:
Phase 1 (Statsig flag): show fees on listing page
Phase 2 (Statsig flag): show fees on dates picker
Phase 3 (full A/B): inline fees throughout funnel vs current

Metric: payment_succeeded / payment_initiated (target: from 0.62 → 0.75)
```

### 7.4 Anti-patterns специфичные для booking apps

1. **Тестирование в low-season** — июль для ski booking app, нет signal
2. **Long sales cycle** — booking 3-month-out (corporate travel), result через 6 мес
3. **Cross-device users** — mobile search, desktop booking — без stitching SRM looks broken
4. **Loyalty members в test** — сильно искажают (high LTV, всегда конвертят)
5. **Currency switching** — variant видит USD только, control mixed → confound

### 7.5 Sizing для booking app

```
Pre-PMF (0-10K MAU)        → Statsig free
Post-PMF (10K-100K MAU)    → Statsig Pro $150-500/mo
Series A-B (100K-1M MAU)   → Statsig Enterprise или PostHog
Series C+ (1M+ MAU)         → Statsig Enterprise warehouse-native
                              ИЛИ in-house build (Booking.com path)
Listed company / IPO       → Optimizely (если Adobe stack уже)
                              ИЛИ Statsig Enterprise + own analytics
```

## Further reading

- [Statsig pricing page](https://statsig.com/pricing) — public calculator
- [Optimizely Feature Experimentation pricing benchmarks](https://www.g2.com/products/optimizely-feature-experimentation/pricing)
- [Statsig vs Optimizely deep comparison](https://www.statsig.com/comparison/statsig-vs-optimizely-modern-experimentation)
- [Top 4 Optimizely alternatives 2026](https://www.statsig.com/comparison/top-optimizely-alternatives-experimentation)
- [Statsig variance reduction (CUPED) docs](https://docs.statsig.com/stats-engine/variance_reduction)
- [Statsig sample size calculator](https://www.statsig.com/calculator)
- [Optimizely Stats Engine paper (Always Valid Inference)](https://www.optimizely.com/optimization-glossary/statistical-significance/)
- [Vendr Statsig pricing benchmarks](https://www.vendr.com/marketplace/statsig)
- [Vendr Optimizely pricing benchmarks](https://www.vendr.com/marketplace/optimizely)

## Cross-references
- `./ab_testing_methodology_2026.md` — статистика (CUPED, sequential, Bayesian) применяемая обоими tools
- `./analytics_landscape_2026.md` — где Statsig и Optimizely в общей карте 8 tools
- `./contentsquare_experience.md` — Contentsquare integrates с обоими (variant exposure → behavioral analysis)
- `./funnel_design_for_booking_apps.md` — конкретные events для experiments
- `../11_practice_workflow/production_workflow_deep_dive_2026.md` — Linear/Airbnb experimentation culture

## Changelog
- 2026-05-03 — создан
