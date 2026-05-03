# 01 — UX Research: обзор методов, когда какой выбирать

## TL;DR

UX research — это система методов, отвечающая на разные вопросы: **что** делают (behavioral) vs **что говорят** (attitudinal), **сколько** (quant) vs **почему** (qual), **что есть** (descriptive) vs **что делать** (generative) vs **работает ли** (evaluative). Канонический фреймворк — Christian Rohrer's Landscape (2014, NN/g) — 2D-карта 20+ методов. Практическое правило: метод выбирается по фазе проекта (discovery/define/test/measure) и бюджету. Самые частые ошибки — survey вместо interview когда нужно «почему», лабораторное тестирование когда хватит guerrilla, A/B-тест без сформулированной гипотезы. Для middle: владеть 6–8 методами свободно. Для senior: знать когда не делать research.

---

## 1. Зачем research дизайнеру

Без research дизайнер строит на:
- Своих assumptions (биасы, см. `../01_foundation/user_psychology.md`)
- Stakeholder requests («сделай как у Apple»)
- Best practices без контекста
- HiPPO (Highest Paid Person's Opinion)

С research:
- Решения evidence-based (защищаемы)
- Mental models юзера известны (см. `../01_foundation/user_psychology.md`)
- Edge cases выявлены до launch
- ROI измеряем

Research **не** заменяет craft — это input для craft. Senior дизайнер делает оба.

---

## 2. Christian Rohrer's Landscape (NN/g, 2014, актуально 2026)

Канонический 2D-фреймворк методов:

```
                       ATTITUDINAL (что говорят)
                              ▲
                              │
              ┌───────────────┼───────────────┐
              │               │               │
              │  Surveys      │  Interviews   │
              │  Card sorting │  Focus groups │
              │  Concept test │  Diary studies│
              │               │               │
   QUANT ─────┼───────────────┼───────────────┼───── QUAL
   (сколько)  │               │               │  (почему)
              │  Analytics    │  Usability    │
              │  A/B testing  │  Field study  │
              │  Click tests  │  Eyetracking  │
              │  Tree testing │  Contextual   │
              │               │  inquiry      │
              └───────────────┼───────────────┘
                              │
                              ▼
                       BEHAVIORAL (что делают)
```

**Дополнительные оси:**
- **Generative** (что новое создать) vs **Evaluative** (работает ли?)
- **Context of use:** natural / scripted / no use / hybrid

### 2.1 Расширенная таблица 20 методов

| Метод | Quant/Qual | Att/Beh | Gen/Eval | Cost | Sample |
|-------|-----------|---------|----------|------|--------|
| User interview | Qual | Att+Beh | Both | $-$$ | 5–8 |
| Field study / contextual inquiry | Qual | Beh | Gen | $$$ | 3–6 |
| Diary study | Qual+Quant | Beh+Att | Both | $$ | 8–15 |
| Survey | Quant | Att | Both | $ | 100+ |
| Card sorting | Quant+Qual | Att | Gen | $ | 15–30 |
| Tree testing | Quant | Beh | Eval | $ | 50+ |
| First-click test | Quant | Beh | Eval | $ | 30+ |
| Usability test (moderated) | Qual | Beh | Eval | $$ | 5–8 |
| Usability test (unmoderated) | Quant+Qual | Beh | Eval | $ | 30+ |
| Guerrilla test | Qual | Beh | Eval | $ | 5–10 |
| 5-second test | Quant+Qual | Att | Eval | $ | 30+ |
| Eye-tracking | Quant | Beh | Eval | $$$$ | 10–20 |
| Heatmaps (Hotjar) | Quant | Beh | Eval | $$ | 1k+ events |
| Session replay | Qual | Beh | Eval | $$ | 50+ sessions |
| A/B test | Quant | Beh | Eval | $ | 1k+ users |
| Multivariate test | Quant | Beh | Eval | $$ | 10k+ |
| Analytics review | Quant | Beh | Eval | $ | all users |
| Concept test | Qual+Quant | Att | Both | $$ | 8–30 |
| Preference test | Quant | Att | Eval | $ | 30+ |
| TruIntent / SUS / SEQ | Quant | Att | Eval | $ | 30+ |

---

## 3. Quant vs Qual — разница

### 3.1 Quantitative

- **Что отвечает:** «сколько», «как часто», «насколько», «является ли разница statistically significant»
- **Sample:** большой (30+ для preference, 100+ для survey, 1000+ для A/B)
- **Output:** numbers, percentages, statistical confidence
- **Methods:** surveys, A/B tests, analytics, tree testing, click tests
- **Когда:** когда уже знаешь **что** спросить, нужен measurement

### 3.2 Qualitative

- **Что отвечает:** «почему», «как», «что чувствует», «что мешает»
- **Sample:** малый (5–15)
- **Output:** insights, themes, mental models, quotes
- **Methods:** interviews, usability tests, ethnography, diary
- **Когда:** не знаешь, что важно — нужен discovery

### 3.3 Когда какой

```
Не знаю что → QUAL → знаю что → QUANT
discovery       definition       validation
                                  ↓
                                 А что нашёл? → новый QUAL
                                                    cycle
```

Senior миксует: usability test (qual) + post-test SUS (quant) = и behaviour и score.

---

## 4. Attitudinal vs Behavioral

### 4.1 Attitudinal — что **говорят**

Survey, interview, focus group. Юзер рассказывает что думает, помнит, предпочитает.

**Bias risk высокий:**
- Recall bias (плохо помнит)
- Social desirability (отвечает «как надо»)
- Rationalization (придумывает причины пост-фактум)

### 4.2 Behavioral — что **делают**

Analytics, usability test, eye-tracking, A/B. Наблюдаешь real action.

**Bias risk ниже** но не ноль (Hawthorne effect — знание о наблюдении меняет behaviour).

### 4.3 Правило senior'а: **поведение > мнение**

Юзер на интервью: «Я выбрал бы premium план». В реальном trial: 87% выбирают free.

Mix: comnine attitudinal data (мотивация) + behavioural data (реальный выбор) для full picture.

---

## 5. Generative vs Evaluative

### 5.1 Generative

Цель: **создать** новое (понимание, концепт, фича).

Когда: discovery phase, до того как знаешь решение.

Methods: interviews, ethnography, diary, JTBD interviews, card sorting.

### 5.2 Evaluative

Цель: **проверить** существующее (концепт, прототип, продакшн).

Когда: define/test/measure phase.

Methods: usability test, A/B, tree testing, SUS.

### 5.3 Anti-pattern

«Я провёл интервью чтобы валидировать прототип» — это не generative и не правильный evaluative. Для валидации нужен usability test с **task**, не open question.

---

## 6. Метод по фазе проекта

### 6.1 Discovery phase (Double Diamond — Discover)

**Цель:** понять users, problem space.

| Метод | Когда |
|-------|-------|
| User interviews | Базовый, всегда нужно (5–8) |
| Field study / contextual inquiry | Если context ключевой (B2B, healthcare) |
| Diary studies | Если поведение растянуто во времени |
| Survey (qual-leaning) | Если нужен большой sample для prioritization |
| Analytics review | Если есть existing product |
| Competitive audit | Always cheap, всегда полезно |
| **UX benchmarking (Baymard-style)** | Если vertical уже исследован: e-commerce, travel, telco. Покупаешь reference (см. ниже) |

### 6.2 Define phase (Double Diamond — Define)

**Цель:** structure findings, set hypothesis.

| Метод | Когда |
|-------|-------|
| Affinity mapping | Synthesis interviews |
| JTBD synthesis | Если используешь JTBD framework |
| Card sorting | Information architecture |
| Tree testing | Validation IA hypothesis |
| Persona/JTBD docs | Output, не метод |

### 6.3 Develop phase

**Цель:** ideation + early testing.

| Метод | Когда |
|-------|-------|
| 5-second test | Hero clarity check |
| Preference test | A vs B vs C concept |
| Concept testing (interview) | Deep on каждом концепте |
| Guerrilla test | Quick feedback на sketches |

### 6.4 Deliver / Test phase

**Цель:** validate solution before/after launch.

| Метод | Когда |
|-------|-------|
| Usability test (moderated) | 5–8, нужно понять «почему» |
| Usability test (unmoderated, Maze) | 30+, нужно validate paths quantitatively |
| Tree testing | IA changes |
| First-click test | Specific decisions |
| A/B test | Production traffic, нужна statistical significance |
| Beta program | Real-world usage |

### 6.5 Measure phase (post-launch)

**Цель:** understand actual impact.

| Метод | Когда |
|-------|-------|
| Analytics (GA, Mixpanel, Amplitude) | Funnel analysis, retention |
| Session replay (Hotjar, FullStory) | Где люди застревают |
| NPS / CSAT / SUS | Attitudinal benchmark |
| Support ticket analysis | Bottom-up issue discovery |
| Continuous usability testing | Quarterly check |

---

## 7. Sample size — реальность vs Nielsen 5

Знаменитое правило **Nielsen «5 users find 80% of issues»** (1993, math.) — справедливо для **усреднённого** usability test однородной группы.

### 7.1 Когда хватает 5

- Moderated usability test, single user segment
- Iteration на prototype (test → fix → test)
- Discovery interviews для тематических insights

### 7.2 Когда нужно больше 5

| Сценарий | Sample |
|----------|--------|
| Несколько persona/segments | 5 на segment |
| Quant data из usability (success rate, SUS) | 20–30 |
| A/B test на conversion | 1k+ per variant (зависит от baseline) |
| Survey с general population | 100+ для exploratory, 400+ для regression |
| Card sort quantitative analysis | 15–30 |
| Tree testing с confidence | 50+ |
| Preference test | 30+ |

### 7.3 Reality check

- 5 users — **минимум**, не идеал
- Senior research team в продуктовой компании: 8–15 на типичную usability evaluation
- В big tech (Google, Meta) — много больше за счёт unmoderated platforms

**Source:** [NN/g — Why You Only Need to Test with 5 Users](https://www.nngroup.com/articles/why-you-only-need-to-test-with-5-users/) (есть caveat секция читай!)

---

## 8. Бюджет vs качество

### 8.1 Cost-quality matrix

```
              HIGH BUDGET ($50k+)
                     │
        Field study  │  Eye-tracking lab
        Diary 6 weeks│  In-home ethnography
                     │
   ─── HIGH QUAL ────┼──── HIGH QUANT ───
                     │
        5-user       │  Maze unmoderated
        moderated    │  A/B production
        Guerrilla    │  Survey panel
                     │
              LOW BUDGET ($0–2k)
```

### 8.2 Минимум для продуктовой команды

Без бюджета вообще:
- 5 guerrilla interviews ($0, локально или через сеть)
- Tree testing free tier (Optimal Workshop, 1 study)
- 5-second test через Maze free tier
- Analytics уже есть

С минимальным бюджетом ($200–500/мес):
- Maze Starter $99/мес — unmoderated tests
- Tally / Typeform free — surveys
- Calendly + $25 incentives × 5 users = $125 на интервью
- Hotjar free tier — heatmaps

Профи бюджет ($1k+/мес):
- Dovetail $89/user/мес — research repository
- User Interviews / Respondent.io $25–100 per recruit
- UserTesting / Lookback $400+/мес
- Maze Team $99–399/мес
- Mixpanel / Amplitude paid tier

---

## 9. Когда research **не** делать

Не каждая задача требует research. Senior знает:

- **Известная боль** уже подтверждена прошлым research → сразу design
- **Crisis fix** (бага production) → fix first, research after
- **Strict compliance** (legal, accessibility WCAG) → правила известны
- **Trivial UI** (button color iteration) → A/B без интервью
- **Contractual feature** (заказчик заказал) → собрать requirements, не «нужно ли»
- **Команда в roach motel** (months research, no ship) → break, ship, learn from production

Антипаттерн: **research as procrastination**. «Сделаем 3 месяца interviews» когда уже всё известно.

---

## 10. Research vs Discovery vs Validation

Разная семантика:

- **Research** — generative, понимание users
- **Discovery** — фаза в process, может включать research или нет
- **Validation** — evaluative, проверка решения
- **Continuous discovery** (Teresa Torres) — еженедельные mini-interviews + опыты

### 10.1 Continuous Discovery (must-know для middle+)

Tресinkrement рерeresa Torres подход (книга *Continuous Discovery Habits*, 2021):
- 1+ user contact в неделю на дизайнера/PM
- Opportunity Solution Tree фреймворк
- Assumption mapping → testing
- Альтернатива «big quarterly research project»

Современный standard в продуктовых командах. См. `02_user_interviews.md` и `04_journey_mapping.md`.

---

### 10.2 UX Benchmarking как самостоятельный method

Не указан в Rohrer 2014 landscape, но в 2026 — отдельная категория. Особенно актуально для verticals где уже сделан heavy industry research:

| Vertical | Reference benchmark | Что даёт |
|---|---|---|
| **E-commerce / checkout / search / filter** | Baymard Institute (788 guidelines, 327 sites benchmarked) | Compliance checklist + benchmark scores |
| **Travel / accommodations** | Baymard Travel Accommodations (290+ guidelines, 11 sites) | Travel-specific patterns |
| **Telco** | Baymard Telco (16 carriers US/UK) | Plan selectors, account flows |
| **General UX heuristics** | NN/g 10 Heuristics + WEBcredible | Generalist scorecard |
| **Accessibility** | WCAG 2.1 AA + EAA + Section 508 | Compliance checklist |
| **Mobile native** | Apple HIG + Material 3 review | Platform compliance |

**Когда benchmarking вместо своего research:**
- ✓ Vertical уже исследован extensive — переизобретать дорого
- ✓ Перед launch — quick compliance scan
- ✓ Competitive analysis — compare с industry leaders
- ✓ Budget tight — reading $129/мо Baymard cheaper чем $5k+ moderated study
- ✗ Unique product — нет reference benchmark
- ✗ Discovery phase — benchmark отвечает «как делать», не «что нужно делать»

**Workflow:**
1. **Audit** existing product против benchmark (Baymard UX-Ray, manual review WCAG, or Maze tree-test).
2. **Identify** gaps по severity × frequency.
3. **Prioritize** quick wins (low cost, high severity).
4. **Re-test** через 4-8 недель после fixes.
5. **Re-benchmark** quarterly.

См. [`baymard_institute_2026.md`](baymard_institute_2026.md) для глубокого guide по Baymard benchmarking workflow.

---

## 11. Tools landscape (2026)

| Категория | Tools |
|-----------|-------|
| Recruitment | User Interviews, Respondent.io, Userlytics, internal panel |
| Interview tools | Zoom, Google Meet (recording), Calendly |
| Survey | Typeform, Tally, Google Forms, SurveyMonkey, Maze surveys |
| Card sort / Tree test | Optimal Workshop, Maze, UXtweak |
| Unmoderated usability | Maze, UserTesting Lite, Lyssna (бывш. UsabilityHub) |
| Moderated usability | Lookback, UserTesting, Userlytics |
| Heatmaps + session replay | Hotjar, LogRocket, FullStory, Microsoft Clarity (free) |
| Analytics | GA4, Mixpanel, Amplitude, PostHog |
| Research repo | Dovetail, Notably, Condens, EnjoyHQ |
| AI synthesis (2026) | Dovetail AI, Notably AI, Claude Projects with research data |
| A/B testing | Optimizely, VWO, GrowthBook, PostHog, Statsig |

Подробнее: `../07_design_tools/research_tools.md`.

---

## 12. Red flags / частые ошибки

1. **Survey когда нужно interview** — survey даёт what, не why
2. **Interview как validation** — нет, для validation нужны tasks (usability)
3. **Leading questions** — «нравится ли вам наш дизайн?»
4. **Sample = team / friends** — фатальный bias
5. **n=1 = data** — нет, anecdote
6. **A/B без гипотезы** — найдёшь significance в noise
7. **Research as procrastination** — months interviews, no decision
8. **Игнорировать Hawthorne effect** — observer изменяет behavior
9. **Не записывать сессии** — потерял 80% insight
10. **Research repository = google drive folder** — disorganized = бесполезен через 6 мес
11. **Confirmation bias на findings** — «мы знали что юзерам не понравится»
12. **Quantitative значит objective** — нет, всё ещё нужны hypotheses, sample selection
13. **Игнорировать quant в pursuit of qual** — analytics доступны бесплатно
14. **Не следить за impact post-launch** — research ≠ только pre-launch

---

## 13. Practical 30-минутный intake (как middle решает что делать)

```
Decision tree:

Q1. Известна проблема?
  - Да → Q2
  - Нет → Discovery interviews (5–8) + competitive audit

Q2. Есть прототип / решение?
  - Нет → Concept test или ideation workshop
  - Да → Q3

Q3. Цель — quant validation или qual understanding?
  - Quant («сколько работает») → Unmoderated (Maze 30+) или A/B
  - Qual («почему не работает») → Moderated usability (5–8)

Q4. Time budget?
  - <1 неделя → Guerrilla или Maze unmoderated
  - 1–3 недели → Moderated usability + sub-survey
  - 1+ месяц → Можно полный mix methods
```

---

## 14. Further reading

### Книги
- **Erika Hall — *Just Enough Research*** (2nd ed, 2019, A Book Apart, ISBN 978-1937557102) — must-read для practitioner.
- **Steve Portigal — *Interviewing Users*** (2nd ed, 2023, ISBN 978-1959029786) — baseline для interview craft.
- **Teresa Torres — *Continuous Discovery Habits*** (2021, ISBN 978-1736633304) — continuous research model.
- **Tomer Sharon — *Validating Product Ideas*** (2016, Rosenfeld, ISBN 978-1933820101) — comprehensive method guide.
- **Mike Kuniavsky — *Observing the User Experience*** (2nd ed, 2012, ISBN 978-0123848697) — практический справочник.

### Статьи
- [NN/g — When to Use Which User-Experience Research Methods (Rohrer 2014, обновл. 2022)](https://www.nngroup.com/articles/which-ux-research-methods/) — landscape methods.
- [NN/g — Why You Only Need to Test with 5 Users](https://www.nngroup.com/articles/why-you-only-need-to-test-with-5-users/) — оригинал + caveats.
- [NN/g — Quantitative vs. Qualitative Usability Testing](https://www.nngroup.com/articles/quant-vs-qual/) — четкое сравнение.
- [Smashing Magazine — *A Designer's Guide To Better Decisions*](https://www.smashingmagazine.com/2020/10/research-driven-design/) — research-driven design.
- [A List Apart — *A Roadmap for Better UX Research*](https://alistapart.com/article/research-roadmap/) — стратегия research operations.
- [Baymard — Research Methodology](https://baymard.com/research/methodology) — gold-standard для UX benchmarking как метода (Think-Aloud + benchmark + eye-tracking + quant).
- [Maze — *UX Research Methods: A Complete Guide*](https://maze.co/guides/ux-research/) — практический обзор.

### Курсы / podcasts
- [NN/g UX Research Specialty](https://www.nngroup.com/ux-certification/research-specialty/) — paid сертификация.
- [Rosenfeld — UX Research courses](https://rosenfeldmedia.com/products/) — Tomer Sharon, Erika Hall.
- [Awkward Silences podcast (User Interviews)](https://www.userinterviews.com/podcast) — practitioner interviews.

---

## Cross-references

- [`02_user_interviews.md`](02_user_interviews.md) — самый частый метод глубже
- [`03_personas_jtbd.md`](03_personas_jtbd.md) — output из research → personas/JTBD
- [`04_journey_mapping.md`](04_journey_mapping.md) — synthesis в visual format
- [`05_usability_testing.md`](05_usability_testing.md) — главный evaluative метод
- [`../01_foundation/design_thinking_frameworks.md`](../01_foundation/design_thinking_frameworks.md) — фазы, в которые встраивается research
- [`../01_foundation/user_psychology.md`](../01_foundation/user_psychology.md) — biases и в research, и в users
- [`../07_design_tools/research_tools.md`](../07_design_tools/research_tools.md) — стек tools
- [`baymard_institute_2026.md`](baymard_institute_2026.md) — UX benchmarking как метод (Baymard 788 guidelines, deep-dive)

---

## Changelog

- **2026-04-20** — initial. Rohrer's landscape, 20 методов, sample size, бюджеты, decision tree, continuous discovery, tools 2026.
- **2026-05-03** — добавлен Discovery row «UX benchmarking (Baymard-style)» в §6.1; добавлена новая §10.2 «UX Benchmarking как самостоятельный method» с таблицей verticals (e-commerce/travel/telco/a11y/mobile), workflow (audit → identify → prioritize → re-test → re-benchmark), когда вместо своего research. §14 Further reading + Cross-references дополнены ссылками на Baymard methodology + research-snapshot.
