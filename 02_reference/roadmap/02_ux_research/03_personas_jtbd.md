# 03 — Personas vs Jobs-to-be-Done: когда что использовать

## TL;DR

Personas (Alan Cooper, 1998) — fictional композитные представления users; полезны для empathy и stakeholder alignment, токсичны если построены на demographics без research. **JTBD** (Clayton Christensen) — фреймворк через **работу**, которую юзер «нанимает» продукт делать; фокус на context + motivation, не на демографии. Job Story format Alan Klement: «When ___ I want to ___ so I can ___». Современная индустрия (2020+) сместилась к JTBD для продуктов, к proto-personas для команд. Senior использует **гибрид**: JTBD как primary lens, lightweight personas для design empathy. Главный анти-паттерн — **demographic-only personas** (имя, возраст, доход, фото) без behavioral data.

---

## 1. Зачем абстракции пользователя

Без artifact (persona / JTBD) команда:
- Каждый дизайнит «для себя»
- Stakeholders спорят о невидимом юзере
- Edge cases / segments теряются
- Нет vocabulary в discussions («наш user», «целевая аудитория» — vague)

С artifact:
- Shared mental model команды
- Обоснованные prioritization decisions («это важно для Job X»)
- Trade-offs explicit (segment A vs B)
- Onboarding новых team members быстрее

---

## 2. Personas: history, types, anatomy

### 2.1 История

- Alan Cooper, *The Inmates Are Running the Asylum* (1998) — представил personas
- Goal-Directed Design framework — personas + scenarios + goals
- 2000s — массовое adoption в product/marketing
- 2020+ — backlash: «demographic personas — vanity», JTBD as alternative
- 2026 — combined approach как mainstream

### 2.2 Типы personas

| Тип | Когда |
|-----|-------|
| **Goal-directed (Cooper)** | Полные с goals, behaviors, scenarios; для продуктов |
| **Role-based** | На роль (admin, viewer, editor); B2B |
| **Engagement personas** | Mailchimp-style: про emotional relation, marketing |
| **Fictional ideal user** | Marketing, narrative, далеко от research |
| **Proto-personas** | Hypothesis-based, без research; agile sprint format |
| **Persona spectrum** (Microsoft Inclusive) | Ability-based вместо identity-based |

### 2.3 Anatomy полной persona (Cooper-style)

```
┌──────────────────────────────────────────────────────────────┐
│  [Photo]    NAME: Sergey Kuznetsov                            │
│             AGE: 34   ROLE: Senior Backend Engineer            │
│             LOCATION: Almaty, KZ   COMPANY SIZE: 50–200       │
├──────────────────────────────────────────────────────────────┤
│  QUOTE: "Я хочу AI, который понимает мой codebase, не        │
│          generic boilerplate"                                  │
├──────────────────────────────────────────────────────────────┤
│  GOALS                                                         │
│  - Ship features 30% faster без compromising quality          │
│  - Onboard junior teammates в codebase quickly                │
│  - Уйти от boilerplate, сосредоточиться на architecture       │
├──────────────────────────────────────────────────────────────┤
│  FRUSTRATIONS                                                  │
│  - AI hallucinations в complex business logic                 │
│  - Tools, которые не учитывают company conventions            │
│  - Repeated explaining context каждой сессии                  │
├──────────────────────────────────────────────────────────────┤
│  BEHAVIORS                                                     │
│  - Использует Claude Code 4 hours/day                         │
│  - Пишет custom CLAUDE.md для каждого проекта                 │
│  - Pair-programs с AI на complex tasks                        │
│  - Skeptical новых tools — нужно proof                        │
├──────────────────────────────────────────────────────────────┤
│  TOOLS / TECH                                                  │
│  - Cursor + Claude Code daily                                 │
│  - PostgreSQL, Go, Python                                     │
│  - Self-host budget conscious                                 │
├──────────────────────────────────────────────────────────────┤
│  PRIMARY JOB (JTBD inline)                                    │
│  When I'm shipping a complex feature, I want AI to understand│
│  my codebase patterns so I can ship without rewriting boiler.│
└──────────────────────────────────────────────────────────────┘
```

### 2.4 Что **не** должно быть в persona

- Pets, hobbies «for personality» — не actionable
- Income / family without relevance — bias source
- Stock photo «representative looking» — токсично + biased
- Imagined demographic data без research
- 15+ persona variants — операционно бесполезно (3–5 max)

---

## 3. Demographic-only personas: главный анти-паттерн

«Sergey, 34, senior dev, married, dog owner, drinks coffee» — **выглядит как persona, не функционирует как persona**.

### 3.1 Почему фейл

- **Demographics ≠ behavior** — 34-летний senior может вести себя как 25 или как 45
- **Bias amplification** — стереотипы protected attributes (gender, age, ethnicity)
- **No design implications** — ничего не меняет в decision
- **Stakeholder confusion** — обсуждается имя/фото, не jobs

### 3.2 Indicator теста персоны

«Если я заменю Sergey на Maria (32, junior frontend) — изменится ли дизайн-решение?»
- **Да** → behaviour-driven persona, valuable
- **Нет** → demographic-only, бесполезна

### 3.3 Replacement: behavioural axes

Microsoft & IDEO podход — **persona spectrum** или **mindsets**, не fixed identities.

```
Beginner ────────────────────────► Expert     (skill axis)
Trial    ────────────────────────► Power      (engagement axis)
Solo     ────────────────────────► Team       (context axis)
Self-pay ────────────────────────► Enterprise (purchase axis)
```

User movements по axes, не fixed «one persona per user».

---

## 4. Proto-personas (lean version)

Когда research нет / времени нет — proto-persona = hypothesis-driven, заменяется research-based потом.

### 4.1 Format

```
NAME (descriptive role): «The Skeptical Senior Dev»
GUESS-DATA: 30-45, 8+ years, used multiple AI tools
HYPOTHESIZED GOALS: ship faster, control AI behavior
HYPOTHESIZED FRUSTRATIONS: lack of context awareness, hallucinations
TO VALIDATE: 5 interviews in next 2 weeks
```

### 4.2 Когда

- Sprint zero, нет research
- Hypothesis-mapping workshop
- Quick alignment с stakeholders
- Replace с research-based в течение месяца

### 4.3 Risk

Proto-persona, которая «застывает» и используется как ground truth — фатально. Always **plan validation**.

---

## 5. Jobs-to-be-Done (JTBD)

### 5.1 Origin

- Theodore Levitt (Harvard, 1960s) — «people don't want a quarter-inch drill, they want a quarter-inch hole»
- Clayton Christensen (HBS, 2003) — *The Innovator's Solution* + *Competing Against Luck* (2016)
- Tony Ulwick — *Outcome-Driven Innovation* (more quantitative)
- Alan Klement — *When Coffee and Kale Compete* (2016) — Job Story format

### 5.2 Core idea

Юзеры **«нанимают»** продукт сделать **работу** в их жизни. Job существует независимо от продуктов, продукт — instrument.

Пример: «Я нанял milkshake, чтобы скоротать утреннюю поездку и не быть голодным до обеда» — Christensen's classic из McDonald's case.

### 5.3 Структура Job

3 dimensions:
- **Functional** — что делается (кодирую feature)
- **Emotional** — как чувствует (uncertainty, pride, control)
- **Social** — как другие видят (team perception, skill signal)

### 5.4 Job Statement format (Christensen)

```
[Verb] [Object of verb] [Context]
```

Example: «Compose engaging visual presentations for sales meetings»

Generic, без specific solution. Можно «нанять» PowerPoint, Keynote, Pitch, Loom — все competing.

### 5.5 Job Story format (Alan Klement, 2013)

```
When _________________________ (situation),
I want to ____________________ (motivation),
so I can _____________________ (expected outcome).
```

Example:
```
When I'm shipping a complex backend feature with new patterns,
I want my AI assistant to follow our codebase conventions,
so I can avoid manual cleanup and protect code quality.
```

**Преимущество над personas:** focus на **context + motivation**, не на abstract demographic. Actionable для design.

### 5.6 Outcome-Driven Innovation (Ulwick)

Более quantitative:
- Job decompose в **desired outcomes** (50–150 outcomes per job)
- Survey juзеров: важность × удовлетворённость outcome
- Find «underserved» outcomes (high importance, low satisfaction) — opportunities

Серьёзный enterprise method, время-затратный.

---

## 6. Personas vs JTBD — comparison

| Аспект | Personas | JTBD |
|--------|----------|------|
| Focus | Кто (people) | Что (job) |
| Output | Character profile | Job statements / stories |
| Stable | Меняется при изменении users | Job stable, solutions меняются |
| Demographic | Часто включает | Намеренно исключает |
| Empathy support | Strong | Weaker (более абстрактно) |
| Innovation insight | Слабо | Strong (находит underserved jobs) |
| Stakeholder buy-in | Easier (recognizable) | Harder (requires education) |
| For UX research | Workable | Strong fit |
| For product strategy | Limited | Strong fit |

### 6.1 Когда personas

- Design empathy в команде
- Visual content (marketing materials)
- Scenarios / storyboards
- Workshops с non-research stakeholders

### 6.2 Когда JTBD

- Product strategy / roadmap prioritization
- Innovation / new product
- Competitive analysis (real competitors = всё, что нанимают на тот же job)
- Pricing / packaging decisions
- Switch behavior research (forces of progress)

### 6.3 Combined approach (рекомендуется senior)

```
┌─────────────────────────┐         ┌──────────────────────────┐
│    JTBD как foundation   │ ──────► │  3–5 lightweight personas │
│    (jobs, contexts,      │         │  как design heuristic    │
│     forces of progress)  │         │  (one persona per Job)   │
└─────────────────────────┘         └──────────────────────────┘
```

JTBD драйвит strategy. Persona — convenience artifact для design empathy. Не наоборот.

---

## 7. Forces of Progress (Switch Interview, JTBD)

JTBD-методология interview, focused на **moment of switch** (when/why user changed product/behavior).

### 7.1 4 forces

```
                    PUSH                          PULL
              (от текущего)                  (к новому)
                    ↓                              ↓
         ┌──────────────────────┐    ┌──────────────────────┐
         │  Frustrations с      │    │  Attraction к новому │
         │  current solution    │    │  solution             │
         └──────────────────────┘    └──────────────────────┘

         ┌──────────────────────┐    ┌──────────────────────┐
         │  Anxiety про новое   │    │  Habit & inertia     │
         │  (риск, learning)    │    │  (зачем менять)      │
         └──────────────────────┘    └──────────────────────┘
                    ↑                              ↑
                ANXIETY                       INERTIA
```

Switch happens когда **PUSH + PULL > ANXIETY + INERTIA**.

### 7.2 Switch Interview structure

«Расскажите про последний раз, когда вы сменили tool / process. Что было до? Что подтолкнуло искать новое? Что выбрали? Что почти остановило?»

Output: понимание actual decision criteria, не post-rationalized reasons.

### 7.3 Example output для AI coding tool

```
PUSH:    Cursor стало slow при больших codebases (frustration)
PULL:    Claude Code понимает project structure лучше (attraction)
ANXIETY: Новый workflow, нужно learning (CLI, settings)
INERTIA: $20/мес уже плачу за Cursor

DECISION: Switched к Claude Code, потому что PUSH+PULL >
          ANXIETY+INERTIA когда Cursor breakdown стал weekly.
```

Insight для product: убрать ANXIETY (good onboarding) + reduce INERTIA (migration tooling) = больше switches.

---

## 8. Practical: build personas / JTBD за 1 день

### 8.1 Lean process (после 5–8 интервью)

```
Hour 1–2:  Re-watch / re-read transcripts, highlight quotes
Hour 3–4:  Affinity map в FigJam — group by behaviour patterns
Hour 5:    Identify 3–5 distinct behavioural clusters
Hour 6:    For each cluster:
             - Write 1 Job Story
             - Sketch lightweight persona (no demographics, only:
               role, top 3 goals, top 3 frustrations, key tools)
Hour 7–8:  Review с команды, share, iterate
```

### 8.2 Template для writing

Persona (lean):
```
Name (role-based): «Migration-Forced Backend Lead»

Primary Job (JTBD):
When migrating a legacy service to new architecture,
I want clear visibility into AI's reasoning,
so I can verify before merging.

Top Goals:
1. Ship migration без breaking production
2. Document reasoning для team review
3. Avoid AI rabbit holes

Top Frustrations:
1. Long-running AI sessions с unclear progress
2. AI suggesting deprecated patterns
3. No way to checkpoint mid-task

Tools: Claude Code, GitHub PR, internal review docs

Validates with: 5 interviews ✓ (M3 2026 cycle)
```

### 8.3 Где жить

- Notion / Confluence page (single source of truth)
- Linked в каждом design brief
- Refresh ежегодно (или при significant product/market change)

---

## 9. Persona pitfalls и debunking

### 9.1 Pitfall: «Nielsen 5 personas, end of story»

5 — не magic number. Может быть 2 (focused product) или 7 (multi-segment platform). Drives by behaviour clusters, не by «нужно красивых персонажей сделать».

### 9.2 Pitfall: «Стейкхолдер хочет имя/фото»

Сделай — но не обязательно «Sergey» с photo. Можно «The Skeptical Migrator» или «The Cost-Conscious Solo Dev» — descriptive label сильнее имени.

### 9.3 Pitfall: «Sub-personas: Senior Sergey, Junior Sergey»

Если различие — поведенческое (skill, engagement), это **persona spectrum**, а не два persona. Сделай ось.

### 9.4 Pitfall: «Personas не используются в design»

Если за 3 месяца ни в одном design brief / decision not cited — выкинь. Бесполезный artifact.

### 9.5 Pitfall: «Frozen personas»

Сделанные раз и забытые на 5 лет. Refresh по графику (annual minimum).

---

## 10. Examples от настоящих компаний

### 10.1 Mailchimp engagement personas (2014)

Описывали emotional relation к product (not demographics). Caused mind-shift в industry.

### 10.2 Spotify Streaming Personas

Focus на listening behavior (commute / workout / focus). Drive feature design (Daily Mixes, Workout Playlists).

### 10.3 Microsoft Inclusive Design Toolkit (Persona Spectrum)

Permanent / Temporary / Situational disabilities на одном спектре. Прокачивает inclusive thinking.

### 10.4 Intercom JTBD (с 2017)

Полностью отказались от personas, перешли на JTBD. Public кейс: «How we use Jobs-to-be-Done at Intercom». Хороший reference.

### 10.5 Basecamp anti-personas

Jason Fried/DHH публично критикуют personas. Используют themselves + intuition + customer interviews. Каунтер-modelp для small teams.

---

## 11. Red flags / частые ошибки

1. **Demographic-only personas** — главный anti-pattern, см. секцию 3
2. **Personas без research** (frozen as ground truth) — proto должна validate
3. **Слишком много personas** (>5) — операционно неуправляемо
4. **Стереотипы (gender, age, ethnicity)** в фото/описании — bias amplifier
5. **JTBD как trendy reskin персоны** — «When Sergey wants...» — не Job Story
6. **Personas не обновляются** — 5-летняя persona = misleading
7. **No design implication test** — persona meaningless если не меняет decision
8. **JTBD без context** — generic «get task done» = бесполезно
9. **Только functional job** — emotional + social tоже есть
10. **Switch interview как сurrent-state interview** — пропускаешь moment of progress
11. **Personas/JTBD как deliverable, не tool** — focus на perfection format vs use
12. **Sub-personas explosion** — лучше spectrum
13. **AI-сгенерированные personas без research** (2026 проблема) — выглядят real, не actionable
14. **Игнорировать non-users** — JTBD focus на switchers и hire-decision moments

---

## 12. AI-generated personas (предупреждение 2026)

С распространением Claude/ChatGPT часто soblazn:
- «Сгенерируй 5 personas для my product»
- Output выглядит профессионально

Reality:
- AI генерит **plausible average** — clichés industry
- Никаких real insights, real frustrations, real jobs
- Stakeholder поверит → wrong design decisions
- Validates nothing

Use AI **только** для:
- Synthesis after real interviews (faster theming)
- Suggesting questions для interview guide
- Drafting persona document **из** real research data

**НЕ** для замены research.

---

## 13. Further reading

### Книги
- **Alan Cooper — *The Inmates Are Running the Asylum*** (1999, ISBN 978-0672326141) — оригинальные personas.
- **Alan Cooper, Robert Reimann — *About Face: The Essentials of Interaction Design*** (4th ed, 2014, ISBN 978-1118766576) — Goal-Directed Design + personas в depth.
- **Clayton Christensen — *Competing Against Luck*** (2016, ISBN 978-0062435613) — JTBD bible.
- **Anthony Ulwick — *Jobs to Be Done: Theory to Practice*** (2016, ISBN 978-0990576747) — Outcome-Driven Innovation.
- **Alan Klement — *When Coffee and Kale Compete*** (2016, free PDF online) — Job Story format.
- **Indi Young — *Mental Models*** (2008, Rosenfeld, ISBN 978-1933820064) — alternative to personas.

### Статьи
- [NN/g — *Personas Make Users Memorable for Product Team Members*](https://www.nngroup.com/articles/persona/) — overview.
- [NN/g — *Why Personas Fail*](https://www.nngroup.com/articles/why-personas-fail/) — critical look.
- [NN/g — *Jobs-to-Be-Done: 4 Real-World Examples*](https://www.nngroup.com/articles/jobs-to-be-done-examples/).
- [Intercom — *How we use Jobs-to-be-Done at Intercom*](https://www.intercom.com/blog/jobs-to-be-done-applied/) — practical case.
- [Christensen Institute — *JTBD overview*](https://www.christenseninstitute.org/theory/jobs-to-be-done/) — theory home.
- [Smashing Magazine — *Putting Personas to Work in UX Design*](https://www.smashingmagazine.com/2014/08/a-closer-look-at-personas-part-1/).
- [A List Apart — *Personas: Putting the Focus Back on the User*](https://alistapart.com/article/the-personality-layer/).
- [Microsoft Inclusive Design Toolkit](https://www.microsoft.com/design/inclusive/) — Persona Spectrum source.

### Видео / podcasts
- [Clayton Christensen — Milkshake Job (Harvard talk on YouTube)](https://www.youtube.com/watch?v=Stc0beAxavY) — classic intro.
- [JTBD Radio podcast](https://jtbd.info/podcast) — Bob Moesta interviews.
- [Mind the Product — JTBD videos](https://www.mindtheproduct.com/) — practical talks.

---

## Cross-references

- [`02_user_interviews.md`](02_user_interviews.md) — source data для persona/JTBD
- [`04_journey_mapping.md`](04_journey_mapping.md) — visual continuation (journey per persona/job)
- [`01_methods_overview.md`](01_methods_overview.md) — где personas/JTBD в research process
- [`../01_foundation/02_design_thinking_frameworks.md`](../01_foundation/02_design_thinking_frameworks.md) — Define-фаза
- [`../01_foundation/04_user_psychology.md`](../01_foundation/04_user_psychology.md) — biases в persona-building
- [`../03_ux_design/01_information_architecture.md`](../03_ux_design/01_information_architecture.md) — IA driven by user mental models
- [`../06_accessibility/04_inclusive_design.md`](../06_accessibility/04_inclusive_design.md) — Persona Spectrum (Microsoft)

---

## Changelog

- **2026-04-20** — initial. Personas history + types + anatomy, JTBD with Job Stories + ODI, Forces of Progress, combined approach, AI-generated personas warning (2026).
