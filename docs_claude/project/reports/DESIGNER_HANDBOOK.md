# Izde Designer — Handbook

> Рабочий справочник для дизайнера Izde. Всё что нужно знать чтобы эффективно работать с Claude + Cowork + Figma на проекте.
>
> Дата: 2026-04-21. Обновляется по мере накопления опыта.

---

## 0. Добро пожаловать

Ты — дизайнер Izde (платформа поиска и аренды жилья). Тебе настроили AI-augmented workflow: Claude через Cowork Desktop + Figma MCP + Claude Design. Этот handbook покажет как всё это использовать для ускорения работы в 3-10 раз.

**Формат:** читаешь один раз (~40 мин), возвращаешься когда нужна конкретная процедура.

**Цель:** перестать делать рутину руками. Использовать AI как стажёра-помощника. Ты остаёшься design director — AI выполняет скучное.

---

## 1. Что тебе настроили

### Subscriptions
- **Claude Pro** ($17/мес annual) — доступ к Cowork, Claude Code, Claude Design
- **Figma Professional** ($16/мес) — Full seat, published libraries (**если ещё Starter — апгрейди**)

### Установленные приложения
- **Cowork Desktop** — основной hub для работы с Claude
- **Figma Desktop** — твой canvas
- (Опционально) **Claude app на iPhone** — для Dispatch (задачи с мобильного)

### Подключённые connectors
- **Figma MCP** — Claude может создавать/редактировать Figma файлы
- **Playwright** — скриншоты, a11y audit
- **Context7** — актуальная документация

### Активные плагины в Cowork
- `figma@claude-plugins-official` — MCP + 7 Figma skills
- `playwright@claude-plugins-official` — browser automation
- `context7@claude-plugins-official` — live docs
- `frontend-design@claude-plugins-official` — anti-AI-slop принципы
- `design@claude-plugins-official` — critique, UX writing

### Project
- **izde-design** — workspace с custom instructions (знает контекст Изде) + knowledge files

**Всё это работает. Твоя задача — научиться пользоваться.**

---

## 2. Три главных инструмента и когда что

```
┌────────────────────────────────────────────────────────────┐
│                                                              │
│  Cowork Desktop          Figma Desktop      Claude Design   │
│  (главный hub)           (твой canvas)      (prototype UI)   │
│                                                              │
│  → Получаешь             → Создаёшь         → Быстрые       │
│    задачи от Claude        production         variants      │
│                            дизайн             HTML/PDF       │
│                                                              │
│  → Настраиваешь          → Редактируешь     → Pitch decks   │
│    scheduled tasks        то что сделал      Marketing       │
│                            AI через MCP        landings      │
│                                                              │
│  → Parallel              → Final polish     → Stakeholder    │
│    research batch                               preview       │
│                                                              │
└────────────────────────────────────────────────────────────┘
```

**Правило 1:** для **production Figma дизайна** → всегда через Cowork + Figma MCP (AI пишет в твой Figma файл).

**Правило 2:** для **быстрых визуальных идей** (не Figma) → Claude Design.

**Правило 3:** **финальная доводка** руками в Figma. AI делает 70%, ты — 30% craft.

---

## 3. День 1 — первое что сделать (30 мин)

### Шаг 1 — открыть Cowork (2 мин)

1. Запусти **Cowork Desktop** (в Applications)
2. Убедись что залогинен (твой email в настройках)
3. Слева увидишь: Chats, Projects, Tasks, Plugins, Claude Design

### Шаг 2 — зайти в Project «izde-design» (1 мин)

1. Клик **Projects** в левой панели
2. Клик **izde-design**
3. Открылся workspace с инструкциями и knowledge files

### Шаг 3 — тест что всё работает (5 мин)

В Project создай **New chat** и набери:

```
Проверь что ты знаешь контекст Izde.
Ответь коротко:
1. Что за продукт
2. Цвета бренда
3. Мои главные правила работы
```

**Ожидаемое:** Claude пересказывает контекст Izde, даёт оранжевый #F97316, упоминает «русский язык, не AI-slop, parallel sub-agents».

Если ответ generic — напиши мне (координатору), instructions не прикрепились.

### Шаг 4 — тест Figma MCP (3 мин)

В том же чате:

```
Используя Figma MCP, проверь whoami.
Какой у меня plan и seat?
```

**Ожидаемое:** твой email, plan: Professional (или Starter если ещё не апгрейд), seat: Full.

Если Seat: Dev — не сможешь писать в team files, только в drafts. Скажи координатору.

### Шаг 5 — первый тест генерации (10 мин)

```
Открой в Figma новый draft-файл.
Через Figma MCP создай в нём landing page для Izde:
- Hero с CTA "Найти жильё"
- 3 feature cards
- Footer

Применяй бренд Izde из instructions.
Без изысков — тест работы MCP.
```

**Ожидаемое:** через 3-5 минут в Figma появится landing page в оранжевом бренде. Это твой первый AI-generated экран.

**Если что-то пошло не так — см. §10 Troubleshooting.**

### Шаг 6 — почитать handbook дальше (10 мин)

Ты уже протестила базу. Теперь прочитай §4-9 — там рабочий workflow и частые задачи. Потом закрой handbook и начинай реальную работу.

---

## 4. Твой daily workflow

### Утро (15 мин)

1. **Открой Cowork** → Project izde-design
2. Проверь **Tasks → Completed** — scheduled задачи ночью прогнались, посмотри отчёты:
   - Weekly a11y audit report
   - Trends digest (что нового в Mobbin)
   - Token drift check (если есть)
3. Если есть critical findings — в приоритет на день
4. **Новый chat** → начало дневной работы

### Работа в течение дня

**Паттерн 1 — Design iteration:**
```
Promt: "Создай в Figma [описание экрана]. Используй izde-ui-kit
       когда собрана, иначе применяй бренд-правила."

→ AI делает через MCP
→ Ты открываешь Figma → review → fixes
→ Feedback AI: "Сделай X по-другому: [reason]"
→ Итерация 2-3 раза
→ Финальный polish руками
```

**Паттерн 2 — Batch работа:**
```
"Используя sub-agents параллельно, проанализируй 10 competitor
screens из ~/Documents/Izde/competitor-shots/.
Для каждого: palette, typography, UX patterns.
Синтезируй в analysis.md."

→ AI запускает 10 параллельных агентов
→ Через 10-15 мин — готовый анализ
→ Ты читаешь insights (не все 10 экранов руками)
```

**Паттерн 3 — Research:**
```
"Исследуй через sub-agents параллельно:
- Material Design 3 новое 2026
- Apple HIG 2026 changes
- Top 10 booking UX patterns
- WCAG 2.2 compliance для real estate

Каждая тема — отдельный sub-agent.
Output: research-notes-<date>.md"

→ 4 агента → 15-20 мин → готовый research
```

### Вечер (5 мин)

1. Review что сделала за день
2. Commit в Figma: опубликуй изменения в library если были
3. Если накопились новые design rules → попроси Claude обновить Project Instructions
4. Close Cowork (scheduled tasks продолжат работать если comp не спит)

---

## 5. Частые задачи — готовые промпты

**Скопируй, подставь переменные, вставь в Cowork чат.**

### 5.1 Создать новый экран в Figma

```
Создай в Figma [draft/проекте] экран "[название]" для Izde.

Содержимое:
- [список элементов]

Требования:
- Бренд из instructions (оранжевый, Inter, 8px spacing)
- Используй izde-ui-kit компоненты (если собрана)
- Auto Layout vertical
- Edge states: empty / loading / error

Покажи screenshot после создания.
```

### 5.2 A11y audit экрана

```
Через Playwright + axe, сделай WCAG 2.2 AA audit
Figma frame [URL или node ID].

Output:
- Список violations по severity
- Конкретные fixes
- Before/after screenshots если правил
- Сохрани отчёт в outputs/a11y/[дата].md
```

### 5.3 Генерация variants hero section

```
Используя Claude Design и sub-agents параллельно,
сгенерируй 5 variants hero для Izde landing page.

Стили:
1. Editorial (как Linear)
2. Bold typographic (как Stripe)
3. Warm emotional (как Airbnb)
4. Data-rich (как Notion)
5. Minimal (как Apple)

Все — оранжевый бренд.
Output: 5 HTML previews + ссылки + краткое rationale каждого.
```

### 5.4 Competitor research

```
Параллельно через sub-agents исследуй:
1. Airbnb (mobile home screen)
2. Booking (search results)
3. Cian (listing detail)
4. Yandex.Недвижимость (map view)
5. Avito (property upload flow)

Для каждого: screenshot + 5 UX patterns + что взять для Izde.
Output: competitive-analysis-<date>.md со сравнительной таблицей.
```

### 5.5 Проверить дизайн на AI-slop

```
[Прикрепить screenshot твоего экрана]

Применяя frontend-design skill, раскритикуй экран.
Найди:
- AI-slop элементы (generic Inter, purple gradients, centered)
- Missing hierarchy
- Weak typography choices
- Generic component patterns

Дай 5 конкретных правок с приоритетом.
```

### 5.6 Обновить Project Instructions

```
Добавь в Project Instructions новое правило:
"[текст правила]"

Покажи обновлённые instructions целиком.
После моего approve — сохрани в Project Settings.
```

### 5.7 Синтез user research

```
Прочитай все .txt файлы в ~/Documents/Izde/interviews/
(это 10 user interviews про поиск жилья).

Параллельно через sub-agents извлеки:
- Топ-5 pain points (с цитатами)
- Топ-3 opportunity areas
- Unexpected insights
- Сырые quotes для case study

Output: user-research-synthesis.md с приоритетами.
```

### 5.8 Design handoff для dev

```
Для Figma frame [URL]:
1. Используя figma-code-connect-components, проверь
   какие компоненты уже смаплены
2. Для немаплен — предложи mapping
3. /implement-design — сгенерируй React код на основе
   design system

Output: HTML preview + React component code + mapping updates.
```

---

## 6. Design System Izde — правила

### Цвета (используй ТОЛЬКО через variables)

```
izde/color/brand/primary          #F97316  (оранжевый — CTA)
izde/color/brand/secondary        #1F2937  (тёмный — text)

izde/color/surface/base           #FFFFFF
izde/color/surface/alt            #FFF8F2  (warm blush)

izde/color/text/primary           #111827
izde/color/text/secondary         #6B7280
izde/color/text/muted             #9CA3AF

izde/color/success                #10B981
izde/color/warning                #F59E0B
izde/color/error                  #EF4444
```

**Правило:** никогда не хардкод hex. Только через Variables.

### Spacing (строго из списка)

```
izde/spacing/xs    =  4px
izde/spacing/sm    =  8px
izde/spacing/md    = 16px
izde/spacing/lg    = 24px
izde/spacing/xl    = 32px
izde/spacing/2xl   = 48px
izde/spacing/3xl   = 64px
```

**Никаких 15px, 22px, 13px.** Только множители 4.

### Typography

```
izde/font/heading    Inter Bold, -2% letter-spacing
izde/font/body       Inter Regular
izde/font/caption    Inter Medium, 12-14px
izde/font/mono       JetBrains Mono (только для чисел/кодов)
```

### Radius

```
izde/radius/sm    =  6px  (inputs, small chips)
izde/radius/md    = 12px  (cards, modals)
izde/radius/lg    = 20px  (hero elements)
izde/radius/full  = 999px (кнопки, avatars)
```

### Компоненты (приоритет использования)

Когда izde-ui-kit собрана (Week 5-6), ВСЕГДА используй:

| Задача | Компонент |
|--------|-----------|
| Главная кнопка (CTA) | `izde/button/primary` |
| Secondary action | `izde/button/secondary` |
| Ghost/link button | `izde/button/ghost` |
| Text input | `izde/input/text` |
| Поиск | `izde/input/search` |
| Выбор даты | `izde/input/date` |
| Карточка жилья | `izde/card/property` |
| Обычная карточка | `izde/card/basic` |
| Фильтр | `izde/filter-chip` |
| Рейтинг | `izde/rating` |
| Бейдж | `izde/badge` |
| Аватар | `izde/avatar/[size]` |
| Mobile nav | `izde/nav/bottom` |
| Modal | `izde/modal/base` |

### A11y требования (обязательные)

- ✅ Contrast text ≥ 4.5:1 (проверь Stark plugin или AI)
- ✅ Touch targets ≥ 44×44 на mobile
- ✅ Focus indicator visible (3px outline min)
- ✅ Keyboard tab order логичный
- ✅ Alt text на images
- ✅ Form labels (не placeholder-only)

**Проверяй каждый экран перед hand-off.**

---

## 7. Когда что использовать — decision guide

### Нужен Figma файл editable?

→ **Figma MCP через Cowork** (ВСЕГДА для production)

### Нужен быстрый HTML prototype / PDF mockup / pitch deck?

→ **Claude Design** (claude.ai/design или через Cowork)

### Нужно batch-работа (20 экранов, 10 variants, 50 interviews)?

→ **Parallel sub-agents в Cowork** ("используй sub-agents параллельно...")

### Нужно итерировать один экран?

→ **Cowork + Figma MCP** последовательно с feedback

### Нужна research на тему?

→ **Cowork + sub-agents** для разных аспектов параллельно

### Нужен inspiration?

→ **Mobbin daily** + Cowork "собери 10 Figma Community kits по теме X"

### Нужно show команде/инвесторам?

→ **Claude Design export в PDF/PPTX** + Figma view link

### Когда НЕ нужен AI?

- Ранние концептуальные idea moments → брифинг, разговор, скетч на бумаге
- Финальный polish (последние 20% craft) → руками
- Subjective brand decisions (любишь ли ты это) → твой глаз
- Emotional storytelling → твой голос

---

## 8. Что НЕ делать

### AI-usage anti-patterns

❌ **Не принимай первый output как финал** — всегда review + 1-2 iteration
❌ **Не генери когда можно и нужно подумать** — скетч/брейншторм иногда быстрее
❌ **Не верь AI на слово про bugs/issues** — проверяй сама
❌ **Не трать MCP calls на теоретические вопросы** — Claude отвечает без MCP
❌ **Не смешивай много задач в один промпт** — одна задача, один промпт
❌ **Не забывай про a11y** — легко упустить если AI не напомнит

### Design anti-patterns

❌ Generic centered layouts «safe but boring»
❌ Purple/blue gradients (AI-slop signature)
❌ Только Inter везде (expand type system)
❌ Фальшивая data (Lorem ipsum в продакшне)
❌ Иконки которые не связаны с функцией
❌ Animation без purpose (движение ради движения)
❌ Toast-notifications для критичных ошибок (modals)
❌ Empty states без next action

### Project hygiene

❌ Не меняй structure `~/Documents/Claude/Projects/izde-design/` руками
❌ Не добавляй sensitive данные в Knowledge files (клиентские брифы, финансы)
❌ Не нагружай Knowledge files > 20 MB суммарно (ухудшает performance)
❌ Не забудь PUBLISH Figma library после значимых изменений
❌ Не коммить workspace в публичный git (содержит pathс настройки Claude)

---

## 9. Экономия MCP calls (критично на Starter)

Если ещё на Figma Starter plan — **6 MCP calls/месяц**. Быстро тратится.

### Call считается когда:

- Claude вызывает tool через Figma MCP (use_figma, create_new_file, get_design_context)
- Каждая write-операция = минимум 1 call
- get_screenshot = 1 call
- Сложный экран = 3-5 calls

### Call НЕ считается когда:

- Теоретические вопросы (ответ без MCP)
- Обсуждение идей в чате
- Review screenshots которые ты прикрепила
- Claude Design генерация (отдельный product)

### Правила экономии

1. **Перед большой задачей** проси оценку: «Оцени сколько MCP calls потребуется»
2. **Теоретические вопросы** — без MCP
3. **«Review this screenshot»** — прикрепи как image, не через Figma MCP
4. **Batch задач** — в один MCP call если возможно

**Апгрейд до Figma Professional = unlimited calls (rate-limited per minute).** Рекомендуется с Week 5.

---

## 10. Если что-то пошло не так — Troubleshooting

### «Claude не знает контекст Izde»

**Симптом:** отвечает generic, игнорирует бренд-правила.

**Причина:** чат НЕ в Project izde-design.

**Лечение:**
- Убедись что чат открыт внутри Project (иконка Project вверху)
- Если в обычном chat — закрой, открой новый через Projects → izde-design → New chat

### «Figma MCP не работает»

**Симптом:** «tool not found», «permission denied».

**Причины + лечение:**
1. MCP не подключён → Cowork Settings → Connectors → Figma → Reconnect
2. OAuth expired → Re-authorize в Figma
3. Dev seat без edit → нужен Full seat, скажи координатору
4. Упёрся в 6 calls/мес → ждать следующего месяца или апгрейд до Professional

### «AI создал plain frames вместо моих компонентов»

**Причины:**
1. Library не published → Figma → Assets → Libraries → Publish
2. В промпте не указала library → «используй izde-ui-kit»
3. Компоненты не в team library (только local) → move to library

### «Экран выглядит generic AI-slop»

**Причины:** Claude не прочёл frontend-design skill, или промпт был слабый.

**Лечение:**
- Добавь в промпт: «применяя принципы frontend-design skill — избегай generic AI aesthetics»
- Дай reference: «в духе [Linear / Stripe / конкретный Dribbble shot]»
- Спроси после: «критикуй этот экран на AI-slop signals»

### «Parallel sub-agents не запустились»

**Причины:** промпт не триггерит parallelism.

**Лечение:** формулируй явно — «используй sub-agents параллельно», «для каждого из N — отдельный sub-agent».

### «Scheduled task пропустилась»

**Причины:**
- Компьютер спал в это время
- Cowork был закрыт
- Internet отвалился

**Лечение:**
- System Preferences → Battery → Prevent sleep when on power
- Cowork оставляй открытым в background
- Manual trigger из Tasks UI если пропустила

### «Rate limit error (20KB per call)»

**Причина:** слишком много за один раз.

**Лечение:** дроби экран на части. «Сначала hero, потом features, потом footer».

### «Claude тратит лимиты быстро»

**Причины:** heavy generation (vision, code), много sub-agents.

**Лечение:**
- Меньше sub-agents (3-5 оптимально, не 10+)
- Проверочные вопросы без MCP
- Апгрейд до Claude Max $100 если упираешься регулярно

---

## 11. Быстрые команды — шпаргалка

Скопируй в закладки:

### Повседневные

```
"Создай экран [X] в Figma, бренд из instructions"
"Прогон a11y audit Figma frame [URL]"
"Критикуй screenshot на AI-slop signals"
"Сгенерируй 3 variants [section] параллельно"
"Обнови Project Instructions: добавь правило [Y]"
```

### Research

```
"Параллельно исследуй [5 тем] — sub-agents"
"Синтезируй interviews в ~/Documents/Izde/interviews/"
"Собери 10 examples [UX pattern] с Mobbin через browser"
```

### Автоматизация

```
"Создай scheduled task: еженедельно a11y audit all frames"
"Создай scheduled task: monthly token drift check"
"Создай scheduled task: daily Mobbin trends digest"
```

### Maintenance

```
"Покажи все active scheduled tasks"
"Какие MCP calls я потратила в этом месяце?"
"Покажи файлы в Knowledge Project (и какие устарели)"
```

---

## 12. Rituals — рекомендации

### Еженедельно (Monday morning, 15 мин)

- Review scheduled reports за неделю
- Check Figma library — что изменилось
- Plan 3 главные дизайн-задачи недели
- Update Project Instructions если появились новые rules

### Ежемесячно (1-й день месяца, 30 мин)

- A11y audit production
- Token drift check
- Review Knowledge files — удалить устаревшее
- Update brand guidelines если evolved
- Проверка MCP call usage + token burn

### Ежеквартально (конец квартала, 2 часа)

- User interviews synthesis (10-20 интервью)
- Competitor deep research (новые игроки?)
- Design system review (что работает, что добавить)
- Case study написание по значимым feature

---

## 13. Ресурсы для развития

### Ежедневно (20 мин)

- **Mobbin** ($25/мес) — категория Real Estate / Travel / Booking
- **Claude app** уведомления — новости AI/design

### Еженедельно (1-2 часа)

- **Figma Community** — новые kits
- **design.google** — статьи от Google designers
- **m3.material.io/blog** — Material 3 updates
- **Anthropic blog** — обновления Claude features

### Менторство

- **ADPList** (бесплатно) — 1:1 с middle/senior designers каждые 2 недели
- **Freelance senior designer** ($50-100/час) — paid review раз в 2-3 недели

### Книги (приоритет)

1. **Refactoring UI** (Wathan + Schoger) — $129, must-read
2. **Don't Make Me Think** (Krug) — классика UX
3. **The Design of Everyday Things** (Norman) — mental models
4. **Atomic Design** (Brad Frost) — бесплатно онлайн
5. **Practical Typography** (Butterick) — бесплатно онлайн

### Podcasts / YouTube

- **Refactoring UI** YouTube — короткие tip-видео
- **Figma Config** recordings — conference talks

---

## 14. Что делать если застряла

### По порядку:

1. **Попробуй заново сформулировать промпт** — 90% проблем от unclear prompt
2. **Добавь контекст** — «скриншот», «reference example», «конкретнее — что именно не то»
3. **Попроси альтернативы** — «дай 3 варианта с trade-offs»
4. **Смени инструмент** — Figma MCP не даёт → Claude Design → скетч руками
5. **Сходи на прогулку 20 мин** — fresh mind решает 50% дизайн-блоков
6. **Mobbin 30 мин** — скорее всего кто-то уже решил эту задачу
7. **ADPList mentor** — если не можешь расковыряться
8. **Напиши координатору** — поможет технически

### Анти-паттерн: не сидеть 3 часа бьясь в одну стену

После 45 минут безуспешной итерации — смени подход. Значит текущий путь не работает.

---

## 15. Контакт с координатором

Если проблема техническая (setup, permissions, плагины):
- **Координатор:** [твой контакт]
- Время ответа: обычно в течение дня

Если проблема дизайнерская (как правильно сделать):
- **ADPList** mentor
- **Senior designer** consultation

Если ощущение «я делаю что-то не так»:
- Honest check-in раз в 2 недели с координатором

---

## 16. Версии этого handbook

Этот документ живой. Когда у тебя появляется insight «это надо зафиксировать» — **скажи координатору** или обнови сама раздел.

Текущая версия: **v1.0** (2026-04-21).

---

## Finaleneighbor — 5 принципов которые реально работают

1. **AI — стажёр, не замена.** Ты design director, AI исполняет. Когда AI предлагает что-то weird — ты фильтруешь.

2. **Speed на рутине, craft на финале.** AI убирает 70% скучной работы. Твой вкус даёт последние 30% качества.

3. **Каждое решение — с причиной.** AI может сделать «красиво», но ты должна уметь объяснить **почему так**.

4. **Консистентность > originality.** Izde = trust. Не изобретай на каждом экране новое. Повторяй паттерны.

5. **Ship, не доводи до совершенства.** 80% готовности в production > 100% в draft. Итерируй на реальном feedback.

---

**Handbook прочитан. Начинай работать.** Открывай Cowork → Project izde-design → New chat → поехали.

---

## Cross-references

- `./COWORK_DESIGNER_SETUP.md` — технический setup (для координатора)
- `./AI_DESIGN_STACK_2026-04.md` — общий AI-design stack обзор
- `./MASTER_PLAN_2026-04-20.md` — 10-week learning path (если ты только начинаешь)
- `../../02_reference/roadmap/` — полная теория UX/UI (справочник)

## Changelog
- **2026-04-21** — создан. Handbook для дизайнера Izde. 16 разделов: welcome, tools, day 1, daily workflow, готовые промпты, DS правила, decision guide, anti-patterns, MCP economy, troubleshooting, команды-шпаргалка, rituals, ресурсы, что делать если застряла, контакт координатора, принципы.
