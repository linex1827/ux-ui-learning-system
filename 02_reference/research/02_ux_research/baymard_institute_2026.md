# Baymard Institute — глубокое исследование (май 2026)

> Источник: research-агент, 2026-05-03. Snapshot на момент создания.
> Покрывает: методология, scope, ключевые findings 2025-2026, продукты (UX-Query / UX-Ray 2.0 / Shopify App / Figma Plugin), цена, применение для travel/housing app проекта.

## TL;DR

**Baymard Institute** (founded 2009, Copenhagen) — независимый исследовательский центр e-commerce UX. **200,000+ часов** реального тестирования, **788 guidelines** (на май 2026, было 650+ в начале года), **18,000+ users**, **4,400+ moderated Think-Aloud сессий**, **275,000+ UX performance scores** на 327 ведущих сайтах. Используется **71% Fortune 500 e-commerce** и **29,000+ UX professionals**. Отличие от NN/g и Smashing: NN/g — generalist heuristics, Baymard — narrow vertical (только e-commerce + travel + telco) с экстремальной глубиной. Travel Accommodations benchmark включает Booking.com, Hilton, Airbnb, Expedia. Цена: free blog + Premium $129/мес (single seat). Для backend-dev переход в design — **обязательный reference** при работе с любыми transactional flows (checkout, signup, search, filter, sort, forms).

---

## 1. История и миссия

**Year founded:** 2009, Copenhagen, Denmark
**Founder:** Christian Holst & Jamie Holst
**Team 2026:** ~30 человек (researchers, analysts, engineers)
**Mission:** «Reduce the gap between best practices and actual implementation in e-commerce UX через измеримое research-backed evidence».

**Эволюция:**
- **2009-2014** — Cart Abandonment Research → построил репутацию числом «70% cart abandonment».
- **2015-2019** — расширение на checkout, product list, search, mobile.
- **2020-2023** — добавил eye-tracking lab (Tobii) + quantitative surveys (1000+ users).
- **2024** — Travel Accommodations benchmark (Booking, Airbnb, Hilton, Expedia + 11 sites).
- **2025** — Telco UX (T-Mobile, Verizon, AT&T, Vodafone), Loyalty & Rewards (Sephora, Adidas, Starbucks), запуск **UX-Query** (AI search) и **UX-Ray 2.0** (95% accuracy на 154 guidelines).
- **2026** — Quantitative Insights monthly releases, Shopify Native App, Figma Plugin (scan against guidelines), 10 новых qualitative studies.

---

## 2. Методология (что отличает от блогов и threads)

Baymard — единственный e-commerce UX-центр со **statistically defensible methodology** в индустрии. Четыре столпа:

### 2.1 Qualitative Usability Testing (Think-Aloud Protocol)

- **25 rounds, 4,400+ test participant/site sessions**
- **Sessions:** ~1 hour, 2-4 tasks per participant
- **География:** US, UK, Germany, Ireland, Nordic countries
- **Tasks:** реалистичные сценарии («find a case for your current camera», «book accommodation for a long weekend»)
- **Output:** 34,000+ documented usability issues → distilled в 788 guidelines

**Что критично:** не «9 designers click around», а moderated 1:1 lab sessions с recorded screen + audio + facial expressions. **In-person** в lab (не remote Zoom). Это разница between research и opinion.

### 2.2 Manual Benchmarking (UX Performance Scoring)

- **54 rounds** of benchmarking
- **327 top-grossing e-commerce sites** evaluated
- **275,000+ manually assigned UX performance scores** (weighted)
- **175,000+ implementation examples** (best + worst)
- **18 industries:** travel accommodations, food/grocery, apparel, electronics, furniture, B2B components, automotive parts, vitamins, eyewear, jewelry, video games, pet food/care, telco, loyalty, и т.д.

Каждая из 788 guidelines имеет **dual rating**:
- **Severity** — Interruption / Disruptive / Harmful
- **Frequency** — A Few / Some / Many / All
- Combined → **Importance:** Detail / Impactful / **Essential**
- Tags: «Missed Opportunity», «Web Convention», «Low Cost»

### 2.3 Eye-tracking Lab Studies

- **Tobii eye-trackers** в moderated lab
- **32 participants** per round
- Используется для **gaze patterns** на product page (где смотрят на images vs price vs CTA), **scan path** на category page (как сканируют filters), **attention heatmaps** на checkout fields.

### 2.4 Quantitative Surveys

- **1,000+ adult participants** per study
- Cross-geography: US + EU
- Используется для **«Why» questions** на agg level (почему abandon cart, что пугает в форме).
- 2025: 18 «Quantitative Insights» (free tier), 18 monthly releases planned for 2026.

---

## 3. Scope: что покрывают (на май 2026)

```
┌─────────────────────────────────────────────────────────────┐
│ BAYMARD COVERAGE 2026                                         │
│                                                                │
│  CORE TOPICS (qual + benchmark + quant)                       │
│  ├─ Homepage & Category Navigation                            │
│  ├─ Search (autosuggest, results, zero-results)               │
│  ├─ Product Listing & Filtering & Sorting                     │
│  ├─ Product Details Page (PDP)                                │
│  ├─ Cart                                                      │
│  ├─ Checkout (форма, address, payment, account creation)     │
│  ├─ Accounts & Self-Service                                   │
│  └─ Mobile E-commerce (m-commerce + apps)                     │
│                                                                │
│  VERTICAL DEEP-DIVES (industry benchmarks)                    │
│  ├─ Travel Accommodations (11 sites + 8 apps, 290+ guidelines)│
│  ├─ Telco (16 carriers US/UK)                                │
│  ├─ Loyalty & Rewards (17 sites)                             │
│  ├─ Automotive Parts                                          │
│  ├─ Vitamins & Supplements                                    │
│  ├─ Eyewear, Jewelry, Video Games, Pet Food                   │
│  ├─ Online Grocery                                            │
│  └─ B2B Components                                           │
│                                                                │
│  TOOLS / PRODUCTS                                             │
│  ├─ UX-Query (AI research assistant)                          │
│  ├─ UX-Ray 2.0 (heuristic eval, 95% accuracy)                │
│  ├─ Shopify Native App (2026 launch)                          │
│  └─ Figma Plugin (scan design against guidelines)             │
└─────────────────────────────────────────────────────────────┘
```

---

## 4. Top findings 2025-2026 (числа для аргументации)

### 4.1 Cart Abandonment

| Metric | Value | Source |
|--------|-------|--------|
| Avg cart abandonment | **70.22%** | 50 studies aggregated |
| Mobile cart abandonment | **80.02%** | Baymard |
| Desktop cart abandonment | **66.41%** | Baymard |
| #1 reason: extra costs (shipping/tax) at checkout | **48% of abandoners** | 6 лет подряд #1 |
| #2 reason: «just browsing / not ready» | **43%** | базовый shopper behavior |
| Forced account creation as reason | **19%** | preventable |
| Long/complicated checkout | **18%** | preventable |
| Conversion lift potential через checkout redesign | **35.26%** | Baymard 10-year aggregate |
| Recoverable revenue US+EU | **$260 billion/год** | если устранить checkout friction |

### 4.2 Checkout UX Performance (2025 benchmark)

- **64% desktop sites** — mediocre or worse checkout UX
- **63% mobile sites** — mediocre or worse
- **46% apps** — mediocre or worse (apps лучше web!)
- **0% sites/apps** — «perfect» (no one reaches benchmark ceiling)

**Specific antipatterns + non-compliance rates:**

| Antipattern | % сайтов с проблемой |
|---|---|
| Guest checkout not prominent | 62% |
| Complex password requirements (forced complexity) | 65% |
| Delivery speed vs date confusion | 48% |
| Missing cutoff time countdowns («order in 2h to ship today») | 83% |
| Poor quantity selector design | **97%** |
| Limited fulfillment options shown | 52% |
| Unmarked required/optional fields | 61% |
| Wrong interface types for optional inputs | 32% |
| Generic validation error messages | **94%** |
| No explanation для phone number requirement | 49% |

**Crucial insight:** 70% of users **reluctant to provide phone numbers**. 32% fail to complete required fields if only optional ones marked. Users with phone explanation → privacy concerns «vast majority alleviated».

### 4.3 Product Lists & Filtering & Sorting

- **58% desktop sites** — «poor» to «mediocre» Product List UX
- **78% mobile sites** — «poor» to «mediocre»
- **64% sites fail to provide all 4 essential sort types** (Featured, Price, Newest, Rating/Reviews)
- **51% lack 5 essential filter types**
- **20% don't display applied filters in overview**
- **14% don't allow combining multiple values of same filter type** (e.g., «red OR blue» в color filter)

**4 essential sort types:**
1. **Featured / Relevance** (default)
2. **Price** (always bidirectional — низкая→высокая И обратно)
3. **Newest** (recently added)
4. **Rating / Reviews** (most popular)

Price — only sort type который **always** должен быть bidirectional. Users sort high→low либо для budget headroom, либо as **proxy for quality**.

### 4.4 Product Page (PDP)

- **52% desktop sites** — mediocre or worse PDP UX
- **62% mobile sites** — mediocre or worse
- **64% apps** — mediocre or worse (apps хуже web для PDP!)
- **18,000+ PDP elements** в benchmark database
- **30,000+ usability scores** на 12 PDP topics

**4 PDP layouts:**
1. **Horizontal Tabs** (Description / Specs / Reviews tabs)
2. **Sticky TOCs** (table of contents справа, scrollspy)
3. **Collapsed Sections** (accordion-style)
4. **One Long Page** (всё inline)

Каждый имеет свой fit. **Sticky TOC** — best для complex products (electronics, cars, B2B). **One Long Page** — лучше для simple products (apparel, books).

**7 essential image types для product page:**
1. Hero (default front view)
2. Multiple angles (3+)
3. Scale reference (рядом с человеком / объектом)
4. Detail / texture closeup
5. In-context (in use)
6. Color/variant variation
7. Size chart / spec image

**Critical price/cost finding:** **64% of users** look for shipping costs **on product page** when deciding to buy. **24% abandoned orders** because «weren't able to see total order cost upfront before initiating checkout». → не прятать shipping behind «checkout».

### 4.5 Mobile E-commerce

- **150+ leading sites** в Mobile UX benchmark
- **52,000+ usability scores** mobile-specific
- **40,000+ implementation examples**
- **484 mobile «Search Results» examples** в database
- **551 mobile «Product Pages» examples**
- **Mobile sites:** только **38% «decent» or better** (62% mediocre+)
- **Mobile apps:** только **36% «decent» or better** (64% mediocre+)
- **Apps хуже sites** для product page; но apps лучше для checkout (см. §4.2).

### 4.6 Travel Accommodations (2024-2026 benchmark)

- **11 sites** + **8 apps** evaluated
- **290+ travel-specific UX guidelines**
- **1,900+ performance scores** + **1,500+ best practice examples**
- **992 hours** of moderated testing на 15 travel sites (Booking.com, Hilton, Sohotel, Airbnb, etc.)
- **1 «decent»** performing site, **0 «good»** — индустрия в целом плохая

**Key travel findings:**

1. **Booking search placement** — 25% of OTA / hotel / vacation rental sites НЕ делают booking search «primary content на homepage». При prominence — efficient start of accommodation search.
2. **Pricing transparency** — sites surface **nightly rate** early, но fail to communicate **total stay cost**, fees breakdown, per-night calculation. Top reason для abandonment.
3. **Image quality** — like Amazon, если нет high-quality property images, users reluctant to book. Airbnb wins на этом, hotel chains often lose.
4. **Map vs List default** — Booking.com research: 60%+ mobile users prefer map. Baymard: **split view optimal на desktop**, mobile — **toggle с smart default** (не default к одному viewу).

**Sites tested:** Booking.com, Expedia, Hotels.com, Airbnb, VRBO, Hilton, Marriott, Hyatt, IHG, Wyndham, The Sohotel.

---

## 5. Premium product: что внутри ($129/мес single seat)

### 5.1 Core access
- **788 UX guidelines** (full text + examples + severity rating)
- **275,000+ benchmark scores** на 327 sites
- **175,000+ best/worst practice screenshots** (annotated)
- **Search across guidelines** (full-text)
- **Quarterly updates** (new guidelines + retesting)

### 5.2 New products 2025-2026

**UX-Query (Spring 2025):**
- AI-powered search assistant (built on Anthropic Claude согласно technical talks)
- Natural language: «What's the best practice для guest checkout на mobile?»
- Returns: relevant guidelines + examples + research evidence
- 2026: расширен до Quantitative Insights + worst practice examples

**UX-Ray 2.0 (2025):**
- Heuristic evaluation tool — scan любой URL → audit на 154 guidelines
- **95% accuracy** vs human expert (verified on 100 paired evals)
- Filter by UI component / page type / business objective (planned 2026)
- Use case: rapid pre-launch audit, competitor analysis

**Shopify Native App (2026 launch):**
- Personalized UX insights для Shopify stores
- Prioritized by **conversion impact**
- Integrates with Shopify analytics

**Figma Plugin (2026 update):**
- Scan **design files** against guidelines
- Flag violations в layer panel
- Best practice suggestions inline

### 5.3 Pricing tiers (на май 2026)

| Tier | Price | Что входит |
|------|-------|------------|
| **Free Blog + Quant Insights (free tier)** | $0 | 18 quantitative insights, blog articles, 50 cart abandonment stats |
| **UX Premium Single** | $129/mo | 788 guidelines, benchmark database, UX-Ray 2.0 |
| **UX Premium Team** | Custom | Multi-seat, single-sign-on |
| **Audit Service** | $5k-50k+ | Manual audit by Baymard team на specific site |
| **Industry Benchmark Reports** | $1k-5k/report | Standalone vertical reports (travel, telco) |

---

## 6. Применение для travel/housing app проекта

### 6.1 Когда какой Baymard ресурс

```
PHASE         BAYMARD RESOURCE                  COST       PURPOSE
───────────────────────────────────────────────────────────────────
Discovery     Free blog + Quant Insights        $0         Aggregate data, common issues
              50 cart abandonment stats         $0         Baseline expectations

Define        Travel Accommodations benchmark   $5k        290+ travel-specific guidelines
              Premium ($129/мес × 2 mo)         $258       Если нет $5k для report

Design        Premium guidelines (search/filter)$129/mo    Product list patterns
              UX-Ray 2.0 на competitor sites    incl       Audit Booking/Airbnb/VRBO
              Figma Plugin (2026)               incl       Scan своих designs

Validate      Premium benchmark scores          incl       Compare против industry
              + Maze unmoderated test           $99/mo     Real users on prototype

Launch        UX-Ray на production              incl       Pre-launch audit
              Shopify App (если Shopify)        incl       Continuous monitoring

Optimize      Quantitative Insights monthly     $0         New data each month
              Annual benchmark refresh          incl       Compare YoY
```

### 6.2 Travel-specific guidelines чек-лист (must-comply)

Из 290+ Baymard guidelines, **топ-15 для travel/housing MVP**:

1. **Booking search prominent на homepage** (25% сайтов fail)
2. **Total stay cost upfront** — не только nightly rate
3. **Fee breakdown** — clean, separate (cleaning fee, service fee, taxes)
4. **High-quality images** (5+ angles, scale reference, in-context)
5. **Map + list toggle с smart default** (mobile = list default, desktop = split)
6. **Date picker** — supports range, disabled past dates, currency-aware
7. **Filter combinatorics** — «WiFi AND Pool AND <$200» работает (51% сайтов fail)
8. **Sort by 4 essential types** + bidirectional price (64% fail)
9. **Applied filters overview** (chips сверху results)
10. **Guest count picker** — adults / children / infants separately (Booking.com style)
11. **Cancellation policy upfront** на product list, не только на PDP
12. **Reviews summary** на result card (rating + count)
13. **Property amenities icons** — visual scan, не текст
14. **Save / favorite** persistent across sessions (даже без аккаунта — local storage)
15. **Accessibility:** WCAG 2.1 AA + EAA compliance (June 2025 deadline для EU)

### 6.3 Не для каждой задачи

Baymard **не покрывает**:
- B2B SaaS dashboards (есть NN/g + Pencil & Paper)
- Mobile-only games (HIG / Material специфика)
- Internal tools (custom UX, нет industry benchmarks)
- Brand / marketing sites (Awwwards / Land-book)
- Editorial / news (NN/g content articles)
- AI-conversational interfaces (research preview, недостаточно maturity)

Для travel/housing app: **80% Baymard, 15% NN/g, 5% other**.

---

## 7. Baymard vs NN/g vs Smashing vs Mobbin

| Resource | Тип | Глубина | Цена | Лучше для |
|----------|-----|---------|------|-----------|
| **Baymard** | Research-driven, narrow vertical | Maximal (788 guidelines, 200K hours) | $129/mo | E-commerce, travel, transactional flows |
| **NN/g** | Heuristics + articles + reports | Wide (general UX) | Free articles + $200-1000/report | Generalist UX, heuristics, training |
| **Smashing** | Practitioner articles, books | Moderate (curated quality) | Free + $$ books | Implementation patterns, frontend |
| **Mobbin** | Pattern library (screenshots) | Visual breadth | $10-14/mo | What competitors do (visual reference) |
| **Page Flows** | Video flow recordings | Real interactions | $99/yr | How flows feel (motion + steps) |
| **A List Apart** | Industry essays | Variable | Free | Trends, philosophy |
| **Refactoring UI** | Visual design tactics | Tactical | $99 (book) | Visual polish |

**Где Baymard wins:**
- Когда нужен **defensible argument** — «64% of sites fail X according to Baymard 2025 benchmark» бьёт «I think this is better».
- E-commerce / checkout / forms — **canonical reference**.
- **Data tables / quantity selectors / address forms** — single source.
- **Travel** — 290+ specific guidelines, никто другой не покрывает.

**Где Baymard НЕ wins:**
- B2B SaaS dashboards — почти не покрыто.
- Editorial content sites — NN/g лучше.
- Mobile-first social apps — Mobbin + Page Flows + native HIG/Material.
- AI-conversational UI — research preview only.

**Ключевое различие vs NN/g:** NN/g — **methodology + heuristics + training**. Baymard — **specific compliance checklist для e-commerce vertical**. Они комплементарны, не competitors.

---

## 8. Confidence на ключевых утверждениях

<!-- CONFIDENCE: HIGH — verified на baymard.com/research/methodology, May 2026 -->
- 788 guidelines, 4400+ sessions, 327 sites benchmarked.

<!-- CONFIDENCE: HIGH — multiple independent sources -->
- Cart abandonment 70.22%, mobile 80.02%, desktop 66.41%.
- $260B recoverable revenue US+EU.

<!-- CONFIDENCE: HIGH — Baymard 2025 checkout state article -->
- 64%/63%/46% mediocre rates desktop/mobile/app.
- Specific antipattern % (97% poor quantity selector, 94% generic errors).

<!-- CONFIDENCE: MEDIUM — Baymard talks + UX-Query branding suggests, not officially confirmed -->
- UX-Query built on Anthropic Claude.

<!-- CONFIDENCE: MEDIUM — Baymard public pricing varies, $129/mo is common-cited but team tier custom -->
- Pricing tiers (single seat $129/mo).

<!-- CONFIDENCE: LOW — predicted features for late 2026, may shift -->
- Shopify App full launch dates, Figma plugin filter capabilities.

---

## 9. Применение в roadmap-проекте (cross-reference карта)

Baymard используется или должен использоваться в следующих файлах проекта:

### 9.1 Уже упомянут (на 2026-05-03)
- [`../01_foundation/ux_ui_tools_landscape_2026.md`](ux_ui_tools_landscape_2026.md) — L-1 Foundation Rules (расширено сегодня)
- [`../11_practice_workflow/production_workflow_deep_dive_2026.md`](production_workflow_deep_dive_2026.md) — travel/housing booking research
- [`../03_ux_design/forms_inputs.md`](../03_ux_design/forms_inputs.md) — checkout forms (расширено сегодня)
- [`../03_ux_design/interaction_patterns.md`](../03_ux_design/interaction_patterns.md) — search/filter (расширено сегодня)
- [`../02_ux_research/usability_testing.md`](../02_ux_research/usability_testing.md) — Think-Aloud reference (расширено сегодня)
- [`../02_ux_research/methods_overview.md`](../02_ux_research/methods_overview.md) — UX benchmarking method (расширено сегодня)

### 9.2 Где должен быть добавлен (TODO для будущих сессий)
- [`../12_specializations_and_components/dashboards_data_viz.md`](../12_specializations_and_components/dashboards_data_viz.md) — quantity selectors, data table forms (97% fail)
- [`../03_ux_design/user_flows.md`](../03_ux_design/user_flows.md) — checkout flow as canonical example
- [`../06_accessibility/`](../06_accessibility/) — Baymard checkout findings overlap с EAA compliance
- [`../../01_plan/LEARNING_PATH.md`](../../01_plan/LEARNING_PATH.md) — week 6-7 deliverable: audit Booking competitor с UX-Ray

---

## 10. Practical для backend-dev (10-week переход)

**Минимальное использование (бесплатно):**
1. Subscribe Baymard newsletter — еженедельный 1-2 article из guidelines.
2. Bookmark `baymard.com/blog` — все articles free, читать 1-2/нед.
3. Использовать **50 cart abandonment statistics** как baseline для любого pitch / case study.
4. **Quantitative Insights** (18 free, 18 monthly releases в 2026) — для argumentation.

**Когда включать Premium ($129/mo):**
- Когда работаешь над transactional flow (checkout, signup, search)
- В week 6-8 LEARNING_PATH (UX flow + AI integration)
- Перед case study capstone в week 10 — 1 month подписки даст вооружение для argumentation

**Альтернатива дешевле:**
- Audit-style: получить Premium на 1 месяц ($129), скачать nai relevant guidelines, отписаться.
- Industry report standalone (travel: $1.5-3k) — если фокус узкий.

**Для interview portfolio:**
- Цитата Baymard данных в case study **значительно увеличивает воспринимаемую seniority**.
- «Я применил Baymard guidelines #271 (quantity selector pattern) which 97% sites fail» — это middle/senior signaling.

---

## 11. Цитаты и инсайты (для case studies)

> «After 10 years of large-scale checkout testing, the average large-sized e-commerce site can gain a 35.26% increase in conversion rate through better checkout design. The potential translates to $260 billion worth of lost orders recoverable solely through better checkout flow & design in the US and EU.»
> — Baymard, 2025 Checkout State Report

> «64% of users look for shipping costs on the product page when deciding to buy. 24% abandoned orders because they weren't able to see the total order cost upfront before initiating checkout.»
> — Baymard PDP UX Research 2024

> «Despite testing multi-million dollar sites, 700+ usability issues related to product lists, filtering and sorting arose during testing.»
> — Baymard Product List UX Study

> «With only 1 'decent' performing travel accommodations site and none delivering 'good' or better overall UX, there is plenty of room for improvement.»
> — Baymard Travel Accommodations Benchmark 2024-2026

---

## 12. Источники и URLs

### Free resources (read regularly)
- **Главный сайт:** [baymard.com](https://baymard.com/)
- **Blog:** [baymard.com/blog](https://baymard.com/blog) — 200+ articles, all free
- **Cart abandonment 50 stats:** [baymard.com/lists/cart-abandonment-rate](https://baymard.com/lists/cart-abandonment-rate)
- **Methodology page:** [baymard.com/research/methodology](https://baymard.com/research/methodology)
- **Quantitative Insights** (18 free): [baymard.com/research](https://baymard.com/research)

### Vertical research
- **Checkout UX state 2025:** [baymard.com/blog/current-state-of-checkout-ux](https://baymard.com/blog/current-state-of-checkout-ux)
- **Product List UX state:** [baymard.com/blog/current-state-product-list-and-filtering](https://baymard.com/blog/current-state-product-list-and-filtering)
- **Product Page UX 2026:** [baymard.com/blog/current-state-ecommerce-product-page-ux](https://baymard.com/blog/current-state-ecommerce-product-page-ux)
- **Travel Accommodations:** [baymard.com/research/travel-accommodations](https://baymard.com/research/travel-accommodations)
- **Travel benchmark 2026:** [baymard.com/blog/travel-accommodations-ux-benchmark-2026](https://baymard.com/blog/travel-accommodations-ux-benchmark-2026)
- **Mobile UX trends 2025:** [baymard.com/blog/mobile-ux-ecommerce](https://baymard.com/blog/mobile-ux-ecommerce)
- **Year in Review 2025 + 2026 Roadmap:** [baymard.com/blog/year-in-review-2025-and-2026-roadmap](https://baymard.com/blog/year-in-review-2025-and-2026-roadmap)

### Premium product
- **UX guidelines (788 total):** [baymard.com/product/ux-best-practice-guidelines](https://baymard.com/product/ux-best-practice-guidelines)
- **Premium signup:** [baymard.com/research](https://baymard.com/research)

### Specific case studies
- **Airbnb UX case:** [baymard.com/ux-benchmark/case-studies/airbnb](https://baymard.com/ux-benchmark/case-studies/airbnb)
- **REI product page (best-in-class):** [baymard.com/blog/rei-product-page-ux](https://baymard.com/blog/rei-product-page-ux)

### Tools
- **UX-Ray (heuristic eval):** [baymard.com/ux-ray](https://baymard.com/ux-ray) (если public; иначе через Premium)
- **UX-Query (AI search):** через Premium dashboard

---

## 13. Cross-references

- [`./README.md`](README.md) — research index (этот файл = #11)
- [`../01_foundation/ux_ui_tools_landscape_2026.md`](ux_ui_tools_landscape_2026.md) — L-1 Foundation Rules + travel/housing stack
- [`../11_practice_workflow/production_workflow_deep_dive_2026.md`](production_workflow_deep_dive_2026.md) — travel/housing booking
- [`../01_foundation/UI_UX_AI_TOOLS_2026_RESEARCH.md`](UI_UX_AI_TOOLS_2026_RESEARCH.md) — master research (4-layer model)
- [`../03_ux_design/forms_inputs.md`](../03_ux_design/forms_inputs.md) — checkout forms detail
- [`../03_ux_design/interaction_patterns.md`](../03_ux_design/interaction_patterns.md) — search/filter/sort patterns
- [`../02_ux_research/methods_overview.md`](../02_ux_research/methods_overview.md) — UX benchmarking method
- [`../02_ux_research/usability_testing.md`](../02_ux_research/usability_testing.md) — Think-Aloud protocol
- [`../07_design_tools/research_tools.md`](../07_design_tools/research_tools.md) — research tools landscape
- [`../../01_plan/LEARNING_PATH.md`](../../01_plan/LEARNING_PATH.md) — где использовать Baymard по неделям

---

## Changelog

- **2026-05-03** — создан как deep-dive research-snapshot. Покрывает: история, 4-метод методология (Think-Aloud + benchmark + eye-tracking + quant), scope (788 guidelines, 18 industries, travel deep-dive), top findings 2025-2026 (cart abandonment 70.22%, checkout 64% mediocre, product list 58%/78%, PDP 52%/62%/64%, travel «1 decent of 11»), Premium products (UX-Query, UX-Ray 2.0 95% accuracy, Shopify App, Figma Plugin), pricing ($129/mo single), сравнение с NN/g/Smashing/Mobbin, применение для travel/housing проекта (top-15 must-comply), confidence markers, цитаты для case studies. Создан после анализа что Baymard был thin (только 7 mentions в 2 файлах) — теперь centerpiece reference для всех transactional UX задач.
