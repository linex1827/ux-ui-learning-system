# 02 — Agile / Scrum для дизайнеров: что работает, что нет, и какие альтернативы

## TL;DR

Scrum **в чистом виде anti-pattern для дизайна**. Sprint goals «закрыть design в 2 недели» ломают исследовательскую и итеративную природу дизайна. Working solution — **Dual-Track Agile** (Marty Cagan, SVPG): discovery track опережает delivery на 1–2 sprint. Дизайнер живёт в discovery, eng — в delivery, точки синхронизации формализованы. **Kanban** часто лучше Scrum для дизайн-команды (continuous flow, нет fake sprint pressure). **Design debt** = tech debt, копится молча, требует quarterly cleanup. **Shape Up** (Basecamp) — radical альтернатива: 6-week cycles + 2-week cooldown, fixed time/variable scope. Дизайнер участвует в planning, review, retro, **пропускает** ежедневные standup'ы только мелких technical bugs. Estimates — T-shirt sizing > story points (story points для дизайна meaningless). Backend-dev уже знает Scrum — главное **разучиться** применять его к design 1:1.

---

## 1. Краткая история (контекст для backend-dev)

Scrum родился в early 2000s для software engineering. Большинство принципов:
- **Time-boxed iterations** (sprint, обычно 2 недели)
- **Sprint goal** (что должно быть «done»)
- **Daily standup** (15 min status sync)
- **Sprint planning + review + retro**
- **Velocity** (story points в sprint)

Для **execution** software (когда требования стабильны и задача — implementation) это работает.

Для **design** — нет, потому что design = **discovery + iteration**, не execution.

### 1.1. Откуда взялся «scrum для дизайна»

В 2010-х product organizations начали тащить дизайнеров в scrum-команды («embedded designer»). Aim был «alignment с eng». Side-effect — дизайн начал страдать:

- «Sprint goal — finalize 5 screens» — дизайнер делает «good enough», не «right».
- «Estimate task в story points» — для design это случайные числа.
- «Velocity» — сравнить дизайнерскую velocity и eng — non-sensical.
- «Done in sprint» — дизайн часто требует review с user'ом → loop через 2 sprint.

К 2024–2026 многие компании (Linear, Stripe, Vercel, Basecamp) явно отказались от Scrum для design. См. ниже альтернативы.

---

## 2. Почему Scrum не работает для дизайна (механика)

### 2.1. Discovery vs delivery — разные циклы

- **Discovery** (research → ideation → validation): времени тратишь столько, сколько нужно. Может быть 3 дня, может 3 недели.
- **Delivery** (implementation): time-boxed, predictable.

Scrum предполагает один cycle. Запихивая discovery в sprint — получаешь rushed research и плохие decisions.

### 2.2. Estimates lie

- «Story 5» для design — random. Дизайнер сам не знает, сколько займёт redesign onboarding'а — может быть час insight, может быть 3 weeks dead-ends.
- Velocity-метрика для design — measure of busy-ness, не value.

### 2.3. Sprint goal pressure

Когда commit'нутo «finalize Pricing page in sprint», дизайнер либо:
- (a) делает «good enough» вместо «right» (плохой outcome)
- (b) extends sprint (нарушает scrum integrity, fake metrics)
- (c) перетаскивает в следующий sprint (показатель «failed sprint», демотивация)

### 2.4. Standup misalignment

Daily standup в чистом scrum: «yesterday / today / blockers».
- Eng: «вчера closed PR-12, сегодня PR-13, blocked nothing» — clear.
- Designer: «вчера думал над information architecture, сегодня продолжаю думать, blocked nothing». Каждый день одно и то же. Звучит как ленивец.

### 2.5. Done-criteria не подходит

«Done» для eng = merged + deployed. Для design — что? Mockups в Figma? Validated с users? Reviewed leadership? Implemented и live? Каждый — разный point.

### 2.6. Discovery затылком в delivery

Если designer работает в том же sprint, что eng имплементит, eng simply **не имеет input**. Designer должен начать на 1–2 sprint earlier. Это и есть **dual-track Agile**.

---

## 3. Dual-Track Agile (Marty Cagan, SVPG) — рабочее решение

Marty Cagan formalized это в книге **«Inspired»** ([svpg.com](https://www.svpg.com/articles/)). К 2026 — стандарт в продуктовых организациях.

### 3.1. Mental model

```
Discovery track:    [Sprint N]  [Sprint N+1]  [Sprint N+2]  ...
                     ↓ handoff   ↓ handoff
Delivery track:                  [Sprint N+1] [Sprint N+2] [Sprint N+3] ...
```

Discovery опережает delivery на 1–2 sprint. То, что delivery делает в sprint N+2, было validated в discovery в sprint N.

### 3.2. Кто в discovery

Команда «product trio»:
- Product Manager (что стоит делать)
- Designer (как должно работать)
- Tech Lead (что technically возможно)

Иногда + UX researcher.

### 3.3. Что делает discovery каждый sprint

- User research / interviews / usability tests
- Competitive analysis
- Ideation / sketching / wireframing
- Prototype + validate
- Decision doc для следующего delivery sprint

### 3.4. Что делает delivery (eng team) каждый sprint

- Implementation
- Code review
- QA
- Deploy

### 3.5. Sync points

- **Sprint planning** — discovery shows что готово к delivery
- **Mid-sprint check-in** — design ревьюит implementation
- **Sprint review** — demo what shipped + что в discovery движется
- **Retro** — process improvements

### 3.6. Преимущества

- Designer не feeling rushed
- Eng не starves design input
- Validation happens before code
- Less rework

### 3.7. Riski

- Требует 2 PM/designer dedicated (не fits 1-PM-many-team setup)
- Discovery track может «уйти в науку» (research sans output) — нужна discipline

См. [Marty Cagan article on Dual-Track](https://www.svpg.com/dual-track-agile/).

---

## 4. Kanban для дизайн-команды — часто лучшая опция

Kanban = continuous flow, без time-boxed sprints. Карты двигаются через columns (Backlog → In Progress → Review → Done).

### 4.1. Почему лучше для design

- **No sprint pressure** — задача готова, когда готова.
- **WIP limits** — нельзя взять >2–3 in-progress одновременно (заставляет finish'ить).
- **Continuous priority adjustment** — PM может re-prioritize anytime.
- **Visible flow** — всем видно, где bottleneck.

### 4.2. Setup (минимум)

Linear / Jira / Notion / Trello — все поддерживают.

```
Backlog → To Do → In Discovery → In Design → In Review → Handoff → In Dev → QA → Done
WIP limit:        3              2            3           ∞         ∞       2     ∞
```

### 4.3. Метрики

- **Cycle time** — сколько от To Do до Done (median).
- **Throughput** — сколько закрыто за неделю.
- **WIP** — сколько в progress (должно быть стабильно низко).

### 4.4. Где НЕ работает

- Если eng в strict scrum, mismatch. Договори process с тимлидом.
- Если nothing forcing prioritization — backlog грозит infinite расти. Нужны regular «backlog grooming».

### 4.5. Часто use'ase: Дизайн-команда в Kanban, eng-команда в Scrum

Совместимо. Designer feeds into eng sprint-planning.

---

## 5. Shape Up (Basecamp) — radical alternative

37signals (Basecamp) abandoned scrum много лет назад. Их workflow — **Shape Up** ([basecamp.com/shapeup](https://basecamp.com/shapeup), free book).

### 5.1. Mental model

- **Cycles**: 6 weeks работы + 2 weeks cooldown. Total 8-week loop.
- **No sprints** within cycle. Team owns scope для 6 weeks.
- **Fixed time, variable scope** — если в 6 weeks не уложился, drop scope, не extend time.
- **Shaping**: до cycle, leadership «shape» pitch — 1-page concept с problem, solution sketch, rabbit holes, no-gos.
- **Betting table**: leadership выбирает, какие pitches go в cycle.
- **Hill chart**: тurck progress по «hill» (uphill = figuring out, downhill = executing).

### 5.2. Где в Shape Up дизайнер

- **Shaping** — designer часто ко-автор pitch (с PM / lead).
- **Cycle** — designer в team (1 designer + 2 eng обычно), full ownership.
- **Cooldown** — 2-week gap для bugs, polish, technical debt.

### 5.3. Преимущества

- Большие задачи не fragmented в 2-week sprints.
- No false estimates — fixed time.
- Cooldown = breathing room.
- Designer integrated в team, не «design-team отдельно».

### 5.4. Где работает

- Small product company (Basecamp: <100 чел).
- Where leadership willing to bet (а не micro-manage).
- Где scope flexible (B2C product, internal tools).

### 5.5. Где НЕ работает

- Highly regulated (banks) — нужны formal milestones.
- Enterprise sales (где deal-driven feature requests).
- Когда multiple teams нужно сicнхронизировать tightly.

### 5.6. Hybrid

Многие команды берут **частично**: 4-week cycles + cooldown, formal pitch process, hill chart. Не all-or-nothing.

См. [Shape Up book (free)](https://basecamp.com/shapeup).

---

## 6. Sprint ceremonies — designer attendance

Designer **не должен** ходить на все scrum events. Selection guide:

### 6.1. Должен ходить

- **Sprint planning** — design'ы с PM + eng tech lead. Aligns на priorities.
- **Sprint review (demo)** — show work, get team-wide feedback.
- **Retro** — process improvements (designer часто видит pain points).
- **Backlog grooming** (раз в sprint) — refine upcoming items.

### 6.2. Опционально (judgment call)

- **Daily standup** — go только если active blockers / design-related discussion.
  - Workaround: async written standup в Slack thread.
- **Design crit** (отдельная institution) — обязательно, не sprint event.

### 6.3. НЕ нужно

- Tech-only standups (если не active design discussion).
- Eng-internal architecture meetings.
- Vendor sales demos (if not buying tool).

### 6.4. Time budget

Senior designer — не больше **5 hours/week meetings**. Иначе deep work страдает.

См. [`01_daily_process.md`](01_daily_process.md) для overall calendar.

---

## 7. Estimates для дизайна

### 7.1. Story points (scrum standard) — НЕ работают

Story points basically — relative effort. Для код-задач это makes sense (refactor X похож на feature Y). Для дизайна каждая задача unique.

«Sign-up flow redesign — это 5 или 8?» Нет calibration anchor.

### 7.2. T-shirt sizing — better

S / M / L / XL / XXL — coarse-grained, expectation-setting:

- **S** (1–2 days): tweak existing pattern, single screen.
- **M** (3–5 days): new feature with existing DS, ~5 screens.
- **L** (1–2 weeks): redesign feature, research + design.
- **XL** (3–4 weeks): new product area, full discovery.
- **XXL** (>1 month): rebrand, large rework, multi-product.

### 7.3. Time-boxed exploration

Иногда лучше: «1 week timebox для design exploration, после — review с PM». Если done — продолжаем delivery; если нет — extend (не обязательно sprint-aligned).

### 7.4. No estimate (Kanban-style)

В чистом Kanban estimates not required. Cycle time из истории даёт expectation.

### 7.5. Что НИКОГДА не делать

- Estimates под давлением «ну скажи 3 дня» — это fake commitment.
- Velocity comparison с другими дизайнерами — destroys trust.
- Penalize за miss estimate — заставит padding.

### 7.6. Anti-pattern «estimate всех subtasks»

Декомпозиция design task в sub-tasks (sketch — 1d, mockup — 2d, prototype — 1d, review — 1d) — иллюзия точности. Реальный design не так linear.

---

## 8. Design debt

### 8.1. Что это

Same as tech debt — short-cuts, которые «дешёвы сейчас, дороги потом». Накапливается тихо.

Examples:
- Inconsistent button styles (3 разных primary)
- Duplicate components (3 разных Modal)
- Out-of-date design tokens
- Old patterns alongside new
- Missing edge states across product
- Untokenized spacing (hardcoded 13px вместо 12 или 16)
- A11y holes (missing focus states)
- Outdated documentation

### 8.2. Почему накапливается

- Time pressure («ship now, fix later»)
- Multiple designers (no governance)
- DS evolves, old screens not updated
- Junior без oversight использует «creative» patterns

### 8.3. Backlog для design debt

Так же как tech debt:
- Maintain «design debt» Linear / Notion список
- Score: severity (low/med/high) × effort (S/M/L)
- Allocate **20% sprint time** для debt cleanup (Google «20% time»-style)

### 8.4. Quarterly cleanup

Раз в quarter — **dedicated week** для cleanup. Часто overlaps с eng tech debt week.

### 8.5. Compounding cost

- Иgnore год → DS unrecognizable, new designer 2 weeks ramp-up
- Ignore 2 года → «давайте rebrand» — реально debt cleanup, костenough

См. [`../05_design_systems/04_documentation_governance.md`](../05_design_systems/04_documentation_governance.md).

---

## 9. Дизайн в продуктовом roadmap

Design не «execute roadmap», design **contributes к roadmap**.

### 9.1. Senior+ designer participates в:

- **Quarterly planning** — proposes ideas, не just executes
- **OKR setting** — design metrics (например, completion rate, time-to-task) приоритезированы
- **Roadmap reviews** — flag design-heavy projects, ensure capacity
- **Theme weeks** — research themes, discovery sprints

### 9.2. Conflict «PM owns roadmap, designer executes»

Anti-pattern. Senior designer — equal partner с PM. Если company treats designer как executor — это junior-org или wrong company. См. [`04_stakeholder_communication.md`](04_stakeholder_communication.md).

---

## 10. Working with multiple teams

Senior designer часто supports multiple eng teams.

### 10.1. Models

- **Embedded** — 1 designer per team. Best for: deep ownership.
- **Centralized** — design team, intake from all eng teams. Best for: consistency, DS.
- **Hybrid** — embedded для core teams, centralized для DS / a11y / brand.

### 10.2. Capacity management

- Track WIP per team (Notion / Linear)
- Hard cap (no more than 2 active teams per designer)
- Quarterly re-allocation based on roadmap

### 10.3. Communication overhead

Каждый additional team = +20% comms overhead. 3 teams = 60% time на comms, mало deep work.

---

## 11. Anti-patterns

### 11.1. «Sprint goal: finalize design»

Forces «good enough». Use «complete first round of validation» вместо.

### 11.2. Designer in scrum standup daily

15 min × 5 days = 75 min/week, often без value. Async update вместо.

### 11.3. Design tickets в sprint без discovery

«Design login screen» в sprint без research/JTBD. Designer guesses.

### 11.4. Velocity-driven design team

«Past sprint we did 25 points, this sprint commit 25». Pressure → bad design.

### 11.5. Story points для design

См. § 7.1.

### 11.6. Designer ↔ eng в same sprint

Design в sprint N, implementation в sprint N. Не работает — eng starves input.

### 11.7. No design debt tracking

«Мы займёмся когда time будет». Time не появляется. Allocate explicitly.

### 11.8. Design «in done» = mockup in Figma

Done должен включать validation + handoff + QA. Otherwise downstream issues.

### 11.9. PM owns roadmap, designer just executes

Senior designer равный partner. Если treating as executor — push back.

### 11.10. Skip retro

Retro — где process improvements happen. Skip — replicate same problems.

---

## 12. Working examples (real companies 2026)

### 12.1. Linear
Kanban + dual-track. Designer embed в team. Cycle 1–2 weeks (внутренние). No formal scrum.
[Linear blog](https://linear.app/blog).

### 12.2. Vercel
Shape Up-inspired (6-week cycles), but lighter. DE roles unify designer/eng.
[Vercel blog](https://vercel.com/blog).

### 12.3. Stripe
Hybrid — engineering scrum, design separate (Kanban-like). DS team central.

### 12.4. Basecamp (37signals)
Shape Up canonical. 6-week cycles + 2-week cooldown.

### 12.5. Spotify model (исторический)
Squads + tribes + chapters + guilds. Theoretically nice; на практике многие компании пытались replicate, не сработало без Spotify culture.

### 12.6. SAFe (Scaled Agile Framework)
Enterprise scrum-of-scrums. Дизайнерам обычно ужас. Avoid если можешь.

---

## 13. What to do (practical для middle/senior)

### 13.1. Если ты в Scrum-команде

- Push for **dual-track** — discovery опережает delivery.
- Decline daily standup (async written вместо).
- Negotiate T-shirt вместо story points для design tasks.
- Track design debt отдельно.
- Sprint goal — **outcomes**, не deliverables («reduce sign-up time», не «finalize 5 screens»).

### 13.2. Если ты в Kanban-команде

- WIP limits enforce (≤3 active).
- Cycle time tracking — show velocity без story points.
- Regular grooming для backlog.

### 13.3. Если у вас Shape Up / cycle-based

- Учавствуй в shaping process.
- Hill chart — fight against false progress («I'm 90% done» когда вверх).

### 13.4. Если chaos / no process

Это commun у early-stage. Push for **minimum viable process**:
1. Weekly planning (60 min).
2. Daily 10-min async update.
3. Friday demo + retro (30 min).
4. Public roadmap.

---

## 14. Further reading

- [Marty Cagan «Inspired»](https://www.svpg.com/books/inspired/) — canonical product/design book
- [Marty Cagan blog (SVPG)](https://www.svpg.com/articles/) — articles о dual-track, product trio
- [Shape Up by Basecamp (free)](https://basecamp.com/shapeup) — Ryan Singer
- [Linear's Method](https://linear.app/method) — operating manual public
- [Kanban: Successful Evolutionary Change — David Anderson](https://www.amazon.com/Kanban-Successful-Evolutionary-Technology-Business/dp/0984521402)
- [«Lean UX» by Jeff Gothelf, Josh Seiden](https://www.jeffgothelf.com/blog/lean-ux/)
- [Atlassian Agile Coach](https://www.atlassian.com/agile) — для общего background

---

## Cross-references

- [`01_daily_process.md`](01_daily_process.md) — calendar контекст
- [`03_design_critique.md`](03_design_critique.md) — feedback institution
- [`04_stakeholder_communication.md`](04_stakeholder_communication.md) — work with PM
- [`05_dev_handoff_qa.md`](05_dev_handoff_qa.md) — handoff process
- [`../05_design_systems/04_documentation_governance.md`](../05_design_systems/04_documentation_governance.md) — DS governance, design debt
- [`../11_career/04_seniority_career_path.md`](../11_career/04_seniority_career_path.md) — process ownership по уровням

---

## Changelog

- **2026-04-20** — создан. Структура: почему scrum не работает для design, dual-track Agile (Marty Cagan), Kanban, Shape Up (Basecamp), ceremonies attendance, T-shirt vs story points, design debt, real company examples 2026.
