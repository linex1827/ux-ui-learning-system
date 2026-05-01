# 02 — User Flows: проектирование процесса задачи

## TL;DR

User flow — визуализация пути пользователя к цели через состояния системы. Четыре жанра: user flow (high-level, многоканальный), task flow (один линейный путь), screen flow (привязан к экранам), wireflow (screen flow + wireframes). Notation минимальна: start/end (oval), action (rect), decision (rhombus), system response (parallelogram). Из JTBD выводишь happy path → дорисовываешь edge cases → состояния ошибок и восстановления. Без edge cases это «дизайн в идеальной вселенной» — главный антипаттерн. FigJam/Whimsical для скетчей, Lucidchart для формальных диаграмм с stakeholders.

---

## 1. Зачем flows backend-инженеру

Backend-разработчик уже умеет рисовать flows — sequence-диаграммы, state machines, workflow в BPMN. User flow — это **то же самое, но с user intent в центре, а не с системными вызовами**.

Главное отличие:
- **Backend flow:** «request → handler → DB → response»
- **User flow:** «user wants X → tries Y → sees Z → decides next step»

User flow обязан включать:
- **Состояния пользователя** (что он понял, в чём сомневается)
- **Альтернативные пути** (cancel, back, abandon)
- **Системные ответы** (success, error, loading)
- **Decision points** (где пользователь делает выбор, не система)

Backend-инженеру даётся легко технический happy path; недодаётся — abandonment paths, error recovery, состояния ожидания.

---

## 2. Четыре жанра flows

Терминология плавающая (разные авторы по-разному), но в индустрии устаканились четыре уровня детализации:

```
ABSTRACT ←─────────────────────────────────────────→ CONCRETE
│                                                            │
│  USER FLOW          TASK FLOW          SCREEN FLOW          WIREFLOW
│  ───────────        ─────────          ───────────          ────────
│  • multi-path       • one path         • screens + arrows   • wireframes + arrows
│  • multi-actor      • single user      • UI-binding         • near-prototype
│  • abstract         • linear w/ branches• states            • stakeholder-ready
│  • for strategy     • for spec         • for IA review      • for handoff
│
```

**1) User flow** — карта **всех путей** к цели. Включает разные сегменты, разные точки входа. Используется в product strategy и при IA-планировании.

**2) Task flow** — **один happy path** для конкретной задачи одного типа пользователя. Линейный, ветвится только в decision points. Используется когда специфицируешь feature.

**3) Screen flow** — `task flow`, где каждый узел — экран продукта. Прямое отображение IA + flow на UI.

**4) Wireflow** — `screen flow`, где узлы — это **wireframes**, а стрелки — переходы. Самый «передаваемый» формат для команды и stakeholders.

**Правило выбора:** начинай с самого абстрактного, дорисовывай детали по мере приближения к реализации. Не начинай с wireflow — потеряешься в деталях экранов до того, как структура задачи устаканится.

---

## 3. Notation: минимальный визуальный язык

Notation у user flows формально не стандартизирована (в отличие от UML/BPMN). Но в практике дизайнеры сошлись на упрощённом варианте flowchart-нотации.

```
┌──────────────────────────────────────────────────────────┐
│ ОСНОВНЫЕ СИМВОЛЫ                                          │
│                                                           │
│   ╭──────╮                                                │
│   │ Start│   Oval — start / end                          │
│   ╰──────╯                                                │
│                                                           │
│   ┌──────┐                                                │
│   │Action│   Rectangle — действие пользователя           │
│   └──────┘                                                │
│                                                           │
│      ◇                                                    │
│    Decision   Rhombus — точка выбора (yes/no, branch)    │
│      ◇                                                    │
│                                                           │
│   ╱─────╲                                                 │
│  ╱System ╲   Parallelogram — системный ответ / data      │
│  ╲ resp. ╱                                                │
│   ╲─────╱                                                 │
│                                                           │
│   ▭─────▭   Rectangle dashed — экран / screen           │
│                                                           │
│   ─────►   Solid arrow — нормальный flow                 │
│   ┄┄┄┄►   Dashed arrow — alternative path                │
│   ◄─────   Back / cancel / loop                          │
└──────────────────────────────────────────────────────────┘
```

**Минимальный набор для большинства задач:**
- Start (oval) + End (oval)
- User action (rect)
- Decision (rhombus)
- Screen (rect или wireframe thumbnail)
- Стрелки + labels на стрелках

**Что НЕ нужно** в user flow:
- BPMN-овая полнота (gateways, pools, lanes — overkill для UI flow)
- Sequence-диаграммы с lifelines
- Activity diagrams от UML

Используй простоту: команда читает flow за 30 секунд или нет.

---

## 4. Happy path vs edge cases

**Happy path** — путь, по которому проходит пользователь, когда всё идёт идеально: выбрал правильно, не передумал, не словил ошибку, есть интернет, форма заполнена корректно, payment прошёл, email пришёл.

**Edge cases** — всё остальное. И их обычно 5–10× больше, чем happy path.

Категории edge cases для любого flow:

```
┌──────────────────────────────────────────────────────────┐
│ EDGE CASES TAXONOMY                                       │
│                                                           │
│ 1. INPUT errors                                          │
│    • Required поля пустые                                │
│    • Формат не подходит (email без @)                    │
│    • Out-of-range (возраст 200)                          │
│    • Дубль (email уже зарегистрирован)                   │
│                                                           │
│ 2. SYSTEM errors                                         │
│    • Network offline / slow / timeout                     │
│    • Server 500                                          │
│    • Rate limit                                          │
│    • Authentication expired                              │
│                                                           │
│ 3. PERMISSION / STATE                                    │
│    • Не залогинен                                        │
│    • Нет прав / paywall                                  │
│    • Аккаунт suspended                                   │
│    • Лимит достигнут                                     │
│                                                           │
│ 4. USER ABANDONMENT                                      │
│    • Передумал на полпути                                │
│    • Закрыл вкладку (return later)                       │
│    • Свернул в фон                                       │
│                                                           │
│ 5. EXTERNAL                                              │
│    • Платёж отклонён                                     │
│    • SMS не доставлен                                    │
│    • OAuth провайдер недоступен                          │
│                                                           │
│ 6. EMPTY STATES                                          │
│    • Первый раз — нет данных                             │
│    • После фильтра — ноль результатов                    │
│                                                           │
│ 7. CONCURRENT                                            │
│    • Открыто в двух вкладках                             │
│    • Кто-то другой изменил данные                        │
└──────────────────────────────────────────────────────────┘
```

Подробнее про edge states в UI: [`06_empty_error_loading_states.md`](06_empty_error_loading_states.md).

**Правило 80/20:** 80% времени проектируешь edge cases, 20% — happy path. Кажется наоборот, но happy path рисуется за 10 минут, edge cases выявляются часами.

**Чек-лист edge cases на каждом шаге flow:**
1. Что если пользователь нажал «Назад»?
2. Что если он закрыл вкладку и вернулся через час?
3. Что если интернет пропал?
4. Что если сервер ответил 500?
5. Что если данные на странице изменились пока он смотрел?
6. Что если у него нет прав на следующий шаг?
7. Что если он заполнил форму неправильно?
8. Что если действие необратимо — есть ли confirmation?
9. Что если он на mobile с ограниченным экраном?
10. Что если он использует screen reader?

---

## 5. Из JTBD → flow → screens

Обратный порядок к интуиции backend-инженера: не начинай с экранов и не начинай с API. Начинай с **job** пользователя.

Workflow:

```
JTBD statement
     │
     ▼
Outcome / success criterion
     │
     ▼
Steps to outcome (high-level user actions)
     │
     ▼
Decisions and branches (where user chooses)
     │
     ▼
System support needed (где система помогает)
     │
     ▼
Touchpoints (где это происходит — экран/email/SMS)
     │
     ▼
Screens (что нужно показать в каждом touchpoint)
     │
     ▼
Components (UI-блоки на экранах)
```

**Пример:** JTBD = «Когда мне нужно проверить готовность кода к деплою, я хочу увидеть статус CI/CD за последние 24 часа, чтобы решить — катить или ждать».

```
Outcome: пользователь принял решение «деплоить / ждать» за <1 минуту

Steps:
1. Открыл продукт → увидел dashboard
2. Нашёл секцию «builds»
3. Скрейлил последние 24ч
4. Понял статус (зелёный / красный / mixed)
5. Принял решение

Decisions:
• Если красные — нужен ли drill-down в логи?
• Если mixed — сравнение с прошлым деплоем?
• Если все зелёные — где кнопка деплоя?

System support:
• Нотификация если все builds green
• Highlight если что-то failed
• Quick filter по branch / author

Touchpoints:
• Web dashboard (primary)
• Slack notification (secondary)
• Email digest (опционально)

Screens:
1. Dashboard home (overview)
2. Builds list (24h, filtered)
3. Build detail (если drill-down)
4. Deploy confirmation modal
```

JTBD-фреймворк: [`../02_ux_research/03_personas_jtbd.md`](../02_ux_research/03_personas_jtbd.md).

**Антипаттерн:** начинать с «нарисуем 5 экранов». Через два дня выясняется, что одного экрана не хватает, второй лишний, потому что не подумали о самом job.

---

## 6. Каноническая структура flow-диаграммы

Хорошая flow-диаграмма читается слева направо или сверху вниз, без пересечений стрелок, с группировкой по фазам.

```
PHASE 1: ENTRY              PHASE 2: ACTION           PHASE 3: COMPLETION
─────────────              ───────────────           ───────────────────

╭─────╮    ┌─────┐    ◇        ┌──────┐    ╱──────╲    ╭────╮
│Start│───►│Step1│───►Decision─►│Step 2│───►│System │───►│End │
╰─────╯    └─────┘    │         └──────┘    ╲──────╱    ╰────╯
                       │ no                     │
                       │                        │ error
                       ▼                        ▼
                    ┌─────┐                  ┌──────┐
                    │Alt 1│                  │Error │
                    └─────┘                  │recov.│
                       │                     └──────┘
                       ▼                        │
                    ╭─────╮                     ▼
                    │End A│                  ╭────╮
                    ╰─────╯                  │End │
                                             │err │
                                             ╰────╯
```

**Правила композиции:**
1. **Один направление главного потока** (ttb или ltr).
2. **Phases / swimlanes** для логического разделения этапов.
3. **Decision points всегда меняют направление** — иначе зачем decision.
4. **Все стрелки подписаны** — yes/no, success/error, label действия.
5. **End-узлы для каждого исхода** — successful end, abandoned end, error end.
6. **Нет «висячих» узлов** — каждый ведёт куда-то.
7. **Цвет = семантика**, не декорация (зелёный = success path, красный = error path).

**Для крупных flows** — разбивай на под-flows (sub-process), отдельные диаграммы для зон сложности (payment, auth).

---

## 7. Wireflow: flow + wireframes

Wireflow — самый коммуницируемый формат. Стрелки + thumbnails wireframes. Stakeholder за минуту понимает structure + UI.

```
   ┌─────────────┐         ┌──────────────┐         ┌──────────────┐
   │  Login      │────────►│  Dashboard   │────────►│   Detail     │
   │  ┌─────────┐│  submit │  ┌─────────┐ │  click  │  ┌────────┐ │
   │  │ email   ││         │  │ list    │ │  card   │  │ info   │ │
   │  │ pwd     ││         │  │ items   │ │         │  │ actions│ │
   │  │ [Login] ││         │  │ + + +   │ │         │  │ [...]  │ │
   │  └─────────┘│         │  └─────────┘ │         │  └────────┘ │
   └─────────────┘         └──────────────┘         └──────────────┘
        │                          │                        │
        │ invalid                  │ empty                  │ delete
        ▼                          ▼                        ▼
   ┌─────────────┐         ┌──────────────┐         ┌──────────────┐
   │ Error msg   │         │ Empty state  │         │ Confirm modal│
   └─────────────┘         └──────────────┘         └──────────────┘
```

**Когда строить wireflow:**
- После IA + перед finalized wireframes — для review со stakeholders
- Для design hand-off в Engineering (с edge cases)
- Для usability testing prototype prep

**Когда не нужен:**
- Один-экранная фича — лишнее
- Очень ранняя фаза (concept) — flow без wireframes лучше

**Tooling:** Whimsical (специально для wireflow), FigJam, Figma c flow plugin, Overflow (specialized).

---

## 8. Когда decision points, а когда параллельные ветки

Не путай:
- **Decision** — пользователь выбирает (рhombus, branches исключают друг друга)
- **Parallel** — несколько вещей происходит одновременно (split + merge)
- **Loop** — повторение до условия (стрелка назад с условием)

```
Decision (XOR):              Parallel (AND):                Loop:
                                                            
       ◇                        ┌──┐                       ┌──────┐
      / \                    ┌──┤A1├──┐                    │Action│◄┐
     /   \                   │  └──┘  │                    └──┬───┘ │
    A     B                  │  ┌──┐  │                       │     │
                             ├──┤A2├──┤                       ▼     │
                             │  └──┘  │                       ◇     │
                             │  ┌──┐  │                      / \    │
                             └──┤A3├──┘                     /no \───┘
                                └──┘                       /     \
                                                          yes
                                                           ▼
```

**В UI flows decisions встречаются чаще всего.** Parallel редко (multi-tab, async background tasks). Loops — для retry, polling, multi-step wizard с возможностью back.

---

## 9. Flow для разных типов взаимодействия

### Auth flow (signup / login / forgot)

Самый часто проектируемый. Минимум:
- Signup happy path
- Email verification (если требуется)
- Forgot password (3 экрана: request → email → reset)
- 2FA (опционально, но нужен flow)
- Social login (OAuth callback handling)
- Account locked / suspended states
- Session expired re-auth

### Onboarding flow

См. [`07_onboarding_user_success.md`](07_onboarding_user_success.md).
- First-run vs return user
- Progressive vs upfront onboarding
- Skippable vs required steps
- Profile completion percentage

### Checkout / payment flow

- Cart → shipping → payment → confirmation (классика)
- Guest vs registered checkout
- Saved cards vs new card
- Promo code validation
- Tax/shipping recalculation
- 3DS / OTP flow (внешний redirect и обратно)
- Payment declined recovery
- Order confirmation + email

### Settings / configuration flow

- Direct edit vs edit-mode
- Save explicit vs autosave
- Confirmation для destructive (delete account, revoke key)
- Multi-step config (wizard)

### Search & filter flow

- Search-as-you-type vs submit
- Faceted filtering — где applies, как clear
- Sort
- Save search / alerts
- Zero results recovery

### Multi-step wizard

Когда задача требует >3 шагов и каждый зависит от предыдущего.
- Progress indicator (см. [`05_forms_inputs.md`](05_forms_inputs.md))
- Validation per step vs at end
- Back navigation сохраняет данные?
- Save & continue later?
- Error на step 5 — теряем step 1?

---

## 10. Из flow в спецификацию

Flow — не финал, а вход для design spec и dev handoff. Спецификация на основе flow:

**Для каждого узла:**
- Название экрана + ID (для трекинга в analytics)
- URL pattern
- Required state (логин, права, данные)
- Inputs пользователя
- System actions (API calls)
- Outputs (что показываем)
- Все возможные исходы (next steps)

**Для каждой стрелки:**
- Триггер (клик, submit, timeout, system event)
- Условие (если сложнее, чем «всегда»)
- Side effects (отправка email, аналитика, обновление БД)

**Для всего flow:**
- Метрики успеха (conversion, drop-off rate, time-to-complete)
- Аналитические события на каждом шаге
- A/B test parameters (если есть)

Это смыкает flow с product engineering — не «дизайн отдельно, спека отдельно», а единый артефакт.

---

## 11. Инструменты для flow-диаграмм

| Инструмент | Сильные стороны | Слабости | Цена |
|------------|----------------|----------|------|
| **FigJam** | Встроен в Figma, шаблоны flow, командная работа в реалтайме | Не такой мощный для очень больших flows | Free / $5/мес |
| **Whimsical** | Специально для flowchart/wireflow, очень быстрый | Нет глубокой кастомизации | $10/мес |
| **Lucidchart** | Формальные диаграммы, BPMN/UML, enterprise integrations | Тяжеловесный, медленнее для скетчей | $9–18/мес |
| **Miro** | Universal whiteboard, много шаблонов | Не специализирован под flows | $10/мес |
| **Overflow** | Specialized для wireflow, story-mode для презентаций | Узкая ниша, $$$ | $15+/мес |
| **Figma + AutoFlow plugin** | Авто-стрелки между frames | Только в Figma, простые случаи | Plugin free |
| **Mermaid / PlantUML** | Текст → диаграмма, in-code | Не для красивых stakeholder-ready | Free |
| **drawio (diagrams.net)** | Бесплатный, мощный | UI устарел | Free |

**Выбор:**
- Скетчи и ранние flows — FigJam или Whimsical
- Stakeholder-presentation — Whimsical, Overflow
- Большие enterprise flows — Lucidchart
- В коде / для doc — Mermaid

Дополнительно: [`../07_tools_stack/01_stack_by_seniority.md`](../07_tools_stack/01_stack_by_seniority.md), [`../07_tools_stack/03_prototyping_tools.md`](../07_tools_stack/03_prototyping_tools.md).

---

## 12. Workshop-формат: команда строит flow вместе

Для сложных flows эффективно собирать workshop — быстрее, чем дизайнер один.

**Состав:** дизайнер (фасилитирует), PM, 1–2 engineer'а, support/CS (знают edge cases), опционально analytics.

**Длительность:** 1.5–2 часа.

**Шаги:**
1. (10 мин) Контекст — что за задача, что за пользователь, JTBD.
2. (15 мин) Каждый отдельно пишет happy path на стикерах.
3. (20 мин) Объединяем на доске, спорим, выбираем ОДИН вариант happy path.
4. (30 мин) Brainstorm edge cases — engineer'ы и support выкатывают «а что если».
5. (20 мин) Раскладываем edge cases по узлам flow.
6. (15 мин) Назначаем priority — must-handle / should-handle / out-of-scope.
7. (10 мин) Action items — кто оформит финальный flow.

**Типичный outcome:** дизайнер уносит rough draft + список 20+ edge cases, оформляет за 1–2 дня.

---

## 13. Анти-паттерны

1. **Flow без состояний ошибок.** Все «зелёные» стрелки. В реале 30%+ пользователей сходят с happy path.
2. **Flow в виде sequence-диаграммы с системными вызовами.** Это API design, не user flow.
3. **Слишком много decision points.** Если на flow 15 ромбиков — он нечитаем. Группируй в подпроцессы.
4. **Стрелки без label'ов.** «А что значит эта стрелка?» — каждый раз вопрос.
5. **Endless loops без exit.** Loop без условия выхода — баг в дизайне (и в коде потом).
6. **Один экран на 5 разных flows.** Экран перегружен, потому что попытались впихнуть всё.
7. **Flow начинается с «User opens app».** Не информативно. Начни с конкретного триггера / job.
8. **Flow заканчивается «User happy».** Чем именно завершается? Конкретно: «order placed, confirmation shown, email sent».
9. **Только desktop flow.** Mobile flow часто отличается — back button, network, screen size.
10. **Flow для одной персоны.** Если у тебя три типа пользователя с разными правами — три flows, или один с swimlanes.
11. **Wireflow без edge state экранов.** Только happy screens, без empty/error/loading.
12. **Flow без аналитики.** Дизайнер и PM не договорились, какие события трекаем — после релиза не понятно, где drop-off.
13. **Flow «навсегда».** Не обновляется после релиза. Реальное поведение пользователей расходится с plan'ом.
14. **Flow без back button consideration.** «А что если он нажал назад в payment?» — забыли.
15. **Параллельные ветки нарисованы как decisions.** Семантически неверно, путает.

---

## 14. Метрики flow-качества

Хороший flow должен:

| Метрика | Как измерять |
|---------|--------------|
| **Completion rate** | % дошедших от start до happy end |
| **Drop-off per step** | Где теряется большинство (Funnel в analytics) |
| **Time to complete** | Median / p90 длительности |
| **Error rate per step** | Сколько сбоев на каждом узле |
| **Recovery rate** | % восстановившихся после ошибки |
| **Back-clicks** | Где пользователь возвращается чаще всего (фрустрация) |

Эти метрики настраиваются ДО релиза в analytics (Mixpanel/Amplitude/PostHog). Flow без analytics — слепой.

---

## 15. Further reading

- **NN/g:** «User Journey vs. User Flow» — [https://www.nngroup.com/articles/user-journeys-vs-user-flows/](https://www.nngroup.com/articles/user-journeys-vs-user-flows/)
- **NN/g:** «Flowcharts in UX» — [https://www.nngroup.com/articles/flowcharts/](https://www.nngroup.com/articles/flowcharts/)
- **Smashing:** «Designing User Flows: Where to Start and How to Approach» — [https://www.smashingmagazine.com/2017/02/designing-better-mobile-onboarding/](https://www.smashingmagazine.com/2017/02/designing-better-mobile-onboarding/)
- **Whimsical guides:** «How to draw user flow diagrams» — [https://whimsical.com/guides/user-flow-diagram](https://whimsical.com/guides/user-flow-diagram)
- **Книга:** Donna Lichaw — «The User's Journey» (2016) — про сторителлинг + flow
- **Книга:** Steve Krug — «Don't Make Me Think» — про clarity flows
- **Page Flows** — библиотека реальных flows из живых продуктов (Slack, Notion, Stripe и т.д.) — [https://pageflows.com/](https://pageflows.com/)
- **Mobbin Flows** — записанные flows mobile-приложений — [https://mobbin.com/](https://mobbin.com/)
- **A List Apart:** «Wireflows: A UX Deliverable for Workflows and Apps» — [https://alistapart.com/article/wireflows-a-ux-deliverable-for-workflows-and-apps/](https://alistapart.com/article/wireflows-a-ux-deliverable-for-workflows-and-apps/)
- **UX Movement:** статьи про specific flow patterns — [https://uxmovement.com/](https://uxmovement.com/)

---

## 16. Cross-references

- [`01_information_architecture.md`](01_information_architecture.md) — IA даёт sitemap, flow строится на нём
- [`03_wireframing_prototyping.md`](03_wireframing_prototyping.md) — wireflow → wireframes → prototypes
- [`05_forms_inputs.md`](05_forms_inputs.md) — flows с многошаговыми формами
- [`06_empty_error_loading_states.md`](06_empty_error_loading_states.md) — что показывать в edge cases
- [`07_onboarding_user_success.md`](07_onboarding_user_success.md) — onboarding как specialized flow
- [`../02_ux_research/03_personas_jtbd.md`](../02_ux_research/03_personas_jtbd.md) — JTBD как вход для flow
- [`../02_ux_research/04_journey_mapping.md`](../02_ux_research/04_journey_mapping.md) — CJM как над-уровень над flow
- [`../07_tools_stack/01_stack_by_seniority.md`](../07_tools_stack/01_stack_by_seniority.md) — выбор инструмента flow

---

## Changelog

- **2026-04-20** — создан как часть roadmap. Структура: 4 жанра flow, notation, happy path vs edge cases, JTBD → flow → screens, decision/parallel/loop, flows для типовых сценариев (auth/checkout/settings/wizard), workshop, инструменты, метрики, антипаттерны.
