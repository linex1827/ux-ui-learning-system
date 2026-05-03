# 01 — Кто такой UX/UI-дизайнер: роли, overlap, T-shape

## TL;DR

«UX/UI-дизайнер» — это не одна профессия, а 5 связанных ролей: UX Designer, UI Designer, Product Designer, Design Engineer, UX Researcher. В разных компаниях границы плавают: в стартапе один Product Designer тянет всё, в enterprise — узкая специализация. Бэкенд-инженеру с 10-летним опытом самый короткий путь — Product Designer или Design Engineer: код-фундамент даёт фору в системности, токенах, handoff и AI-pipeline. T-shaped — норма для middle, I-shaped (узкий специалист) — для senior+ в большой компании.

---

## 1. Карта ролей (что делает каждая)

```
              ┌──────────────────────────────────────────────────┐
              │           PRODUCT DESIGNER (full-stack)          │
              │  research → IA → flows → UI → prototype → handoff │
              └──────────────────────────────────────────────────┘
                          ▲                        ▲
                          │                        │
        ┌─────────────────┴────┐          ┌────────┴───────────────┐
        │   UX DESIGNER         │          │   UI DESIGNER          │
        │ flows, wireframes,    │          │ visual, type, color,   │
        │ IA, journey maps      │          │ components, hierarchy  │
        └───────────────────────┘          └────────────────────────┘
                ▲                                       ▲
                │                                       │
        ┌───────┴────────────┐                ┌─────────┴───────────┐
        │  UX RESEARCHER     │                │  DESIGN ENGINEER    │
        │ interviews, tests, │                │ React/Vue prod-code,│
        │ surveys, synthesis │                │ DS компоненты, MCP  │
        └────────────────────┘                └─────────────────────┘
```

### 1.1 UX Designer

Что делает: исследует пользователя, проектирует **процесс** (не экран), строит information architecture, user flows, wireframes, проводит usability-тесты.

Что **не** делает (в чистом виде): не доводит до pixel-perfect UI, не пишет код, не отвечает за брендинг.

Деливерабли: research-репорт, JTBD/personas, CJM/service blueprint, sitemap, lo-fi wireframes, прототип clickable, отчёт по тестированию.

Где встречается: enterprise, B2B-SaaS с большим функционалом, gov-tech, healthcare. В стартапе до 30 человек роли «чистый UX» обычно нет.

### 1.2 UI Designer

Что делает: визуальная часть — типографика, цвет, сетки, компоненты, иконки, состояния, motion. Работает по wireframes от UX или brief'у от PM.

Что **не** делает: не проводит research, редко отвечает за flows целиком.

Деливерабли: visual designs (hi-fi), компоненты в design system, иконки, иллюстрации, motion-спецификации.

Где встречается: agency, media, gaming, marketing-сайты, ранние стартапы где «нужно красиво». В современной продуктовой команде «чистый UI» вымирает — растворяется в Product Designer.

### 1.3 Product Designer

Что делает: всё из UX + UI + бизнес-контекст. Владеет фичей end-to-end: от discovery до handoff и измерения результата. Защищает решения перед PM, eng, leadership.

Деливерабли: всё перечисленное выше + product spec, success metrics, post-launch анализ.

Где встречается: 80% современных tech-компаний называют дизайнера именно так. Linear, Stripe, Figma, Notion, Vercel, Anthropic — все нанимают «product designers».

**Для бэкенд-дева это default-цель.** Системное мышление, понимание domain, способность спорить с PM на их языке — твои сильные стороны.

### 1.4 Design Engineer

Что делает: дизайн + продакшн-код. Пишет React/Vue/Svelte компоненты, работает с design tokens, поддерживает Storybook, делает prototype-as-production. Часто owner DS со стороны кода.

Деливерабли: production-ready компоненты, Storybook stories, token pipeline, дизайн-API (props/variants/slots).

Где встречается: Vercel, Linear, Stripe, Framer, Anthropic, Figma — везде где product design и frontend сильно переплетены. Раньше называли «UX Engineer».

**Самый прямой апгрейд для бэкенд-дева, у которого был frontend-опыт.** Roadmap-bridge: 2–4 недели на CSS/React (если ещё не) → 8–12 недель на foundation + UI craft → готов претендовать на Design Engineer middle.

### 1.5 UX Researcher

Что делает: только research — интервью, опросы, usability-тесты, синтез, research-repository. Часто PhD в HCI / cognitive science / antro.

Деливерабли: research-планы, скринеры, отчёты, insights library, синтезы для команды.

Где встречается: enterprise, big tech (Google, Meta, Microsoft), компании с research-командой 5+ человек. В 90% компаний research делает Product Designer сам.

---

## 2. Матрица overlap

Что реально пересекается между ролями (✓ = делает, ~ = делает иногда, — = не делает).

| Активность | UX | UI | Product | DesEng | Researcher |
|-----------|----|----|---------|--------|------------|
| User interviews | ✓ | — | ✓ | ~ | ✓ |
| Usability testing | ✓ | — | ✓ | ~ | ✓ |
| Survey design | ~ | — | ~ | — | ✓ |
| Personas / JTBD | ✓ | — | ✓ | — | ✓ |
| Journey maps | ✓ | — | ✓ | — | ✓ |
| Information architecture | ✓ | — | ✓ | ~ | — |
| User flows | ✓ | — | ✓ | ~ | — |
| Wireframes | ✓ | ~ | ✓ | ✓ | — |
| Hi-fi visual design | — | ✓ | ✓ | ✓ | — |
| Typography / color system | — | ✓ | ✓ | ✓ | — |
| Component design (Figma) | — | ✓ | ✓ | ✓ | — |
| Motion / interaction design | — | ✓ | ✓ | ✓ | — |
| Prototyping (Figma/Framer) | ~ | ✓ | ✓ | ✓ | — |
| Design tokens definition | — | ~ | ✓ | ✓ | — |
| Production code (React/Vue) | — | — | — | ✓ | — |
| Storybook stories | — | — | ~ | ✓ | — |
| Dev handoff / Dev Mode | — | ✓ | ✓ | ✓ | — |
| A/B test design | ~ | — | ✓ | ~ | ✓ |
| Analytics interpretation | ~ | — | ✓ | ~ | ✓ |
| Stakeholder presentation | ✓ | ~ | ✓ | ~ | ✓ |
| Roadmap влияние | ~ | — | ✓ | ~ | ~ |

Ключевой вывод: **Product Designer покрывает почти всё**. UI и UX в чистом виде — узкие специализации, исчезающие в продуктовых командах.

---

## 3. Кто в какой компании работает

```
┌─────────────────────────────────────────────────────────────┐
│  STARTUP (1–30 человек)                                      │
│  1 человек: Product Designer (всё)                           │
│  Иногда: + 1 contractor designer / Design Engineer          │
└─────────────────────────────────────────────────────────────┘
┌─────────────────────────────────────────────────────────────┐
│  SCALE-UP (30–200)                                           │
│  3–8 Product Designers + 1 Design System owner              │
│  Иногда: + 1 Researcher (если product-led growth)           │
└─────────────────────────────────────────────────────────────┘
┌─────────────────────────────────────────────────────────────┐
│  MID-SIZE TECH (200–1000)                                    │
│  10–30 Product Designers по командам                         │
│  + 2–4 Design Engineers (DS team)                            │
│  + 2–5 Researchers (research team)                           │
│  + 1 Design Manager / Lead per area                          │
└─────────────────────────────────────────────────────────────┘
┌─────────────────────────────────────────────────────────────┐
│  ENTERPRISE / BIG TECH (1000+)                               │
│  Десятки/сотни designers, узкая специализация                │
│  UX Designer / UI Designer / Visual Designer как отдельные  │
│  + Design Ops, Design Program Managers                      │
│  + Content Designers, Motion Designers                      │
│  + Specialized Researchers (quant, qual, foundational)      │
└─────────────────────────────────────────────────────────────┘
```

Практический совет бэкенд-деву: **не целься в роль, целься в продукт**. Linear ищет «product designer who codes», Stripe — «design engineer», Figma — оба. Read job description буквально, маппи свой опыт.

---

## 4. T-shaped designer

T-shape: **широкая горизонталь** базовых навыков + **глубокая вертикаль** в одной-двух областях.

```
       Foundation │ Research │ UX │ UI │ DS │ A11y │ Tools │ Process
       ─────────────────────────────────────────────────────────────
Width: знаешь основы по всем
                                        │
                                        ▼
                                ┌──────────────┐
                                │   DEPTH      │
                                │  (1–2 темы)  │
                                │              │
                                │  e.g. DS +   │
                                │  Design Eng  │
                                └──────────────┘
```

Варианты depth для бэкенд-дева (выбрать одну, не три):

1. **Design Engineer / DS specialist** — Figma Variables, Tokens Studio, Style Dictionary, Storybook, Code Connect, Figma MCP. Самый естественный путь.
2. **Data-heavy UX (dashboards / analytics)** — data viz, density, filters, large tables. Если бэкенд-опыт был в data-platform / analytics.
3. **B2B/SaaS Product Designer** — admin UI, settings, permissions, complex workflows. Если опыт был в enterprise / fintech.
4. **DevTools UX** — IDE, CLI UX, API design, docs UX. Если опыт в инфраструктуре / разработческих инструментах.

**Не depth для начала:** brand identity, motion, illustration, gaming UI, AR/VR — другие профессии, в которые приходят с design-background.

---

## 5. Шкала I-shape vs T-shape vs Pi-shape vs M-shape

| Форма | Кто это | Когда полезно |
|-------|---------|---------------|
| **I-shaped** | Один навык глубоко (только UI / только Research) | Senior+ в большой компании, узкая ниша |
| **T-shaped** | Широта + 1 deep | Middle/Senior в продуктовой команде |
| **Pi-shaped (π)** | Широта + 2 deep | Senior, переходящий к Lead, ИЛИ Design Engineer (UI + код) |
| **M-shaped** | Широта + 3+ deep | Solo-фрилансер, founder, head of design в маленькой компании |
| **Dash-shaped (—)** | Только широта, без depth | Junior; опасно после 3 лет — «generalist who knows nothing well» |

Backend-dev на старте — это **Dash-shape с компенсацией** (есть depth в системном коде). Цель за 12 месяцев — T-shape с depth в Design Engineering ИЛИ в Product Design B2B/dashboards.

---

## 6. Почему бэкенд-деву логичнее всего идти в Product Designer / Design Engineer

### 6.1 Что у тебя уже есть (преимущества)

- **Системное мышление** — компоненты, состояния, edge cases, scaling — это ровно то, что middle/senior дизайнер делает с DS.
- **Domain knowledge** — если 10 лет писал backend для fintech / e-commerce / SaaS, ты лучше многих junior-дизайнеров понимаешь, что делает продукт и его реальные ограничения.
- **Spec literacy** — читать API-спеку, понимать data shape, edge case в логике — то, на чём джун-дизайнер ломается.
- **Communication с инженерами** — половина senior-skill это «уговорить eng team, что нарисованное возможно/нужно». У тебя shared language.
- **Tool literacy** — Git, JSON, CLI, MCP — всё это часть современного дизайн-стека (Tokens Studio + Style Dictionary + Code Connect + Figma MCP). Не надо учить с нуля.
- **Стоимость time-to-implement** — понимаешь, во сколько обойдётся инженеру твой elaborate design. Меньше over-engineering от дизайнера.

### 6.2 Что придётся прокачать (gap)

- **Visual craft** — typography, color, spacing, hierarchy. Это не «вкус», это набор правил + насмотренность. 8–12 недель копирования лучших образцов.
- **Эмпатия → эмпатия в action** — научиться вести интервью без leading questions, без раннего judging. Backend-привычка «вот же правильное решение» здесь мешает.
- **Toleration of ambiguity** — у дизайн-задач нет «компилируется/не компилируется». Решение всегда «достаточно хорошо для контекста». Перестроиться сложно.
- **Visual feedback loop** — научиться смотреть на свой дизайн глазами пользователя, не глазами автора. Нужны crit-сессии каждые 2 недели.
- **Vocabulary** — «affordance», «signifier», «contrast ratio», «visual rhythm», «micro-interaction» — учится за 2 месяца, нужен для коммуникации.

### 6.3 Чего НЕ нужно бросать из бэкенд-инструментария

- Git — нужен для tokens repo
- IDE — Cursor/Claude Code + Figma MCP = senior workflow
- CLI — Style Dictionary, Storybook config
- React/Vue (если был) — не отвыкать
- SQL / analytics — для измерения дизайн-решений (см. `../11_practice_workflow/dev_handoff_qa.md`)

---

## 7. Карьерные траектории (3 реалистичных пути)

### 7.1 Путь A: Product Designer middle за 12 месяцев

```
M0–M3   Foundation (это roadmap), копирование 50 экранов в Figma,
        первый кейс (redesign существующего продукта)
M4–M6   2 серьёзных кейса в портфолио, первое реальное юзабилити-тестирование,
        Figma Variables + Auto Layout уверенно
M7–M9   Поиск работы parallel: contractor / part-time / open-source projects
M10–M12 Junior offer (если без contractor-experience) или Middle (если есть кейсы +
        bridging-роль типа Design Engineer)
```

### 7.2 Путь B: Design Engineer middle за 6–9 месяцев

```
M0–M2   UI craft (typography, color, spacing), Figma до уверенности,
        копирование 30 экранов
M3–M4   1 серьёзный кейс — production-grade компонент в open-source DS
        (Radix UI, shadcn, Park UI и т.д.) + Storybook
M5–M6   Tokens Studio + Style Dictionary, Code Connect, Figma MCP в IDE,
        кейс «дизайн+код единой PR»
M7–M9   Job hunt в компаниях с Design Engineer ролями (Vercel, Linear, Framer,
        Figma, Anthropic, Stripe, Linear, Replit)
```

Самый короткий путь, если был frontend в прошлом.

### 7.3 Путь C: Internal switch в текущей компании

```
M0–M3   Foundation + Figma. Берёшь side-quest на текущей работе:
        переделать internal tool / admin panel / docs UI
M4–M6   2-й side-quest. Open conversation с manager + design lead
        о возможном transition. Часто soft-transition через bridge-role
M7–M12  Bridge-role: «backend who designs» в той же команде, или formal switch
        в product team. Зарплата сохраняется, depth растёт быстро.
```

Самый низкорисковый путь по деньгам, но требует supportive manager и наличия дизайн-функции.

---

## 8. Деньги и спрос (апрель 2026, ориентир)

| Роль | Junior | Middle | Senior | Staff/Principal |
|------|--------|--------|--------|-----------------|
| UI Designer (US) | $70–95k | $95–130k | $130–170k | редко |
| UX Designer (US) | $80–110k | $110–150k | $150–200k | редко |
| Product Designer (US) | $90–130k | $130–180k | $180–250k | $250–400k |
| Design Engineer (US) | $100–140k | $140–190k | $190–270k | $280–450k |
| UX Researcher (US) | $85–115k | $115–160k | $160–220k | $220–350k |

В EU/UK ~30–50% ниже. В RU/CIS — глобальный remote оплачивается global rates минус ~25% за tax/legal.

**Спрос:** Product Designer и Design Engineer — самые востребованные. UI и UX в чистом виде сокращаются (compress в Product Designer). Researcher — стабильно нужен в enterprise, страдает в startups.

---

## 9. Red flags / частые ошибки

1. **Целиться в «UX/UI Designer» как одну роль** — это marketing-термин на джуниорских курсах. Внутри компании ролей нет такой.
2. **Думать «UX = wireframes, UI = Figma»** — UX это исследование+процесс, не deliverable.
3. **Решить «начну с UI потому что красиво, потом доберусь до UX»** — ловушка: visual без foundation = decoration, не дизайн. UI без понимания пользователя = pixel pushing.
4. **Игнорировать Design Engineer хотя есть код-фон** — это самый короткий и доходный путь, многие бэкенд-девы его обходят из-за слова «engineer» (думают «уйти от кода»).
5. **Пытаться T-shape с 3 deep сразу** — у тебя нет 5 лет на это. Один deep + жёсткая дисциплина 12 месяцев.
6. **«Я universal designer, могу всё»** — на собеседовании это читается как «я не senior нигде». Профайлируйся.
7. **Игнорировать research потому что «я инженер, мне про данные комфортно»** — ты комфортно с **количественными** данными, а UX research — преимущественно **качественные** интервью. Это новый skill.
8. **Не пробовать настоящих пользователей до месяца 6** — ловушка перфекциониста. Первое user-интервью — на 4-й неделе минимум.
9. **Начинать с «modern AI design tools»** до того как разобрался с Figma вручную — генеришь slop, не понимая что плохо.
10. **Считать «Product Designer» = «дизайнер всего»** — это «дизайнер end-to-end одной фичи», не «дизайнер всей компании».

---

## 10. Further reading

### Книги
- **Don Norman — *The Design of Everyday Things*** (revised 2013, ISBN 978-0465050659) — must-read о affordances, signifiers, mental models. Базовая словарная база.
- **Jeff Johnson — *Designing with the Mind in Mind*** (3rd ed, 2020, ISBN 978-0128182024) — психология восприятия для дизайнеров.
- **Steve Krug — *Don't Make Me Think, Revisited*** (2014, ISBN 978-0321965516) — манифест usability, читается за вечер.
- **Alla Kholmatova — *Design Systems*** (2017, Smashing Magazine, ISBN 978-3945749463) — для перехода в Design Engineering.

### Статьи / онлайн
- [Nielsen Norman Group — UX vs UI](https://www.nngroup.com/articles/definition-user-experience/) — каноничное определение от автора термина.
- [Brad Frost — *Frontend Designer*](https://bradfrost.com/blog/post/frontend-design/) — корневая статья о роли Design Engineer.
- [Vercel — *Design Engineering at Vercel*](https://vercel.com/blog/design-engineering-at-vercel) — описание роли в современной компании.
- [Linear — *How Linear builds product*](https://linear.app/blog/how-we-built-linear) — пример Product Designer + Design Engineer в действии.
- [UX Collective — *The disappearance of UX designers*](https://uxdesign.cc/) — серия статей о консолидации ролей в Product Designer.
- [IxDA — Interaction Design Foundation glossary](https://www.interaction-design.org/literature) — терминология ролей.

### Курсы
- [Google UX Design Certificate (Coursera)](https://www.coursera.org/professional-certificates/google-ux-design) — broad foundation, не глубоко но даёт картину.
- [Interaction Design Foundation — UX Designer career path](https://www.interaction-design.org/) — структурированный, $200/год.
- [Design Engineering Handbook (free, Vercel-style)](https://emilkowal.ski/) — Emil Kowalski, blog и mini-курсы.

---

## Cross-references

- [`02_design_thinking_frameworks.md`](02_design_thinking_frameworks.md) — процессы, в которых эти роли работают
- [`03_laws_of_ux.md`](03_laws_of_ux.md) — общая база, которую обязан знать каждый из ролей
- [`../00_ROADMAP_OVERVIEW.md`](../00_ROADMAP_OVERVIEW.md) — матрица seniority по этим ролям
- [`../13_career/seniority_career_path.md`](../13_career/seniority_career_path.md) — что меняется на каждом уровне
- [`../09_ai_design_tools/design_engineer_future.md`](../09_ai_design_tools/design_engineer_future.md) — будущее роли Design Engineer
- [`../07_design_tools/stack_by_seniority.md`](../07_design_tools/stack_by_seniority.md) — стек по ролям и уровням

---

## Changelog

- **2026-04-20** — initial. Карта 5 ролей, overlap-матрица, T-shape, 3 траектории для бэкенд-дева, salary benchmarks.
