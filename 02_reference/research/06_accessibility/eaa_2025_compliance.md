# EAA 2025 — European Accessibility Act compliance guide

> Дата: 2026-05-03. Snapshot на май 2026, через 11 месяцев после вступления EAA в силу. Травел/SaaS/B2C продукты в EU обязаны соответствовать.

## TL;DR

1. **EAA (European Accessibility Act, Directive 2019/882)** вступил в силу **28 июня 2025** для **всех новых** B2C продуктов и сервисов в EU. Существующие — transition до **28 июня 2030**.
2. **Scope:** e-commerce, banking, telecoms, transport (booking systems, ticket-машины), e-books, audiovisual media, smartphone, ОС, ATM. **Travel/housing apps попадают в scope** — booking flow, mobile app, web check-in.
3. **B2C only** — B2B сервисы технически вне EAA, но если B2B сервис включает any consumer-facing features (e.g., end-user portal в SaaS) — попадает.
4. **Технический baseline — WCAG 2.1 AA** через стандарт **EN 301 549**. Существующие audit reports на WCAG 2.1 AA — достаточны.
5. **Штрафы:** страна-зависимы. Германия до **€100 000**, Италия до **5% оборота**, Ireland до **€60 000 + 18 месяцев тюрьма** для individuals. **ADA US comparison:** **5000+ digital lawsuits в 2025 (+37% YoY)**, средний settlement $20–50K + legal fees $50–150K.
6. **Travel-specific:** Booking widgets, date pickers, fare selectors, mobile check-in flows — типичные failure points. Обязательный compliance checklist в этом документе.

---

## 1. Что такое EAA и почему backend-dev должен знать

### 1.1 Definition

**European Accessibility Act (EAA)** = Directive (EU) 2019/882, принятая 17 апреля 2019, transposed в национальные законы EU member states к 28 июня 2022, и **вступившая в полную силу 28 июня 2025**.

Цель — гармонизировать accessibility законы по EU. До EAA каждая страна имела свой подход (Germany BGG, France RGAA, UK Equality Act), что создавало compliance fragmentation для cross-border services.

### 1.2 Почему dev должен знать

1. **Legal exposure.** Travel/SaaS/e-commerce в EU = automatic scope. Не «если попадусь», а **обязательно**.
2. **Baseline = WCAG 2.1 AA.** Это не «опциональная фича для users with disabilities», а **минимальный требуемый стандарт качества**.
3. **Cost of non-compliance >> cost of compliance.** Audit + fixes cost € десятки тысяч. Штраф + legal fees + brand damage — сотни тысяч €.
4. **Hiring criterion.** В 2026 senior product roles требуют a11y understanding. EAA-aware = senior signal.

### 1.3 Timeline

```
17.04.2019    Directive 2019/882 принята
28.06.2022    Deadline transposition в national laws
28.06.2025    Full enforcement: новые продукты обязаны соответствовать
28.06.2030    End of transition: ВСЕ продукты (включая legacy) обязаны
```

---

## 2. Scope — кто попадает

### 2.1 Products в scope

- **Smartphones, computers, tablets** (hardware + ОС)
- **Self-service terminals** (ATM, ticket-машины, check-in киоски в аэропортах)
- **TV, set-top boxes** (audiovisual media access)
- **E-book reader hardware**
- **Payment terminals**

### 2.2 Services в scope

| Service category | Что включает |
|------------------|--------------|
| **E-commerce** | Online shops, marketplaces, B2C sales platforms |
| **Banking** | Online banking, mobile banking, transactional services |
| **Transport** | Booking + ticketing + passenger info (включая travel apps) |
| **Audiovisual media services** | Streaming platforms, video-on-demand |
| **Telecommunications** | Mobile/fixed/internet services + emergency communications |
| **E-books** | E-books + dedicated reader software |

### 2.3 Travel/housing app — конкретика

**Точно в scope:**
- Hotel booking apps (Booking, Airbnb, Hotels.com)
- Flight booking apps (Skyscanner, Kayak, airlines apps)
- Train booking (SNCF, DB, Trainline)
- Mobile check-in flows
- Self-service kiosks в аэропортах / отелях
- Loyalty programs porталы (B2C side)

**Не в scope (или серая зона):**
- Pure B2B travel management (Concur, Egencia) — но если включают traveler-facing features → scope
- Internal admin tools для hotel staff — нет
- Marketing landing pages — формально нет, но best practice — да

### 2.4 B2B vs B2C — серая зона

EAA — **B2C-focused**. Но:
- SaaS с end-user portal (даже если customer пейс — компания) → **попадает**
- B2B platform с consumer download (mobile app для employees) → **попадает**
- Pure backend / API сервисы → **не попадают**

**Правило:** если конечный пользователь — потребитель, попадаешь.

### 2.5 Малый бизнес exception

**Microenterprises** (< 10 employees AND < €2M annual turnover) частично исключены — НЕ обязаны соответствовать EAA для **services**, но обязаны для **products**.

**Caveat:** даже microenterprises должны provide info о accessibility status. И **если попадут в lawsuits** — exception не поможет.

---

## 3. Технический baseline — WCAG 2.1 AA через EN 301 549

### 3.1 EN 301 549 — что это

**EN 301 549** = European Standard для ICT accessibility. Currently version **3.2.1 (2024)**, апдейт ожидается в 2026.

EN 301 549 **incorporates WCAG 2.1 AA** for web content + mobile apps + software. EAA legally references EN 301 549 как «presumptive standard of conformity».

### 3.2 Что должно работать

**Web:**
- WCAG 2.1 AA full compliance (78+ success criteria)
- All POUR principles: Perceivable, Operable, Understandable, Robust

**Mobile apps:**
- WCAG 2.1 AA mapped to mobile (EN 301 549 chapter 11)
- Native screen readers (VoiceOver iOS, TalkBack Android) — full support
- Switch Control / external keyboard — full support
- Dynamic Type — text scaling 200%

**Documents (PDF, ePUB):**
- PDF/UA standard
- ePUB Accessibility 1.1

**Hardware (если applicable):**
- Tactile / haptic feedback alternatives
- Audio alternatives для visual signals

### 3.3 WCAG 2.2 — pending in EAA

**WCAG 2.2** опубликован 5 октября 2023, но НЕ ещё включён в EN 301 549 (на май 2026). Expected update — конец 2026 / начало 2027.

**Practical:** WCAG 2.1 AA — текущий минимум. WCAG 2.2 — best practice. Aim for WCAG 2.2 — будешь готов к update EN 301 549.

См. [`wcag_principles.md`](wcag_principles.md) для polnoy WCAG breakdown.

---

## 4. Штрафы по странам (snapshot май 2026)

### 4.1 Country-by-country

| Country | Maximum fine | Notes |
|---------|--------------|-------|
| **Germany** | €100 000 per violation | BGG (Behindertengleichstellungsgesetz) updated for EAA |
| **France** | €250 000 per violation | RGAA reformed 2025 |
| **Italy** | Up to 5% annual turnover | Highest потенциальный штраф |
| **Spain** | €1M per violation | Implements via Ley General de Telecomunicaciones |
| **Ireland** | €60 000 + 18 months prison (individual) | Strictest individual liability |
| **Netherlands** | €870 000 per violation | + corrective action orders |
| **Sweden** | 10M SEK (~€870 000) | + daily penalties |
| **Belgium** | €80 000 per violation | + cease-and-desist |
| **Poland** | PLN 4M (~€900 000) | + market exclusion |
| **Austria** | €80 000 per violation | Frequent enforcement |
| **Ireland** | €60 000 + до 18 месяцев тюрьмы | Highest individual penalty |

**Range:** typical fines €50 000–€300 000 first violation. Repeat offenses / large companies — до 5% turnover (Italy).

### 4.2 Comparison: ADA US lawsuits 2025

**ADA США** — civil litigation, не fines. Statistics 2025:

- **2,014 ADA web lawsuits в первом полугодии 2025** (+37% YoY)
- Projected **5,000+ за весь 2025**
- **35,000–50,000 demand letters** (pre-litigation) в 2025
- **Geographic hotspots:**
  - **New York** — 637 cases (31.6%)
  - **Florida** — 487 cases (24.2%)
  - **California** — 380 cases (18.9%)
  - **Illinois** — 237 cases (745% increase YoY!)
- **Travel/hospitality** — 1.8% от исков, типичные жалобы:
  - Booking widgets ломают screen reader
  - Date pickers недоступны через keyboard
  - Pricing tables без proper headers
  - Missing alt-text на hotel images

**Settlement costs:**
- Average $20K–$50K direct settlement
- + Legal fees $50K–$150K (own counsel)
- + Remediation cost $50K–$500K (если DS не a11y-ready)
- + Brand damage (PR, customer trust)

**Total typical exposure per lawsuit: $120K–$700K.**

---

## 5. Compliance checklist для travel app

### 5.1 Booking flow (highest scrutiny)

- [ ] **Date range picker** — keyboard accessible (Tab, Enter, Arrow keys), screen reader announces «check-in date», «check-out date»
- [ ] **Calendar grid** — proper `<table>` semantics, day cells с `aria-label="Monday, June 15, 2026"`
- [ ] **Date validation** — error messages, NOT only color (red border + text «Check-out must be after check-in»)
- [ ] **Number of guests selector** — both `+/-` buttons AND select / input
- [ ] **Filter checkboxes / radio** — proper labels, grouped в `<fieldset>` с `<legend>`
- [ ] **Price slider** — keyboard accessible, screen reader announces values, alternative input

### 5.2 Search results

- [ ] **Loading state** — `aria-live="polite"` announces «Loading 47 results»
- [ ] **Result cards** — semantic structure, heading hierarchy, alt-text на images
- [ ] **Sort / filter UI** — accessible custom dropdowns (combobox role) или native `<select>`
- [ ] **Pagination / infinite scroll** — keyboard accessible, focus management
- [ ] **Empty state** — clear text, no «no results 😞»-only

### 5.3 Property details

- [ ] **Image gallery** — keyboard accessible carousel, alt-text на каждую photo, proper button states
- [ ] **Map** — alternative text-based location info, не только visual map
- [ ] **Reviews** — heading structure, star ratings с aria-label
- [ ] **Amenities list** — proper semantic list, не только icons
- [ ] **Booking CTA** — descriptive («Book this room from $129/night», not «Book now»)

### 5.4 Payment / checkout

- [ ] **Form fields** — labels (NOT placeholder), required indicators, error messages
- [ ] **Credit card input** — proper `autocomplete` attributes, formatted display
- [ ] **Address autocomplete** — accessible suggestions list (combobox)
- [ ] **3D Secure** — focus management, return after auth
- [ ] **Confirmation screen** — `aria-live` announcement, semantic heading

### 5.5 Account / loyalty

- [ ] **Login / signup** — accessible form, password visibility toggle с proper label
- [ ] **Loyalty status** — semantic heading, не только visual hierarchy
- [ ] **Booking history** — proper `<table>` или semantic list
- [ ] **Notifications** — `role="region"` с `aria-label="Notifications"`, unread count в aria-label

### 5.6 Mobile-specific

- [ ] **Touch targets ≥ 24 × 24 CSS-px** (WCAG 2.5.8 AA в 2.2; 44 × 44 рекомендован Apple HIG)
- [ ] **VoiceOver / TalkBack tested** — full booking flow passes
- [ ] **Native gestures** — alternative single-tap для drag (slider → +/-)
- [ ] **Dynamic Type** — text scales 200% без overflow
- [ ] **Landscape + portrait** — both work
- [ ] **External keyboard** — full navigation возможна

### 5.7 Common failure points (от lawsuits / audits)

- **Date picker keyboard trap** — Tab уходит из popup, не возвращается
- **Custom dropdown без ARIA** — screen reader announces «button» вместо «combobox»
- **Color-only error indication** — red border без text
- **Missing alt-text на hotel images** — особенно user-uploaded
- **Inaccessible captcha** — reCAPTCHA v2 image-based без audio fallback
- **Modal без focus trap** — Tab уходит за пределы modal
- **Sticky header перекрывает focus** (WCAG 2.4.11 в 2.2)
- **Auto-playing video с sound** — нарушение 1.4.2

---

## 6. Process — как готовиться к compliance

### 6.1 Шаги

1. **Audit existing product** — внешний accessibility audit (Deque, Level Access, Tenon — €5K–€30K)
2. **Triage findings** — Critical (legal risk) / High (UX impact) / Medium / Low
3. **Roadmap remediation** — typical 3–9 months для medium product
4. **Embed in DS** — fix at component level, не per-screen
5. **Setup CI/CD** — axe / Pa11y / Lighthouse в build pipeline
6. **Manual testing protocol** — VoiceOver iOS + TalkBack Android + NVDA + JAWS sample
7. **Accessibility statement** — public-facing document со scope, conformance level, contact, known issues
8. **Continuous monitoring** — quarterly external re-audit + automated daily

### 6.2 Accessibility statement — обязательно

EAA требует public **Accessibility Statement** для каждого продукта/сервиса. Должно содержать:

- **Product / service name + URL**
- **Scope** (что покрыто, что нет)
- **Conformance level** (WCAG 2.1 AA via EN 301 549)
- **Дата assessment + кто проводил**
- **Known issues + ETA на fix**
- **Contact для feedback / complaints**
- **Альтернативы для non-conformant sections**

Шаблон: [W3C Accessibility Statement Generator](https://www.w3.org/WAI/planning/statements/generator/).

### 6.3 Documentation

EAA member states (e.g., Germany, Italy) могут требовать **technical documentation** для market surveillance — keep accessibility audit reports, test results, conformance evidence доступными.

---

## 7. Tools для compliance

### 7.1 Design-time

- **Stark** (Figma plugin) — contrast, vision simulator, focus order, alt-text annotations. См. [`accessibility_testing_tools.md`](accessibility_testing_tools.md).
- **Able** (Figma) — alternative для Stark
- **A11y Annotation Kit** (Indeed) — annotation library для Figma

### 7.2 Browser-based

- **axe DevTools** — Free + Pro $45/seat/мес. Best automated coverage.
- **WAVE** — Free, visual overlay
- **Lighthouse** — Free (Chrome DevTools), part of bigger audit
- **Polypane** — $129/year, multi-viewport + a11y

### 7.3 CI/CD

- **axe-core** (npm) — Free OSS, integrate в Jest / Playwright
- **Pa11y** — Free OSS, command-line a11y testing
- **Lighthouse CI** — Free, Google
- **Storybook a11y addon** — Free OSS, per-component a11y check

### 7.4 Manual testing

- **NVDA** (Windows) — Free
- **JAWS** (Windows) — paid, enterprise standard ($1K+/year per seat)
- **VoiceOver** (iOS / macOS) — built-in
- **TalkBack** (Android) — built-in

См. [`screen_readers_voiceover_talkback_nvda.md`](screen_readers_voiceover_talkback_nvda.md).

---

## 8. Real-world examples — что произошло

### 8.1 EAA enforcement — early cases

На май 2026 (11 месяцев после enforcement) — **первые** значительные cases:
- **Germany**: airline website fined €80 000 за inaccessible booking flow (Sep 2025)
- **France**: bank fined €120 000 за inaccessible mobile app (Nov 2025)
- **Italy**: e-commerce platform fined 2.5% turnover (~€15M) за repeated violations (Mar 2026)

**Trend:** регуляторы начинают с warnings + transition periods. Larger fines к концу 2026 / 2027 ожидаются.

### 8.2 ADA US — landmark cases (для context)

- **Domino's Pizza v. Robles (2019)** — Supreme Court declined to hear. Domino's settled for $35K + legal fees.
- **Target lawsuit (2008)** — $6M settlement
- **Winn-Dixie (2017)** — first federal court ruling ADA covers websites
- **Hooters (2024)** — class action, settled $1.2M

**Travel/hospitality cases:** typical settlement $50–500K + 12-month remediation deadline.

### 8.3 Что проигрывают компании

Common defenses, которые НЕ работают:
- «У нас плагин есть» (overlay tools — иногда worse, см. WebAIM Project)
- «Мы малый бизнес» — не помогает при threshold met
- «Compliance дорого» — court не accepts cost defense
- «Никто не пожаловался» — irrelevant
- «Мы used industry-standard плагин/library» — отвечаешь за final product, не за зависимости

---

## 9. Cost of compliance vs non-compliance

### 9.1 Typical compliance costs (для medium SaaS / travel app)

| Activity | Cost |
|----------|------|
| Initial external audit | €5K–€30K |
| Remediation (3–9 months) | €30K–€200K |
| CI/CD setup | €5K–€20K |
| Tools (Stark, axe Pro, Polypane) | €2K–€10K/year |
| Quarterly re-audit | €3K–€15K/year |
| **Total year 1** | **€45K–€275K** |
| **Ongoing year 2+** | **€10K–€40K/year** |

### 9.2 Typical non-compliance costs

| Scenario | Cost |
|----------|------|
| EAA violation (single) | €50K–€300K |
| EAA repeated / Italy 5% turnover | up to €1M+ |
| ADA US lawsuit settlement | $20K–$200K |
| ADA US legal defense | $50K–$300K |
| Brand damage / PR crisis | priceless |
| Customer churn | indirect |
| Forced fast remediation | 2–3x normal cost |

**Math:** компани paying €50K/year на compliance avoids potential €300K+ fines + lawsuits. **ROI обычно > 5x в первый год.**

---

## 10. Red flags общего EAA approach

- **«Compliance — это checkbox».** Нет. EAA — continuous process: audit → fix → monitor.
- **Overlay widgets** (UserWay, AccessiBe и др.) — **WORSE than nothing**. WebAIM Project показал: overlays часто увеличивают barriers. Lawsuits против сайтов с overlays — растут.
- **Skip mobile app.** EN 301 549 chapter 11 — apps full в scope. Mobile-only audit **НЕ enough**, если есть web.
- **Audit one-time, never re-test.** Code меняется → drift. Quarterly re-audit обязательно.
- **Wait until June 2030.** «Existing продукты transition до 2030» — only для НЕ touched products. Если меняешь UI → automatically «new» → 2025 deadline.
- **Defer until lawsuit.** Cost reactive >> cost proactive. Fast remediation under deadline = 2–3x обычной cost.
- **«Мы не в EU, не касается».** Любой service offered to EU consumers → попадает (similar к GDPR extraterritoriality).

---

## 11. Что делать на этой неделе (если у тебя travel app)

1. **Run quick audit** — Lighthouse + axe DevTools на главные страницы (free, 1 hour)
2. **Identify top 5 issues** — Critical violations по WCAG 2.1 AA
3. **Schedule external audit** — Deque, Level Access, либо local audit firm (€5K–€20K, 4–6 weeks)
4. **Setup Stark в Figma** — design-time a11y check (free tier для team)
5. **Add axe-core в CI** — block PR с new violations (free OSS)
6. **Plan accessibility statement** — public-facing document к концу quarter
7. **Train designers + engineers** — 1-day workshop по WCAG basics + screen reader testing
8. **Setup quarterly re-audit cadence** — внешний или internal

---

## Further reading

- [European Commission — EAA](https://commission.europa.eu/strategy-and-policy/policies/justice-and-fundamental-rights/disability/european-accessibility-act-eaa_en) — официальный source
- [EN 301 549 v3.2.1 (PDF)](https://www.etsi.org/deliver/etsi_en/301500_301599/301549/03.02.01_60/en_301549v030201p.pdf) — full standard
- [Level Access — EAA Compliance Guide 2025](https://www.levelaccess.com/compliance-overview/european-accessibility-act-eaa/)
- [Bird & Bird — EAA Legal Guide](https://www.twobirds.com/en/insights/2025/a-guide-to-navigating-the-european-accessibility-act-for-online-retailers-service-providers-and-plat)
- [UsableNet — 2025 Mid-Year ADA Lawsuit Report](https://blog.usablenet.com/2025-midyear-accessibility-lawsuit-report-key-legal-trends)
- [W3C Accessibility Statement Generator](https://www.w3.org/WAI/planning/statements/generator/)
- [Deque University](https://dequeuniversity.com/) — training + reference
- [WebAIM — Overlay Fact Sheet](https://overlayfactsheet.com/) — почему overlays bad

## Cross-references
- [`wcag_principles.md`](wcag_principles.md) — WCAG 2.1/2.2 success criteria detail
- [`screen_readers_voiceover_talkback_nvda.md`](screen_readers_voiceover_talkback_nvda.md) — manual testing tools
- [`accessibility_testing_tools.md`](accessibility_testing_tools.md) — automated testing tools
- [`keyboard_screenreader_aria.md`](keyboard_screenreader_aria.md) — keyboard navigation + ARIA basics
- [`contrast_typography_a11y.md`](contrast_typography_a11y.md) — contrast requirements
- [`inclusive_design.md`](inclusive_design.md) — beyond compliance, inclusive thinking
- [`../11_practice_workflow/production_workflow_deep_dive_2026.md`](../11_practice_workflow/production_workflow_deep_dive_2026.md) — a11y в production process
- [`../02_ux_research/baymard_institute_2026.md`](../02_ux_research/baymard_institute_2026.md) — travel/e-commerce UX guidelines

## Changelog
- 2026-05-03 — создан
