# 01 — Case Study Writing

## TL;DR

Case study — не showcase, а **story of thinking**. Структура: Problem (context, constraints) → Research (insights) → Process (alternatives considered) → Solution (rationale) → Outcome (metrics). Длина 800–2000 слов + screenshots / videos / process artifacts. Показывать **thinking > pretty pixels**: альтернативы, что не сработало, почему выбрали это. 3–4 сильных case studies побеждают 10 слабых. NDA-ограничения решаются fictional metrics, abstract описанием, sanitized screenshots. «Redesigned for better UX» — worst phrase. Before/after с метриками — gold standard. Современные эталоны: Slava Shestopalov, Julie Zhuo, Tobias van Schneider, Artiom Dashinsky.

---

## 1. Зачем нужен case study

Портфолио с thumbnails — даёт ответ «что делал». Case study — даёт ответ «как думал».

Hiring managers читают case studies чтобы узнать:
- **Thinking process** — как подходишь к проблемам
- **Decision-making** — принимаешь trade-offs
- **Collaboration** — как работаешь с PM, Eng, research
- **Communication** — как объясняешь решения
- **Outcome awareness** — знаешь ли, сработал ли твой дизайн

Pixel-perfect screenshots без контекста — junior signal. Case study с thinking — middle/senior signal.

Backend-параллель: case study = design RFC / post-mortem. Screenshots = только код без design doc.

---

## 2. Канонические структура

Все подходы сводятся к одной meta-структуре:

```
1. Hook / Overview        (1-2 предложения, что проект)
2. Context / Problem      (что было, constraints, who for)
3. Research / Discovery   (insights, data, pain points)
4. Process                (alternatives, iterations, critique)
5. Solution               (what designed, rationale)
6. Outcome                (metrics, feedback, learnings)
7. Reflection             (что сделал бы иначе)
```

### 2.1 Hook / Overview (first paragraph)

Читатель решает в 15 секунд — continue или next. Первый параграф должен дать:
- Что за продукт
- Твоя роль
- Год, timeline
- Ключевой результат (metric или impact)

Пример:
> «В 2025 я был lead designer на onboarding redesign в Acme (B2B SaaS, 50k users). За 3 месяца мы подняли activation rate с 34% до 51%. Это case study — как мы к этому пришли.»

Одно предложение setups — что, кто, когда, impact.

### 2.2 Context / Problem

- **Business context**: что за компания, продукт, сегмент, размер
- **Starting state**: что было до проекта (скриншоты baseline)
- **Problem statement**: конкретно что failing (с данными, если есть)
- **Constraints**: timeline, technical, organizational, budget
- **Success criteria**: как будем measure

**Хорошо:** «Churn Month 1 — 67%. CS получала 40 tickets/week про «не понимаю, что делать после sign up». Baseline activation rate — 34%.»

**Плохо:** «Users were struggling with the product.»

### 2.3 Research / Discovery

- **Research methods**: user interviews (N=X), surveys, analytics review, support tickets analysis
- **Key insights** (3–5, не больше): bullet-points with quotes / data
- **User segments / personas**: если применимо
- **Journey analysis**: где в flow ломается

Show artifacts: interview notes screenshots, Miro board, analytics dashboard screenshots.

### 2.4 Process (hardest and most valuable part)

Это то, что differentiates case study от showcase.

Показывай:
- **Exploration artifacts**: sketches, wireframes, low-fi mockups
- **Alternatives considered**: «мы рассмотрели 3 подхода: А, B, C»
- **Trade-offs**: «A был бы simpler, но не решал core problem Y»
- **Iteration**: как дизайн evolved через critique / testing
- **Collaboration**: PM contributions, eng feedback, user testing loops
- **What didn't work**: failed experiments honest

**Red flag если нет:** «Here's final design» без processa — выглядит как copy from Dribbble.

### 2.5 Solution

- **Final design**: screenshots, clean, well-captioned
- **Rationale per decision**: не «добавили tooltip» — «добавили tooltip потому что user testing показал, что users не понимают icon meaning»
- **Design system usage**: какие компоненты переиспользовал / добавил в DS
- **Edge cases**: empty states, errors, loading, a11y considerations
- **Responsive / multi-platform**: как работает на разных viewports

### 2.6 Outcome

**Критично — без этого case study слабый.**

- Quantitative metrics (before / after)
- Qualitative feedback (user quotes, NPS)
- Business impact ($, retention, conversion)
- Shipped date, adoption rate
- Second-order effects

Если не знаешь outcome — честно скажи: «Launched Q1 2025, long-term metrics pending.» Но попытайся хоть что-то measurable.

### 2.7 Reflection

- **What I learned**
- **What I'd do differently**
- **Open questions / next steps**

Показывает self-awareness — strong senior signal.

---

## 3. Длина

- **Мини case study** (portfolio thumbnail summary): 200–400 слов, 1 scroll
- **Стандарт case study**: 800–1500 слов, 5–8 минут чтения
- **Deep dive case study**: 1500–3000 слов, 10–15 минут

Большинство hiring managers: 3 case studies по 1000 слов > 1 case study на 5000.

**Rule of thumb:** если tl;dr описывает case за 3 предложения — длина norm. Если нужно 10 предложений чтобы объяснить, что сделал — слишком сложный / не фокусирован.

---

## 4. Visual / artifact balance

Текст alone — boring. Screenshots alone — no context. Оптимально:

- **1 artifact на каждые 200–300 слов** минимум
- **Mix types**: final UI screenshots, process sketches, research quotes, metrics charts, video clips, animations
- **Annotations**: красные стрелки / highlights — что смотреть (дизайнер не угадает где читатель смотрит)
- **Before / after sliders** для redesigns (tools: react-compare-slider, CodePen embeds)
- **Video clips** (5–15s) для interactions (GIF или mp4 с auto-play)
- **Prototypes embedded** (Figma embed, Framer embed)

---

## 5. Что НЕ писать (worst phrases)

1. **«Redesigned for better UX»** — meaningless. Пропускает problem, process, outcome.
2. **«Я сделал UI более современным»** — что значит modern? Почему matters?
3. **«Users love it»** — without data = anecdote.
4. **«Increased engagement by X%»** без explanation of metric — vague.
5. **«Based on best practices»** — cop-out, не показывает thinking.
6. **«I noticed the problem and solved it»** — solo-hero narrative скорее всего false.
7. **«Clean, minimal design»** — aesthetic claim без functional rationale.
8. **«User-centered approach»** — каждый говорит, значит ничего не говорит.
9. **«Deep dive into user research»** — show, don't tell. Actual insights.
10. **«Timeline was challenging»** — и что? Что решил с этим?

---

## 6. NDA workaround

Почти каждая компания — NDA на product work. Стратегии:

### 6.1 Abstract описание

- Industry name generic («fintech», «B2B SaaS»)
- Без specific product features
- «A product in X space с Y core functionality»
- Without naming клиента if possible

### 6.2 Fictional metrics

- «Conversion improved ~2x»
- «Task completion time reduced by ~40%»
- Directional accuracy without exact numbers

### 6.3 Sanitized screenshots

- Blur specific product-identifying elements
- Recreate screens в Figma с dummy data
- Grayscale instead of brand colors
- Use generic copy

### 6.4 Permission

- Ask manager / legal if public case study OK — часто yes if sanitized
- Some companies encourage (Airbnb, Google design blogs)
- Always credit team («I worked with PM X, eng lead Y») — shows collaboration

### 6.5 Side projects / speculative

Если работа secret полностью — делай side projects:
- Redesign popular app (critique + your solution)
- Design fictional product (briefs from dailyui, sharpen.design)
- Contribute to open source design system

---

## 7. Metrics — как говорить об outcomes

Categories:

- **Behavioral**: click rate, completion rate, time-on-task, drop-off rate, retention
- **Business**: revenue, conversion, LTV, CAC
- **Qualitative**: NPS, CSAT, user quotes, support ticket reduction
- **Technical**: page load, a11y score, error rate
- **Adoption**: feature usage, DAU on feature, % users touched

### 7.1 Before / after comparison

```
Before:  Task completion rate 48%
After:   Task completion rate 71% (+48% relative)
Source:  Amplitude, N=12,000 users, Q3 2025
```

Включай source и sample size — credibility.

### 7.2 Когда нет metrics

- Launched недавно — мало данных
- Internal tool — metrics subjective
- NDA на метрики

Альтернативы:
- Qualitative: «CS team reported 40% fewer 'where do I start' tickets»
- Adoption: «Rolled out to 100% users within 2 weeks without rollback»
- Team feedback: «Eng found spec 3x faster to implement»

### 7.3 Не inflate

- «Grew 1000%» — звучит fake
- «Doubled conversion» — check baseline
- «Best-in-class» — evidence?

Честные, moderate metrics > inflated.

---

## 8. Voice / writing tips

### 8.1 First-person, но team-credited

«I led design, working with PM Alex and senior eng Sarah.» — specific, credits, ownership clear.

Не: «We decided to…» (who's we?). Не: «The team…» (кто ты в этом?).

### 8.2 Concrete > abstract

- Абстрактно: «Iterated based on feedback»
- Конкретно: «First round: 7 users tested the sidebar variant — 5 missed the search. We moved search inline, re-tested, 8/10 found immediately»

### 8.3 Scannable

- Subheadings каждые 200–300 слов
- Bullet lists для multiple items
- Bold ключевые numbers / insights
- Pull quotes для user research verbatims

### 8.4 Show tension

Лучшие case studies — история конфликтa. PM wanted X, research showed Y, resolved через Z. Без tension — skip-worthy.

---

## 9. Хороший case study — чеклист

- [ ] Hook в первом параграфе (15-second scan understands)
- [ ] Problem с quantified baseline
- [ ] Research methods названы, insights специфичны
- [ ] 2+ alternatives considered with trade-offs
- [ ] Process artifacts (sketches, wireframes, iterations)
- [ ] Final design с rationale per decision
- [ ] Edge cases / accessibility mentioned
- [ ] Metrics / outcome с source
- [ ] Team credited explicitly
- [ ] Reflection / learnings в конце
- [ ] Visual-to-text ratio balanced (1:200-300 words)
- [ ] 800–1500 words (unless deep dive)
- [ ] No cliché phrases («redesigned for better UX»)
- [ ] Readable на mobile

---

## 10. Сколько case studies нужно

- **Minimum**: 3
- **Sweet spot**: 3–4 strong
- **Maximum practical**: 5–6

Больше — splits attention. Hiring manager читает 2–3 из tvoего portfolio — важнее чтобы каждая сильна.

**Diversity** matters: 3 case studies одного типа (SaaS dashboard × 3) — weak. Try для разнообразия (1 complex B2B, 1 consumer mobile, 1 design system или growth experiment).

---

## 11. Примеры / референсы

### 11.1 Современные writers

- **Slava Shestopalov** ([medium.com/@shestopalov.slava](https://medium.com/@shestopalov.slava)) — UX case studies, глубоко и practically
- **Julie Zhuo** ([joulee.medium.com](https://joulee.medium.com/)) — ex-VP Design Facebook, writing about process + leadership
- **Tobias van Schneider** ([vanschneider.com](https://www.vanschneider.com)) — branding / product case studies
- **Artiom Dashinsky** — «Solving Product Design Exercises» book, case study pattern в interview contexts
- **Fabricio Teixeira** (UX Collective) — founder of UX Collective, много case study analysis

### 11.2 Портфолио эталоны

- **Read.cv profiles** — browse featured
- **Bestfolios.com** — curated portfolio examples
- **Minimal.gallery** — typographic portfolios
- **Siteinspire — design portfolios category**

### 11.3 Good case study examples (public)

- Airbnb Design blog — редизайн search, Bélo rebrand
- Shopify Polaris case studies
- Intercom Inside design posts
- GitLab Design blog
- Mozilla / Firefox design posts

---

## 12. Process writing case study

### Шаг 1: Outline

Напиши структуру (§2) в bullet form. 10 минут.

### Шаг 2: Collect artifacts

- Открой старые Figma files, screenshots, Miro boards
- Export screenshots (PNG, высокого качества)
- Найди old Slack messages / docs с decisions / feedback
- Analytics snapshots с before/after

### Шаг 3: Draft

Write rough, ugly. 2000 words ok, срежешь потом. 2–3 часа.

### Шаг 4: Edit

Безжалостно cut. Каждый параграф — earned his place? Repetitive? Obvious? Cut. Target: 20–30% shorter after edit.

### Шаг 5: Peer review

Give designer friend (not same team) 10 минут на read-through. Где confused? Skipped? Unclear?

Better: non-designer (PM, friend) read-through — is it narratively compelling? Или only designers подросят?

### Шаг 6: Visual polish

- Screenshots aligned, consistent size
- Captions each visual
- Alt-text для accessibility
- Test dark mode / mobile rendering

### Шаг 7: Publish + iterate

Read.cv / personal site / Notion / whatever. После 2–3 недель — re-read, edit. Продолжает improving.

---

## 13. Red flags

1. **Только screenshots без text** — not case study, a portfolio tile
2. **Solo hero narrative** («I single-handedly saved the product»)
3. **Process пропущен** (problem → final, no exploration)
4. **Metrics inflated / fake-sounding** («1000x improvement»)
5. **Нет team credit** — senior designers collaborate; solo = junior signal
6. **Outcome нулевой** («Shipped it, don't know what happened»)
7. **Dribbble-aesthetic без rationale** — pretty mockups, no reasoning
8. **Generic problem statement** («improve UX»)
9. **Fictional without disclosure** — претендуешь на real project
10. **Все 5 case studies из одного место / one client** — narrow
11. **Stale 3+ года old без updates** — current work disclosed?
12. **Wall of text без visuals** — not engaging
13. **No responsive / a11y / edge cases** — incomplete work
14. **Typos, broken images, 404 links** — carelessness signal

---

## 14. Further reading

- [Julie Zhuo — How to Write a Case Study](https://joulee.medium.com/how-to-write-case-studies-for-your-ux-design-portfolio-1da9a7a10e57)
- [Tobias van Schneider — DESK magazine](https://www.vanschneider.com/blog) — portfolio + case study thinking
- [Slava Shestopalov UX case study articles](https://medium.com/@shestopalov.slava) — examples + commentary
- [UX Collective — case study guides](https://uxdesign.cc/tagged/case-study) — Fabricio Teixeira publication
- [Artiom Dashinsky — Solving Product Design Exercises](https://www.dashinsky.com/book) — book + interview frame
- [Bestfolios.com — Case Study examples](https://bestfolios.com/cases)
- [Read.cv](https://read.cv) — browse featured designers' case studies
- [Airbnb Design blog](https://medium.com/airbnb-design) — corporate case studies template
- [Intercom Inside Intercom design](https://www.intercom.com/blog/category/design/)
- [Shopify Polaris case studies](https://polaris.shopify.com/)
- [Lenny Rachitsky — writing product case studies](https://www.lennysnewsletter.com/p/writing-product-case-studies) — PM-flavored but translates
- [The Design Squiggle — Damien Newman](https://thedesignsquiggle.com/) — classic image for process visualization
- [Design Better podcast — case study episodes](https://www.designbetter.co/)

---

## Cross-references

- [`02_portfolio_structure.md`](02_portfolio_structure.md) — where case studies live
- [`03_interview_prep.md`](03_interview_prep.md) — presenting case study в interview
- [`04_seniority_career_path.md`](04_seniority_career_path.md) — case study expectations per level
- [`../02_ux_research/methods_overview.md`](../02_ux_research/methods_overview.md) — research methods to cite
- [`../11_practice_workflow/daily_process.md`](../11_practice_workflow/daily_process.md) — process artifacts что saving
- [`../11_practice_workflow/design_critique.md`](../11_practice_workflow/design_critique.md) — iteration ↔ case study

---

## Changelog

- **2026-04-20** — создан как часть roadmap/11_career. Структура: structure (Problem/Research/Process/Solution/Outcome/Reflection), длина, visuals, what not to write, NDA workaround, metrics, voice, checklist, references.
