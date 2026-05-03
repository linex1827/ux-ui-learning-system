# 02 — Design Thinking: фреймворки, когда что и почему backlash

## TL;DR

Design Thinking — зонтик подходов к решению ill-defined проблем через **итерации** discovery → definition → ideation → prototyping → testing. 4 канонических фреймворка: Double Diamond (Design Council UK), Stanford d.school 5-step (Empathize/Define/Ideate/Prototype/Test), IDEO HCD (Hear/Create/Deliver), Google Design Sprint (5 дней). Все — варианты одной идеи: расходись (divergent) → сходись (convergent), повтори. С 2023 идёт backlash: критика — слишком абстрактно, превращается в post-it театр, не доказывает ROI. На 2026 фреймворки используют как **скелет**, не как ритуал.

---

## 1. Зачем дизайнеру фреймворк процесса

Дизайн-задачи **wicked problems** — нет однозначного «правильного решения», requirements меняются по ходу, успех subjective. Без фреймворка типичные failure modes:

- Прыжок к решению до того как понял проблему («solutionism»)
- Один концепт, защищённый ego, а не данными
- Бесконечные итерации без критерия «достаточно»
- Stakeholders приходят с feedback в момент handoff
- Research случается «после launch» в виде analytics

Фреймворк даёт:
1. **Общий язык** для команды (PM, eng, design знают, на каком этапе)
2. **Контракт расхождение/схождение** — когда генерим, когда выбираем
3. **Чекпоинты** — где остановиться, не уходить дальше без ответа
4. **Артефакты** — что должно быть на каждом этапе

Фреймворк ≠ процесс. **Процесс — это твой реальный workflow, фреймворк — карта.** Senior комбинирует элементы из разных, не следует одному догматически.

---

## 2. Double Diamond (Design Council UK, 2005, обновлён 2019)

Самый используемый фреймворк в EU/UK product teams. Простой, объясним стейкхолдерам за 2 минуты.

```
       PROBLEM SPACE              │            SOLUTION SPACE
                                  │
   Discover     Define            │      Develop      Deliver
                                  │
       ◇            ▽             │         ◇             ▽
      / \          / \            │        / \           / \
     /   \        /   \           │       /   \         /   \
    /     \      /     \          │      /     \       /     \
   /  div  \    / conv  \         │     /  div  \     / conv  \
   ────────────────────────────────────────────────────────────►
   Research +   Synthesis,         Ideation,         Prototype,
   user        problem statement,  concept           test,
   interviews  insight             generation,       refine,
   ethnography frame the           workshops,        validate,
   secondary   "right" problem     options           ship
   research
```

### 4 фазы

| Фаза | Что делаешь | Артефакт | Длительность типично |
|------|-------------|----------|----------------------|
| **Discover** (divergent) | Интервью, observation, secondary research | research notes, raw insights | 1–4 недели |
| **Define** (convergent) | Synthesis, themes, JTBD, problem framing | Problem statement, opportunity map | 3–10 дней |
| **Develop** (divergent) | Ideation workshops, sketches, concepts | 5–20 концептов, варианты | 1–3 недели |
| **Deliver** (convergent) | Prototype → test → iterate → ship | Working solution, метрики успеха | 2–8 недель |

### Когда применять

- Новая фича / продукт где требования размыты
- Стартап pre-PMF
- Редизайн существующего продукта
- Процесс service-design (не только цифровой)

### Когда **не** применять

- Багфикс или micro-improvement
- Ясный спек, известная проблема, нужно «просто сделать»
- Дедлайн < 2 недели и нет дискавери
- Команда из 1 человека на коротком sprint

### Слабости

- Линейный визуально, рекурсивный реально — джуны путаются
- «Разрешает» месяцы Discover, превращается в analysis paralysis
- Не описывает governance (кто принимает решения)

---

## 3. Stanford d.school (Hasso Plattner Institute of Design)

Самый известный учебный фреймворк. Преподаётся в большинстве UX-курсов.

```
   ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌───────────┐  ┌──────┐
   │ EMPATHIZE│→ │  DEFINE  │→ │  IDEATE  │→ │ PROTOTYPE │→ │ TEST │
   │ (понять) │  │(сформ-ть)│  │(нагенер.)│  │(собрать)  │  │(пров)│
   └──────────┘  └──────────┘  └──────────┘  └───────────┘  └──────┘
        ▲           ▲            ▲             ▲              │
        │           │            │             │              │
        └───────────┴────────────┴─────────────┴──────────────┘
                    итерации между любыми этапами
```

### 5 этапов

1. **Empathize** — наблюдение, интервью, immersion. Цель — понять пользователя без пред-suppositions. Техника: shadow, contextual inquiry, AEIOU.
2. **Define** — synthesis эмпатии в actionable problem statement. Формат: «Persona X needs to do Y because of insight Z». Часто Point-of-View statements + How Might We questions.
3. **Ideate** — divergent generation. Brainstorming, Crazy 8s, SCAMPER, worst possible idea. Без критики.
4. **Prototype** — quick-and-dirty решения для проверки. Paper, lo-fi clickable, role-play, storyboard.
5. **Test** — пользователи трогают prototype. Observation > opinion. Iterate назад на любой этап.

### Когда применять

- Учебный сценарий, knowledge-transfer для команды
- Workshop на 1–5 дней
- Innovation lab / incubator формат
- Cross-functional brainstorm

### Слабости

- Линейность сильнее преподаётся, чем рекурсия
- Empathize ≠ user research — путаница приводит к faux-research
- Prototype-Test без четкой методологии теста = confirmation bias

### Критика 2023–2025 (важно)

Stanford сама публично призналась: упрощённая 5-step модель «уплощила» дизайн-thinking до cargo-cult. Многие компании купили post-it воркшопы вместо дисциплинированного процесса. См. [статью d.school от 2022 «Design Thinking: A Critical Conversation»](https://dschool.stanford.edu/).

---

## 4. IDEO HCD (Human-Centered Design)

Фреймворк IDEO для NGO / social impact, обобщён в *Field Guide to Human-Centered Design* (бесплатный PDF).

```
   ┌────────┐      ┌────────┐      ┌─────────┐
   │  HEAR  │ ───► │ CREATE │ ───► │ DELIVER │
   └────────┘      └────────┘      └─────────┘
   research        ideation +       implementation
   immersion       prototyping      + sustainability
   community       co-creation      + measurement
```

### 3 фазы

- **Hear** — глубокое immersive research, часто в community. Аналог Discover.
- **Create** — co-design с участниками, итерации концептов.
- **Deliver** — pilot, scaling, sustainability planning. Включает business model.

### Особенности

- Сильнее упор на **co-design** (с пользователем, не для него)
- Включает **deliver/scale/sustain** что игнорирует d.school
- Подходит для не-цифровых интерфейсов (services, programs, policy)

### Когда применять

- Social impact, NGO, gov-tech
- Health-tech с участием реальных пациентов
- B2B где customers активно участвуют в дизайне
- Internal tools где employees = users

---

## 5. Google Design Sprint (Jake Knapp, GV, 2016)

Сжатая 5-дневная версия дизайн-thinking. Книга *Sprint* (978-1501121746).

```
Mon: Map         Tue: Sketch       Wed: Decide        Thu: Prototype     Fri: Test
─────────        ─────────         ─────────          ──────────────     ─────────
Understand       Solo divergent    Storyboard         Build clickable    5 user
problem,         sketching,        winning concept    Figma prototype    interviews,
expert           Crazy 8s,         (heat-map vote,    (no code)          observe
interviews,      How Might We      straw poll,                           findings,
target map       solutions         supervote)                            decide ship
```

### 5 дней

| День | Цель | Активности |
|------|------|------------|
| Mon | Понять | Lightning talks от экспертов, target/HMW questions, long-term goal |
| Tue | Расходимся | Solo sketching (no group ideation), Crazy 8s, Solution sketches |
| Wed | Сходимся | Art museum, heat map, speed critique, supervote, storyboard |
| Thu | Прототип | Один человек делает clickable Figma за день. Команда готовит интервью |
| Fri | Тестируем | 5 user interviews по 60 мин, watch-and-learn, итоги |

### Когда применять

- Высокая uncertainty, нужно решение за неделю
- Pre-funding pitch needs validation
- Stuck team, нужен momentum
- Conflict между stakeholder visions — решение через user

### Когда **не** применять

- Регулярная работа над фичей (это не sprint модель Scrum)
- Команда меньше 4 человек или больше 7 (правило)
- Нет access к 5 реальным пользователям к пятнице
- Решение требует production-grade prototype

### Реальность

Большинство компаний используют **2-day sprint** или **discovery sprint** — модифицированную версию. Полный 5-day требует 5 людей × 5 дней + decider × 5 дней — это $25k+ в opportunity cost.

---

## 6. Сравнение фреймворков

| Критерий | Double Diamond | d.school 5-step | IDEO HCD | Google Sprint |
|----------|----------------|-----------------|----------|---------------|
| Длительность | недели–месяцы | гибкая | месяцы | 5 дней |
| Команда | 5–15 | 3–10 | 5–20 + community | 4–7 |
| Strength | clear divergent/convergent | learnable, viral | co-design, scaling | momentum, validation |
| Weakness | analysis paralysis | cargo-cult риск | сложен в tech-product | не для регулярной работы |
| Best fit | продуктовая команда | обучение, workshops | social impact, services | high-uncertainty pivots |
| ROI proof | средний | слабый | strong для NGO | сильный (5-day = clear output) |

---

## 7. Когда какой фреймворк (таблица решений)

| Контекст | Рекомендуемый |
|----------|---------------|
| Стартап, новый продукт, 0→1 | Double Diamond сжатый (2–4 недели) или Sprint |
| Established product, новая фича | Double Diamond (4–8 недель) |
| Backlog redesign | Develop+Deliver часть Double Diamond |
| Internal tool, известная боль | Sprint или сразу wireframes (skip discovery) |
| B2B enterprise, complex domain | Double Diamond + IDEO co-design |
| Gov-tech / public service | IDEO HCD |
| Innovation workshop с stakeholders | d.school 5-step |
| Training новых дизайнеров | d.school 5-step |
| Stuck team, decision paralysis | Google Sprint |

---

## 8. Backlash 2023–2025: критика Design Thinking

Самые важные критические голоса (читать обязательно для middle+):

### 8.1 Natasha Jen — *Design Thinking is Bullshit* (Pentagram, 2017)

Аргумент: фреймворк превратился в post-it ритуал, не даёт design quality. Реальный design — это craft + долгие итерации, не 5-day workshop.

### 8.2 Maggie Gram — *On Design Thinking* (n+1, 2019)

Аргумент: «эмпатия» как корпоративный продукт, IDEO монетизировала очевидное (UX research) под брендом «design thinking», размыла практику.

### 8.3 Jared Spool — *Design Thinking is for ... ?* (UIE, 2018+)

Аргумент: фреймворк хорош для onboarding не-дизайнеров (PM, CEO), не для самих дизайнеров. Дизайнер использовал empathy/ideation/test до того как термин появился.

### 8.4 Don Norman сам (2023+)

Норман, чей термин «human-centered design» лёг в основу — критикует, что DT стало **«faddish»** и недостаточно учитывает системы (climate, equity). Сейчас продвигает *Humanity-Centered Design*.

### 8.5 Practical takeaways от критики

- Не превращать DT в **театр post-it'ов** — реальный workshop = решение, а не activity
- **Empathy ≠ research** — не путать 1 интервью с user research
- **5-day sprint без follow-up = waste** — sprint — начало, не конец
- **DT не заменяет craft** — typography, color, code никуда не делись
- **Equity, sustainability, systems** — DT не учитывает long-term impact, нужен дополнительный слой
- **Доказывай ROI** — не «мы провели 3 sprint», а «sprint X привёл к фиче Y, метрика Z поднялась на N%»

---

## 9. Практический workflow на 2026 (что senior реально делает)

```
┌────────────────────────────────────────────────────────────────────┐
│ 1. INTAKE (1–3 дня)                                                 │
│    PM brief + business goal + рисочный assessment                   │
│    Decide: full Double Diamond? Sprint? Skip discovery?             │
├────────────────────────────────────────────────────────────────────┤
│ 2. DISCOVERY (если решено) (1–3 недели)                             │
│    5–8 user interviews + competitive analysis + analytics review    │
│    Synthesis: themes, JTBD, opportunity map                         │
├────────────────────────────────────────────────────────────────────┤
│ 3. DEFINE (3–7 дней)                                                │
│    Problem statement + How Might We questions                       │
│    Success metrics с PM/data team                                   │
│    Stakeholder alignment workshop                                   │
├────────────────────────────────────────────────────────────────────┤
│ 4. DEVELOP (1–3 недели)                                             │
│    Solo sketching + AI-assisted concepts (Stitch / Figma Make)      │
│    Internal critique + selection                                    │
│    1–3 концепта lo-fi для testing                                   │
├────────────────────────────────────────────────────────────────────┤
│ 5. PROTOTYPE + TEST (1–2 недели)                                    │
│    Mid-fi clickable, 5 unmoderated tests (Maze) + 3 moderated       │
│    Iterate на основе findings                                       │
├────────────────────────────────────────────────────────────────────┤
│ 6. HI-FI + HANDOFF (1–3 недели, parallel с eng)                     │
│    DS components, edge states, a11y, dev mode handoff               │
│    Eng pairing, design QA                                           │
├────────────────────────────────────────────────────────────────────┤
│ 7. SHIP + MEASURE (post-launch)                                     │
│    Analytics setup, success metrics tracking                        │
│    2–6 недель post-launch review, hypothesis validation             │
└────────────────────────────────────────────────────────────────────┘
```

Это **гибрид Double Diamond + Lean UX + Agile**. На любом этапе можно вернуться. Фазы могут схлопываться: для багфикса всё кроме 6+7 пропускается.

---

## 10. Анти-паттерны и red flags

1. **Фреймворк как религия** — «у нас Double Diamond, поэтому Discovery 4 недели обязательно». Контекст важнее.
2. **Empathize как user research** — 2 интервью с друзьями ≠ research. Если 1–2 интервью — называй honest «exploratory chat», не research.
3. **Ideate без constraints** — 100 идей без бизнес-/технических ограничений = бесполезно. Constraints на старте.
4. **Prototype высокой fidelity слишком рано** — pixel-perfect Figma тестируется на эстетику, не на usability.
5. **Test с 1 пользователем, делать выводы** — n=1 не data, это anecdote.
6. **Sprint без decider** — без человека с финальным голосом sprint распадается на discussions.
7. **Никогда не возвращаться** — увидел, что concept плох на test, продолжил «потому что мы уже в Develop».
8. **Игнорировать deliver** — после Figma «бросаем eng», не следим за impl и метриками.
9. **«Design Thinking workshop» как заменитель research** — workshop генерит гипотезы, не валидирует их.
10. **Не измерять impact** — не вернулся через 6 недель проверить, что фича сработала.

---

## 11. Further reading

### Книги
- **Tim Brown — *Change by Design*** (2009/2019, ISBN 978-0062856623) — основополагающая книга от CEO IDEO.
- **Jake Knapp — *Sprint*** (2016, ISBN 978-1501121746) — Google Design Sprint методология.
- **Don Norman — *The Design of Everyday Things*** (2013, ISBN 978-0465050659) — корни human-centered design.
- **Jeff Gothelf, Josh Seiden — *Lean UX*** (3rd ed, 2021, ISBN 978-1098116309) — practical Lean variant of design thinking.
- **Stanford d.school — *Design Thinking Bootleg*** (бесплатный PDF) — карточки методов для воркшопов.

### Статьи
- [Design Council — *Framework for Innovation* (Double Diamond 2019)](https://www.designcouncil.org.uk/our-resources/framework-for-innovation/) — обновлённая официальная версия.
- [IDEO — *Field Guide to Human-Centered Design*](https://www.designkit.org/resources/1) — бесплатный PDF, 192 страницы.
- [Nielsen Norman — *Design Thinking: Study Guide*](https://www.nngroup.com/articles/design-thinking-study-guide/) — каноничный summary.
- [Natasha Jen — *Design Thinking is Bullshit*](https://www.youtube.com/watch?v=_raleGrTdUg) — 99U talk, must-watch критика.
- [Don Norman — *The Future of Design*](https://jnd.org/the-future-of-design-when-you-come-to-a-fork-in-the-road-take-it/) — переход к humanity-centered.
- [Maggie Gram — *On Design Thinking* (n+1)](https://www.nplusonemag.com/issue-35/reviews/on-design-thinking/) — историческая критика.
- [Smashing Magazine — *Design Sprints*](https://www.smashingmagazine.com/category/design-sprints/) — практические примеры.

### Курсы / ресурсы
- [IDEO U — Design Thinking courses](https://www.ideou.com/) — авторские курсы от IDEO, $399+.
- [Coursera — Design Thinking for Innovation (UVA)](https://www.coursera.org/learn/uva-darden-design-thinking-innovation) — academic backing.
- [Interaction Design Foundation — Design Thinking](https://www.interaction-design.org/literature/topics/design-thinking) — обзор + кейсы.

---

## Cross-references

- [`01_what_is_uxui_designer.md`](01_what_is_uxui_designer.md) — кто эти фреймворки исполняет (роли)
- [`../02_ux_research/methods_overview.md`](../02_ux_research/methods_overview.md) — методы исследования внутри Discover/Empathize фазы
- [`../02_ux_research/journey_mapping.md`](../02_ux_research/journey_mapping.md) — основной артефакт Define-фазы
- [`../03_ux_design/wireframing_prototyping.md`](../03_ux_design/wireframing_prototyping.md) — Prototype-фаза tactically
- [`../11_practice_workflow/agile_scrum_for_designers.md`](../11_practice_workflow/agile_scrum_for_designers.md) — как DT уживается с Agile/Scrum
- [`../11_practice_workflow/daily_process.md`](../11_practice_workflow/daily_process.md) — как этап фреймворка ложится в недельный workflow

---

## Changelog

- **2026-04-20** — initial. 4 фреймворка, сравнение, гибридный workflow на 2026, backlash-критика, практические red flags.
