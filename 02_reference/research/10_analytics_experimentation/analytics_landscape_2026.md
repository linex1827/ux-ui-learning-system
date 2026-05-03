# Analytics + Experimentation Landscape 2026

> Источник: research-агент, 2026-05-03. Snapshot.
> Покрывает: полная карта 8 tools (PostHog/Amplitude/Mixpanel/Hotjar/FullStory/Contentsquare/Statsig/Optimizely) с side-by-side matrix, decision tree «какой выбрать для startup vs scale-up vs enterprise», categories overlap, vendor consolidation trends 2026.

## TL;DR

Landscape расслоился на **3 функциональных слоя** + 3 ценовых tier:

**Слои:**
1. **Product analytics** — events, funnels, retention, cohorts (PostHog, Amplitude, Mixpanel)
2. **Experience analytics** — heatmaps, replay, journey, frustration (Hotjar, FullStory, Contentsquare)
3. **Experimentation** — feature flags + A/B testing (Statsig, Optimizely)

**Тренд 2026:** **converge to all-in-one** — Statsig добавляет analytics + replay, PostHog имел всё уже, Mixpanel добавил replay + experiments, Contentsquare поглотил Heap (analytics) и Hotjar. **5 лет назад нужно было 4 tools — теперь 1-2.**

**Decision rule:**
- **Startup pre-PMF:** PostHog (free) + GA4 + Hotjar Basic
- **Post-PMF (10K-100K MAU):** PostHog OR (Mixpanel/Amplitude + Statsig) + Hotjar
- **Scale-up (100K-1M MAU):** Statsig + Heap (Contentsquare entry) OR Amplitude
- **Enterprise (1M+ MAU):** Contentsquare full + Optimizely (если Adobe stack) OR Statsig Enterprise

---

## 1. Что это

### 1.1 Why landscape matters

Backend-dev переходит в design — first instinct «использую Google Analytics». **Wrong** на 2026:
- GA4 = сделан для marketing attribution, не product behavior
- Не показывает session replay, heatmaps, funnels properly
- Free, но скрытая цена в data limits + signal poor

Modern product/UX teams используют **purpose-built tools** для разных вопросов:
- **«What users do»** → product analytics (events, funnels)
- **«Why they do it»** → experience analytics (replay, heatmaps, surveys)
- **«Which design wins»** → experimentation (A/B, flags)

### 1.2 Vendor consolidation trends 2026

```
2020:  Mixpanel + Hotjar + Optimizely + LaunchDarkly = 4 tools
2023:  PostHog all-in-one launches
2024:  Statsig adds analytics + replay
2025:  Mixpanel adds session replay + experiments
2025:  Contentsquare acquires Hotjar fully (under same parent since 2021)
2025:  Amplitude bundles Experiment + CDP в Enterprise
2026:  Race to all-in-one. Standalone tools sustained only at extremes
       (cheap: Microsoft Clarity / expensive: Adobe stack)
```

### 1.3 Three layers map

```
┌────────────────────────────────────────────────────────────────┐
│ ANALYTICS + EXPERIMENTATION LANDSCAPE 2026                       │
├────────────────────────────────────────────────────────────────┤
│                                                                  │
│ LAYER 1: PRODUCT ANALYTICS (events, funnels, cohorts)            │
│ ├─ PostHog (open-source, all-in-one)                             │
│ ├─ Amplitude (enterprise behavioral)                             │
│ ├─ Mixpanel (mid-market polish)                                  │
│ ├─ Heap (Contentsquare's PA layer)                               │
│ └─ Statsig (analytics included in unified)                       │
│                                                                  │
│ LAYER 2: EXPERIENCE ANALYTICS (heatmaps, replay, journey)        │
│ ├─ Hotjar (SMB, Contentsquare-owned)                             │
│ ├─ FullStory (enterprise replay)                                 │
│ ├─ Contentsquare (enterprise zoning)                             │
│ ├─ Microsoft Clarity (free)                                      │
│ ├─ Mouseflow, Smartlook, LogRocket (mid-market alternatives)     │
│ └─ PostHog (replay included)                                     │
│                                                                  │
│ LAYER 3: EXPERIMENTATION (flags + A/B)                           │
│ ├─ Statsig (modern unified)                                      │
│ ├─ Optimizely Web Exp + Feature Exp (enterprise legacy)          │
│ ├─ LaunchDarkly (flags pure-play)                                │
│ ├─ VWO (mid-market visual)                                       │
│ ├─ AB Tasty, Convert.com (CRO-focused)                           │
│ ├─ GrowthBook (open-source)                                      │
│ └─ Eppo (warehouse-native experiments)                           │
└────────────────────────────────────────────────────────────────┘
```

## 2. 8 tools comparison matrix

### 2.1 Product analytics + experience + experiments combined

Полная сравнительная таблица для всех 8 (sorted by typical price):

| Tool | Category | Free tier | Entry paid | Enterprise | Self-host | Replay | A/B | Flags | Heatmaps |
|------|----------|-----------|-----------:|-----------:|:---------:|:------:|:---:|:-----:|:--------:|
| **PostHog** | All-in-one | Yes (1M ev) | Pay-as-go | Custom | ✓ | ✓ | ✓ | ✓ | ✓ |
| **Hotjar** | Experience | Yes (35/day) | $39/mo | Custom | — | ✓ | — | — | ✓ |
| **Mixpanel** | Product analytics | Yes (1M ev) | $0.28/1K ev | $25K/yr | — | ✓ (20K/mo) | ✓ | ✓ | ✓ |
| **Statsig** | Experiments + analytics | Yes (1M MTU) | $150/mo | Custom | — | ✓ (50K) | ✓ | ✓ | — |
| **Amplitude** | Product analytics | Yes (1K MTU) | $49/mo | $25K/yr | — | — | ✓ Add-on | ✓ Add-on | — |
| **Contentsquare** | Experience analytics | — | $30K/yr | $200K-500K | — | ✓ | — | — | ✓ Zoning |
| **FullStory** | Experience analytics | — | Custom | $80K-200K | — | ✓ Best | — | — | ✓ |
| **Optimizely** | Experimentation | — | $36K/yr | $200K-500K+ | — | — | ✓ | ✓ | — |

### 2.2 Detailed feature comparison

| Feature | PostHog | Amplitude | Mixpanel | Hotjar | FullStory | Contentsquare | Statsig | Optimizely |
|---------|---------|-----------|----------|--------|-----------|---------------|---------|------------|
| **Events tracking** | ✓ Auto + manual | ✓ Manual | ✓ Manual | — | ✓ Auto | ✓ (Heap) | ✓ Auto + manual | ~ Web only |
| **Funnels** | ✓ | ✓ | ✓ | ~ Scale tier | ✓ | ✓ | ✓ | — |
| **Retention** | ✓ | ✓ | ✓ | — | ~ | ✓ | ✓ | — |
| **Cohorts** | ✓ | ✓ Best | ✓ | — | ~ | ✓ | ✓ | ~ |
| **Session replay** | ✓ | — | ✓ | ✓ | ✓ Best | ✓ | ✓ | — |
| **Click heatmaps** | ✓ | — | ✓ | ✓ | ✓ | ✓ Zoning | — | — |
| **Scroll heatmaps** | ✓ | — | ✓ | ✓ | ✓ | ✓ | — | — |
| **Mobile native heatmaps** | ✓ | — | — | ~ | ✓ | ✓ | — | — |
| **Frustration detection** | ✓ | — | — | — | ✓ | ✓ | ✓ | — |
| **Surveys** | ✓ | — | — | ✓ Ask | ✓ | ✓ VoC | — | — |
| **Feature flags** | ✓ | — Add-on | ✓ | — | — | — | ✓ Unlimited | ✓ |
| **A/B testing** | ✓ | ~ Add-on | ✓ | — | — | — | ✓ Best | ✓ Best |
| **Multivariate** | ✓ | ~ | ✓ | — | — | — | ✓ | ✓ |
| **Sequential testing** | — | — | — | — | — | — | ✓ | ✓ Always Valid |
| **CUPED variance reduction** | ~ | — | — | — | — | — | ✓ Auto | ~ Manual |
| **Bayesian stats** | ✓ | ✓ | ✓ | — | — | — | ✓ | — |
| **SRM detection** | — | — | — | — | — | — | ✓ Auto | ✓ |
| **Warehouse-native** | ~ | ✓ Snowflake | ✓ Mirror | — | ~ | — | ✓ Best | — |
| **AI insights** | ✓ Max AI | ✓ Ask Amplitude | ✓ Spark | ~ | ✓ FullStory AI | ✓ Sense | ✓ Statsig AI | ✓ Opal |
| **LLM experiments** | — | — | — | — | — | — | ✓ | — |

### 2.3 Pricing detailed

| Tool | Free tier limits | Entry paid (mo) | Mid-market (yr) | Enterprise (yr) |
|------|------------------|----------------:|----------------:|----------------:|
| PostHog | 1M analytics events, 5K replays, 1M flag checks | $0 (pay-as-go after free) | $200-2000 | Custom $20K+ |
| Hotjar | 35 sessions/day, 3 heatmaps | $39 (Plus) | $99-213 | Custom |
| Mixpanel | 1M events, core analytics | $49 | $25K-50K | $50K+ |
| Statsig | 1M MTU, 2M events, 50K replays | $150 (Pro) | $5K-30K | $30K-150K |
| Amplitude | 1K MTU (Starter) | $49 (Plus, 300K MTU) | $25K-50K Growth | $50K-250K Enterprise |
| Contentsquare | — | — | $50K-150K | $200K-500K+ |
| FullStory | — | — | $30K-80K | $80K-200K |
| Optimizely | — | — | $40K-150K | $150K-500K+ |

### 2.4 Best for X (one-line summary)

| Tool | Best for |
|------|----------|
| **PostHog** | Engineering-led startups wanting all-in-one with self-host option |
| **Hotjar** | SMB websites needing quick heatmaps + surveys |
| **Mixpanel** | Mid-market product teams needing polished analytics + experiments |
| **Statsig** | Modern teams wanting unified experiments + analytics, transparent pricing |
| **Amplitude** | Enterprise behavioral analytics, deep cohort/path analysis |
| **Contentsquare** | Enterprise CX teams needing zoning + journey + AI insights |
| **FullStory** | Enterprise needing best-in-class session replay + retroactive search |
| **Optimizely** | Enterprise marketing teams + Adobe stack + visual editor |

## 3. Decision tree

### 3.1 By company stage

```
START HERE: What stage is your product?

[Pre-PMF — 0 to 10K users]
  → PostHog Free  (all-in-one, no friction)
  + Microsoft Clarity (free heatmaps backup)
  + Hotjar Basic (free, surveys)
  Skip experimentation entirely — too few users for stat sig

[Post-PMF — 10K-100K MAU]
  Engineering team owns analytics?
    YES → PostHog Pay-as-go (~$200-1K/mo)
    NO  → Mixpanel Growth ($49+) или Amplitude Plus ($49)
  Need experiments?
    YES → Statsig Pro ($150/mo)
  Need session replay deep?
    YES → Hotjar Business ($99) или add to PostHog/Mixpanel

[Scale-up — 100K-1M MAU]
  Engineering-led culture?
    YES → PostHog Cloud Enterprise ($20K-50K/yr) all-in-one
       OR Statsig Enterprise + own warehouse
    NO  → Amplitude Growth (~$25K-50K/yr) + Statsig
       OR Mixpanel Growth + Statsig
  Deep CX investment?
    YES → Heap (Contentsquare entry, $30K-80K/yr) для product analytics
       PLUS Hotjar Business для heatmaps
       PLUS Statsig для experiments

[Enterprise — 1M+ MAU]
  Adobe stack уже?
    YES → Optimizely Web + Feature Exp ($150K-500K)
       PLUS FullStory или Contentsquare для replay/journey
       PLUS Adobe Analytics для core attribution
    NO  → Contentsquare full stack ($200K-500K)
       PLUS Statsig Enterprise warehouse-native
       OR build internally (Booking.com / Airbnb path)
```

### 3.2 By primary use case

```
"I want to know what users DO in my product"
  → Product analytics: PostHog / Amplitude / Mixpanel
  → Free start: PostHog or Mixpanel free tier

"I want to know WHY users do/don't do something"
  → Experience analytics: Hotjar / FullStory / Contentsquare
  → Free start: Microsoft Clarity or Hotjar Basic

"I want to know WHICH design wins"
  → Experimentation: Statsig / Optimizely / GrowthBook
  → Free start: Statsig free tier

"I need ALL of the above"
  → All-in-one: PostHog (open-source) или Statsig (commercial)
  → Mid-market alternative: Mixpanel (added replay + experiments 2024-25)

"I need to ship features safely"
  → Feature flags: Statsig (free unlimited), LaunchDarkly (pure-play)
  → Bonus: A/B test the rollout
```

### 3.3 By team composition

```
ENGINEERING-LED (CTO drives tooling)
  → PostHog (self-host option, dev-first UX)
  → Statsig (modern, transparent pricing)
  → Avoid Optimizely (too marketer-friendly, dev-hostile)

PRODUCT-LED (PM drives)
  → Mixpanel (polished UX for PMs)
  → Amplitude (deep behavioral)
  → Statsig для experiments

DESIGN/CRO-LED (Marketing/CRO drives)
  → Hotjar (quick heatmaps + surveys)
  → Optimizely (visual editor для no-code A/B)
  → VWO (CRO-friendly UX)
  → FullStory или Contentsquare (qualitative deep-dive)

DATA-LED (Data team owns)
  → Eppo (warehouse-native experiments)
  → Statsig Enterprise warehouse-native
  → Custom build poверх Snowflake/BQ
```

### 3.4 By industry

```
E-COMMERCE / MARKETPLACE
  → Contentsquare (Heap inside, zoning for product pages)
  → Optimizely (Adobe stack common in retail)
  → FullStory (debug checkout issues fast)

TRAVEL / BOOKING
  → Mixpanel или Amplitude (booking funnels)
  → Statsig (rapid experiments на pricing/filters)
  → Hotjar Business (qualitative для new flow ideas)
  → For 1M+ MAU: Contentsquare + in-house experimentation

SAAS / B2B
  → PostHog (engineering team comfortable)
  → Mixpanel (product team comfortable)
  → Statsig для experiments
  → FullStory для customer success workflows

FINTECH / REGULATED
  → Self-host: PostHog
  → Warehouse-native: Statsig Enterprise
  → Compliance: SOC2 Type II + HIPAA-eligible all majors

CONSUMER MOBILE APP
  → Mixpanel (mobile-first heritage)
  → Amplitude
  → For replay: Contentsquare (mobile native strong) или FullStory
  → For experiments: Statsig (mobile SDKs solid)

MEDIA / CONTENT
  → Amplitude (content engagement metrics)
  → Mixpanel
  → Heatmaps: Hotjar или Contentsquare
```

## 4. Сравнение с альтернативами (legacy / generic)

### 4.1 vs Google Analytics 4

GA4 = **marketing attribution + traffic source** tool. **Not product analytics.**

| Аспект | GA4 | Modern PA tool |
|--------|-----|----------------|
| Strengths | Free, attribution, ads integration, SEO | Behavioral funnels, retention, cohorts |
| Weaknesses | Sampling at scale, slow query, no replay, no experiments | Cost, requires instrumentation discipline |
| Use together? | ✓ — GA4 для marketing attribution, PostHog/Mixpanel для product |

**Verdict:** keep GA4 for marketing team, get **product-purposed tool** for design/PM.

### 4.2 vs Adobe Analytics

Enterprise legacy. Powerful + expensive ($150K-500K+/yr typical). Adobe customers stuck because:
- Deep integration с Adobe Experience Cloud
- 10+ years implementation invested
- Marketing team comfortable

**For new builds:** rarely starts here. Modern teams pick PostHog/Amplitude/Mixpanel + Optimizely/Statsig.

### 4.3 vs Internal/custom analytics

**When build vs buy:**
- **Buy** if <50 engineers total: 3-engineer team building/maintaining analytics platform = $1.5M/yr cost. Vendor at $50K-150K/yr = clear win.
- **Build** if scale ≥ Booking.com / Airbnb / Netflix:
  - Scale where 1% optimization = $millions
  - Need novel methodology (CUPED, interleaving) early
  - Compliance forcing self-host
  - Engineering culture as competitive moat

**Hybrid:** vendor for events/replay, custom for proprietary metrics on top of warehouse.

## 5. Setup / workflow

### 5.1 Implementation effort by tool

| Tool | Time to first signal | Effort level | Team needed |
|------|---------------------|--------------|-------------|
| Microsoft Clarity | 5 min | Trivial | 1 dev |
| Hotjar Basic | 15 min | Trivial | 1 dev |
| PostHog (cloud) | 1 hour | Low | 1 dev |
| Mixpanel | 2-4 hours | Low | 1 dev + light PM |
| Statsig | 2-4 hours | Low | 1 dev |
| Amplitude | 1-2 days | Medium | 1 dev + analytics planning |
| FullStory | 2-4 days | Medium | 1 dev + privacy review |
| Optimizely | 4-8 weeks | High | Dev + marketer + CSM |
| Contentsquare | 4-8 weeks | High | Dev + analyst + CSM |

### 5.2 Standard product analytics setup workflow

```
WEEK 1: Tag manager / SDK install
WEEK 1-2: Event taxonomy design — what events to track
          - Naming convention: noun_verb (e.g., "booking_started")
          - Properties: required (user_id, timestamp), optional (city, dates)
WEEK 2-3: Implementation in code
WEEK 3-4: QA — verify events fire correctly, properties populated
WEEK 4: Dashboards setup для core metrics
WEEK 4+: Analysis workflows established
```

### 5.3 Privacy/compliance considerations

| Tool | GDPR-ready | CCPA | HIPAA | Self-host | Data residency |
|------|:----------:|:----:|:-----:|:---------:|:--------------:|
| PostHog | ✓ | ✓ | ✓ (BAA available) | ✓ | EU + US |
| Mixpanel | ✓ | ✓ | ~ Add-on | — | EU + US |
| Amplitude | ✓ | ✓ | ✓ Enterprise | — | US + EU |
| Statsig | ✓ | ✓ | ✓ Enterprise | — | US + EU + warehouse-native |
| Hotjar | ✓ | ✓ | — | — | EU + US |
| FullStory | ✓ | ✓ | ✓ | — | US + EU |
| Contentsquare | ✓ | ✓ | ✓ Enterprise | — | EU + US + APAC |
| Optimizely | ✓ | ✓ | ~ | — | US + EU |

## 6. Limitations

### 6.1 Common limitations all tools

- **Garbage in, garbage out** — bad event taxonomy = useless data
- **PII risk** — replay tools capture forms unless explicitly masked
- **Cookie consent regimes** EU/CA — partial data when users decline
- **Bot traffic** inflates events/sessions, distorts funnels
- **Cross-device** — same user different devices = separate users без stitching

### 6.2 Vendor-specific limitations

| Tool | Notable limitation |
|------|-------------------|
| PostHog | UI complex (it's all-in-one), learning curve |
| Hotjar | Surveys + heatmaps but weak on funnels |
| Mixpanel | Per-event pricing punishes high-volume |
| Statsig | No visual A/B editor (server-side focused) |
| Amplitude | MTU-based pricing punishes free users |
| Contentsquare | Migration chaos 2026 (Heap + Hotjar consolidation) |
| FullStory | No experimentation features |
| Optimizely | Slow innovation, expensive, opaque pricing |

### 6.3 Anti-patterns choosing tools

1. **«Just buy enterprise»** — overkill, slow ROI, vendor lock-in
2. **«We'll consolidate later»** — fragmented stack accumulates, migration painful
3. **«Free tier covers us»** — hidden costs (eng time, missed insights, no support)
4. **«Marketers and devs both can use»** — usually one wins, other complains
5. **«We need it ALL»** — start with 1-2 tools, add as proven need

## 7. Travel/housing app applicability

### 7.1 Recommended stacks для booking app

#### Stack A: Lean startup (0-50K MAU)

```
Free:
- PostHog Cloud (free tier)
  → Events, funnels, replay, flags, A/B all in one

Cost: $0/mo
Coverage: 80% of product analytics needs
Limit: hit 1M events/mo around 30-50K MAU
```

#### Stack B: Post-PMF (50K-200K MAU)

```
Paid:
- Mixpanel Growth (~$200-500/mo) — events + funnels + experiments
- Hotjar Business ($99/mo) — heatmaps + replay для ideation
- Statsig Pro ($150/mo) — feature flags + serious A/B testing

Cost: ~$500-800/mo
Coverage: full product analytics + qualitative + experimentation
```

#### Stack C: Scale-up (200K-1M MAU)

```
Paid:
- Amplitude Growth ($25K-50K/yr) — deep behavioral
- Statsig Enterprise ($30K-100K/yr) — experiments на real scale
- Contentsquare Heap entry ($30K-80K/yr) — product analytics layer
- Hotjar Business — for design ideation

Cost: ~$100K-200K/yr
Coverage: enterprise-level experimentation rigor
```

#### Stack D: Enterprise (1M+ MAU, multi-region, compliance)

```
Paid:
- Contentsquare full ($200K-500K/yr) — CX + journey + replay + AI
- Statsig Enterprise warehouse-native (~$100K-200K/yr)
   OR Optimizely Web + Feature Exp ($200K-500K/yr) если Adobe stack
- Adobe Analytics or GA4 360 для marketing attribution
- Survey tool (Qualtrics, in-house)

Cost: $500K-1M+/yr
Coverage: world-class
```

### 7.2 Specific tools для booking app pain points

| Pain point | Best tool |
|-----------|-----------|
| «Where do users drop off in booking funnel?» | Mixpanel/Amplitude funnels |
| «Why do they drop off?» | Hotjar replay + Contentsquare zoning |
| «Which CTA copy converts better?» | Statsig A/B test |
| «Mobile users can't pick dates» | FullStory replay search by error |
| «Filters not used enough» | PostHog cohort + heatmaps |
| «Pricing transparency feedback» | Hotjar Ask survey |
| «Long-term loyalty member retention» | Amplitude cohort analysis |
| «Search ranking algorithm» | In-house с interleaving (Airbnb pattern) |
| «Personalize to repeat users» | Optimizely Personalization |

### 7.3 What Booking.com / Airbnb actually use

**Booking.com (publicly known):**
- In-house experimentation platform (proprietary)
- Adobe Analytics historical
- Custom event tracking + warehouse on AWS
- 1000+ concurrent experiments

**Airbnb:**
- In-house experiment platform (Skynet, ERF — Experimentation Reporting Framework)
- Interleaving for ranking
- Custom mobile + web tracking
- Open-sourced some tools (Knowledge Repo)

**Expedia:**
- Adobe Analytics + Adobe Target
- Custom experimentation для search ranking
- Some Hotjar для qualitative

**Lesson:** at $1B+ scale, **build wins.** At <$100M scale, **buy wins.**

### 7.4 Migration path for booking app

```
Year 1 (0-50K MAU):    PostHog Free + Hotjar Basic
Year 1.5 (50-100K):    Add Statsig Pro для first experiments
Year 2 (100-300K):     Migrate to Mixpanel + Statsig + Hotjar Business
Year 3 (300K-1M):      Add Amplitude OR upgrade to Contentsquare
Year 4 (1M+):          Consider in-house experiment platform if 100+ tests/mo
```

**Avoid:** jumping to Optimizely/Contentsquare at <100K MAU. Premature optimization.

## Further reading

- [Best product analytics tools 2026 (PostHog comparison)](https://posthog.com/blog/best-amplitude-alternatives)
- [Mixpanel vs Amplitude vs PostHog detailed (productgrowth.in)](https://productgrowth.in/insights/ai-ml/mixpanel-vs-amplitude-vs-posthog/)
- [Best session recording tools 2026 (Inspectlet)](https://www.inspectlet.com/guides/best-session-recording-tools)
- [Contentsquare 2026 release notes](https://support.contentsquare.com/hc/en-us/articles/42751336307217-Releases-and-Updates-for-2026)
- [G2 product analytics category leaders 2026](https://www.g2.com/categories/product-analytics)
- [Trustworthy Online Controlled Experiments (Kohavi book)](https://experimentguide.com/) — bible
- [Vendr SaaS pricing benchmarks (analytics category)](https://www.vendr.com/marketplace/category/analytics)
- [PostHog usage-based pricing](https://posthog.com/pricing)
- [Statsig pricing calculator](https://statsig.com/pricing)
- [Amplitude pricing](https://amplitude.com/pricing)
- [Mixpanel pricing](https://mixpanel.com/pricing/)

## Cross-references
- `./contentsquare_experience.md` — deep-dive Contentsquare (Layer 2 leader)
- `./statsig_optimizely_experiments.md` — deep-dive experimentation platforms (Layer 3)
- `./ab_testing_methodology_2026.md` — методология которая применяется любой experimentation tool
- `./funnel_design_for_booking_apps.md` — practical events for any analytics tool
- `../11_practice_workflow/production_workflow_deep_dive_2026.md` — Linear/Airbnb/Stripe/Notion workflows используют эти tools
- `../02_ux_research/baymard_institute_2026.md` — qualitative research complement

## Changelog
- 2026-05-03 — создан
