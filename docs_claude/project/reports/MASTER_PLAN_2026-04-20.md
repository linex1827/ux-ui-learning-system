# MASTER PLAN — Backend-dev → Design Engineer за 10 недель

> Финальный поэтапный план на основе LEARNING_PATH + AI_DESIGN_STACK + Figma MCP verify + всех discussions.
> **Дата:** 2026-04-20 · **Target:** middle/senior Design Engineer к late jun 2026 · **Context:** Изде (поиск жилья)

---

## TL;DR

**Сегодня (90 мин):** Figma Pro + Claude Pro + Mobbin подписки → setup → перерисовать 3 кнопки в Figma руками.

**10 недель по фазам:**
- **Phase 0** (сегодня): подписки + setup инструментов
- **Phase 1** (weeks 1–2): Visual fundamentals РУКАМИ, без AI
- **Phase 2** (weeks 3–4): Typography/Color, AI только как критик
- **Phase 3** (weeks 5–6): Design Systems + сборка Izde DS library
- **Phase 4** (weeks 7–8): Full AI stack ON (MCP + Claude Design + skill)
- **Phase 5** (weeks 9–10): Capstone — реальный продукт портфолио

**Критик каждые 2 недели.** ADPList (бесплатно) + freelance $50-100/2 недели.

**Deliverable:** 3–5 case studies в портфолио + Izde mini-DS + navigable workflow через AI.

---

## Phase 0 — СЕГОДНЯ (90 минут)

Пока не начинай Week 1. Сначала подготовка.

### 0.1 Подписки (15 мин, ~$60 = 0.025ms на неделю)

```
☐ Figma Pro           $16/мес annual        → figma.com/pricing
☐ Claude Pro annual   $17/мес ($200 upfront) → claude.com/pricing
☐ Mobbin              $25/мес               → mobbin.com
```

### 0.2 Покупки one-time (~$129)

```
☐ Refactoring UI книга+видео  $129  → refactoringui.com
   (САМЫЙ важный ресурс на weeks 1–4)
```

### 0.3 Бесплатные регистрации (10 мин)

```
☐ ADPList профиль           adplist.org
   → через 2 недели записаться на первое 1:1 с ментором
☐ Read.cv профиль           read.cv (пока пустой, заполняется на Week 10)
☐ Figma Community browse    figma.com/community
```

### 0.4 Setup Claude + Figma MCP (30 мин)

**Вариант A — через браузер (рекомендую для старта):**

```
1. claude.ai → залогинься (Pro)
2. Settings → Connectors → Add custom MCP
   URL: https://mcp.figma.com/mcp
3. OAuth в Figma (нужен Full seat)
4. Проверить: /mcp в любом чате → figma ✓ connected
5. claude.ai/design → Get access (Claude Design preview)
```

**Вариант B — через Claude Code (если хочешь terminal):**

```bash
# Установить Claude Code (если ещё нет)
npm install -g @anthropic-ai/claude-code

# MCP Figma
claude mcp add --transport http figma https://mcp.figma.com/mcp
# В Claude Code: /mcp → Authenticate figma

# Skills Anthropic
git clone https://github.com/anthropics/skills ~/anthropic-skills
mkdir -p ~/.claude/skills
for s in frontend-design web-artifacts-builder webapp-testing brand-guidelines; do
  ln -s ~/anthropic-skills/skills/$s ~/.claude/skills/$s
done

# Figma skills (для write-to-canvas)
git clone https://github.com/figma/mcp-server-guide ~/figma-mcp-skills
ln -s ~/figma-mcp-skills/skills/figma-generate-design ~/.claude/skills/

# Plugins
/plugin install figma@claude-plugins-official
/plugin install frontend-design@claude-plugins-official
/plugin install design@claude-plugins-official
```

### 0.5 Первое действие (35 мин) — **ВАЖНО**

Не пропускай:

```
1. Открыть Mobbin → категория "Settings" (или "Auth" / "Checkout")
2. Посмотреть 10 примеров за 20 мин
3. В Figma создать файл "Week 0 — Warmup"
4. Перерисовать 3 кнопки с Mobbin примеров — ПРОСТО КОПИРУЯ
   (не AI! руками! это не дизайн, это калибровка глаза)
5. Сохранить в 03_practice/week_01_02_visual_fundamentals/
```

**Цель этого упражнения:** ощутить Figma. Понять какие инструменты где. Не бойся что «получится плохо» — получится плохо, это нормально.

### 0.6 Checkpoint после Phase 0

- [ ] Все подписки активны
- [ ] Figma Full seat подтверждён
- [ ] Claude MCP подключён к Figma (OAuth прошёл)
- [ ] Refactoring UI книга скачана
- [ ] 3 кнопки в Figma нарисованы
- [ ] ADPList профиль создан

Если все галочки — Week 1 готов стартовать.

---

## Phase 1 — Weeks 1–2: Visual Fundamentals

**Goal:** перестать делать страшный интерфейс. Научиться **видеть** дизайн: hierarchy, spacing, contrast.

**AI использование:** ❌ **ЗАПРЕЩЕНО для генерации.** Только `frontend-design` skill читаешь как **эссе-манифест** чтобы понять что такое «не AI-slop».

### Week 1

**Read:**
- Refactoring UI главы 1–3 (Starting from scratch, Hierarchy, Layout & spacing)
- `02_reference/roadmap/04_ui_design/06_design_principles.md` — CRAP, Rams, Norman
- `02_reference/roadmap/04_ui_design/03_layout_grids_spacing.md` — 8px grid
- `~/anthropic-skills/skills/frontend-design/SKILL.md` — **обязательно**, как эссе

**Practice (10 часов):**
1. Mobbin daily 30 мин — категория Settings или Dashboard
2. Перерисовать 10 экранов Settings с Mobbin в Figma — **без создания нового дизайна**, ТОЛЬКО копирование
3. Освоить Figma shortcuts (Cmd+D dup, Cmd+Option+K create component, Shift+A auto layout)

**Deliverable Week 1:** 10 перерисованных экранов в `03_practice/week_01_02_visual_fundamentals/`

**Self-check:**
- [ ] Понимаю что такое CRAP (Contrast, Repetition, Alignment, Proximity)
- [ ] Знаю почему 8px baseline grid
- [ ] Различаю primary/secondary/tertiary text
- [ ] Могу объяснить «hierarchy» на любом Mobbin примере

### Week 2

**Read:**
- Refactoring UI главы 4–5 (Designing text, Working with color)
- `02_reference/roadmap/04_ui_design/04_visual_hierarchy.md`
- `02_reference/roadmap/01_foundation/05_visual_perception_gestalt.md` — Gestalt

**Practice:**
1. Ежедневно 30 мин Mobbin (новая категория: Messaging / Onboarding)
2. Выбрать 1 экран своего backend-проекта (dashboard/auth/settings) → редизайн в Figma
3. До/после сравнение
4. ADPList — записаться на первое review на неделю 3

**Deliverable Week 2:** 1 проект before/after + 10 новых перерисовок

**Critique milestone (Week 2 end):**
- [ ] Показать ADPList ментору или freelance designer
- [ ] Попросить feedback по CRAP принципам
- [ ] Записать 3 actionable правки

---

## Phase 2 — Weeks 3–4: Typography, Color, Layout

**Goal:** осознанная работа с типографикой и цветом. Перестать делать банальный дизайн.

**AI использование:** ⚠️ только как **критик** (не генератор). Один видео для контекста.

### Week 3

**Read:**
- Refactoring UI главы 6–8 (Depth, Images, Finishing touches)
- Butterick's Practical Typography — Summary of key rules
- `02_reference/roadmap/04_ui_design/01_typography.md` — type scale, pairing
- `02_reference/roadmap/04_ui_design/02_color_theory.md` — palettes, OKLCH, dark mode

**Watch (из PLAN.md):**
- Видео 3 (`1ClbYm_mgpk`) — AI Tools for UX Complete 2026 Workflow — **для контекста**, не как руководство

**Practice:**
1. Подобрать 5 color palette для 5 brand-характеров (energetic / trustworthy / premium / playful / minimal)
2. 10 вариантов одного hero-сечения — только через типографику и space
3. Начать мини-research для Изде: смотреть Mobbin в категории "Real estate", "Travel", "Booking" — собрать visual references

**AI integration (критик, не генератор):**
```
Промпт в claude.ai:

У меня экран hero для Изде (поиск жилья).
[прикрепить screenshot]

Применяя принципы из frontend-design skill (который я прикрепляю),
раскритикуй по пунктам:
1. Typography — есть ли AI-slop (Inter, Roboto)?
2. Color — есть ли generic фиолетовые градиенты?
3. Layout — симметричный cookie-cutter или есть direction?
4. Hierarchy — видно ли что главное?

Дай 5 конкретных правок с приоритетом.
```

**Deliverable Week 3:** 5 palette + 10 hero вариантов

### Week 4

**Read:**
- `02_reference/roadmap/06_accessibility/01_wcag_principles.md` — WCAG 2.1 AA
- `02_reference/roadmap/06_accessibility/02_contrast_typography_a11y.md`

**Watch:**
- Видео 9 (`IICzWZjEZtQ`) — 2 Biggest Ways my UI/UX Workflow Changed

**Practice:**
1. Первое Izde-исследование: 3 экрана landing page для Изде — разные типографики, разные цвета
2. Проверить WCAG contrast (через Stark plugin или contrast.cat)
3. Daily: 30 мин Mobbin + 10 мин fontpair.co

**Critique milestone (Week 4 end):**
- [ ] ADPList session №2 — показать landing варианты
- [ ] Получить feedback на typography choices

**Deliverable Week 4:** Первый Izde-artifact: 3 landing варианта в `03_practice/week_03_04_typography_color/`

**Self-check Phase 2:**
- [ ] Собираю осмысленную color palette (не из генератора)
- [ ] Знаю optical alignment, leading, tracking, x-height
- [ ] WCAG 4.5:1 для body text — проверяю автоматически
- [ ] Готов показать работы в ADPList без стыда

---

## Phase 3 — Weeks 5–6: Design Systems + Сборка Izde DS 🏗️

**ТОЧКА ВХОДА для AI.** Тут AI начинает **реально помогать**, потому что у тебя появляется DS с которой AI может работать.

### Week 5

**Read:**
- Refactoring UI — Component design principles
- Material Design 3 Foundations — tokens, theming
- Atomic Design (Brad Frost) глава 2 — atoms→molecules→organisms
- shadcn/ui docs — как устроен typical component set
- `02_reference/roadmap/05_design_systems/01_atomic_design.md`
- `02_reference/roadmap/05_design_systems/02_design_tokens.md`
- `02_reference/roadmap/07_tools_stack/02_figma_mastery.md` — Variables + Auto Layout

**Watch:**
- Видео 2 (`GcNwDqqoafo`) — Ultimate AI Design Workflow
- Видео 6 (`wIAiRK5s1Wk`) — UX Pilot Demo
- Видео 12 (`Dei-1TQJLLo`) — Ultimate AI UX/UI Tricks

**Practice — сборка Izde mini-DS:**

В Figma файл `izde-ui-kit.fig`:

```
Variables (tokens):
├── izde/color/brand/primary       #F97316 (оранжевый)
├── izde/color/brand/secondary     #1F2937 (тёмный)
├── izde/color/surface/base        #FFFFFF
├── izde/color/surface/alt         #F9FAFB
├── izde/color/text/primary        #111827
├── izde/color/text/secondary      #6B7280
├── izde/color/text/muted          #9CA3AF
├── izde/color/success             #10B981
├── izde/color/warning             #F59E0B
├── izde/color/error               #EF4444
├── izde/spacing/xs                4
├── izde/spacing/sm                8
├── izde/spacing/md                16
├── izde/spacing/lg                24
├── izde/spacing/xl                32
├── izde/spacing/2xl               48
├── izde/radius/sm                 6
├── izde/radius/md                 12
├── izde/radius/lg                 20
├── izde/font/heading              Inter / Cal Sans (выбрать)
└── izde/font/body                 Inter

Components (начни с 5):
├── izde/button/primary   (variant: default/hover/active/disabled)
├── izde/button/secondary
├── izde/input/text       (states: default/focus/error)
├── izde/input/search
└── izde/avatar/40        (image + fallback initials)
```

### Week 6

**Practice — продолжение DS + Izde-specific:**

```
More components:
├── izde/card/property   (фото + цена + адрес + рейтинг + избранное)
├── izde/card/basic
├── izde/filter-chip     (для фильтров поиска)
├── izde/rating          (5 звёзд, как в booking)
├── izde/badge           (new/sale/verified)
├── izde/nav/bottom      (mobile tab bar)
└── izde/modal/base
```

**После сборки — CRITICAL шаг:**

```
1. File → Libraries → Publish library
2. Заполнить changelog: "Izde UI Kit v1.0 — initial"
3. Нажать Publish
4. Запомнить: после изменений компонентов → всегда Publish update
```

**AI integration — ПЕРВЫЙ раз всерьёз:**

```
В claude.ai (с подключённым Figma MCP):

Промпт: "У меня published library izde-ui-kit.
Создай тестовый экран Settings для Изде в draft-файле.
Используй ТОЛЬКО мои izde/* компоненты.
Если чего-то нет в library — остановись и спроси."

→ Claude через MCP ищет в library → создаёт экран
→ Ты проверяешь: все ли элементы — instances твоих компонентов?
→ Если да — AI workflow работает
→ Если нет — что-то не так с publish или семантикой промпта
```

**Deliverable Phase 3:** `izde-ui-kit.fig` published + 15–20 компонентов + 1 тестовый экран через MCP

**Critique milestone (Week 6 end):**
- [ ] ADPList session №3 — показать DS
- [ ] Freelance designer review DS structure (~$50)
- [ ] Получить feedback: что отсутствует, что избыточно

**Self-check Phase 3:**
- [ ] У меня живой design token layer (primitive + semantic)
- [ ] Компоненты имеют Auto Layout и variants
- [ ] Использую Figma Variables осознанно
- [ ] Library published, AI через MCP её видит
- [ ] Первый AI-generated экран использует мои компоненты

---

## Phase 4 — Weeks 7–8: UX Flow + A11y + Full AI Stack 🚀

**Goal:** проектировать **процесс** не экраны. Полная интеграция AI в daily flow.

**AI:** maximum. Full stack ON.

### Week 7

**Read:**
- Don't Make Me Think (Krug) — целиком (3-4 часа)
- Nielsen 10 Usability Heuristics
- `02_reference/roadmap/02_ux_research/*` — все 5 файлов
- `02_reference/roadmap/03_ux_design/01_information_architecture.md`
- `02_reference/roadmap/03_ux_design/02_user_flows.md`
- `02_reference/research/figma_write_to_canvas_2026-03.md` — Figma MCP best practices

**Watch:**
- Видео 0 ★ (`3mMPtWjlefM`) — Vibe Design: Figma + OpenAI Codex (RU, приоритет)
- Видео 4 (`JMQ0X_si144`) — Design with Claude Code: Designer's Guide
- Видео 5 (`xYv4_cTOSNM`) — INSANE Claude Design Websites

**Practice — написать Izde custom skill:**

Создать `~/.claude/skills/izde-design/SKILL.md`:

```markdown
# Izde Design System Rules

Когда создаёшь любой экран для Изде (платформа поиска жилья):

## Компоненты (обязательно из library)
- CTA кнопка → izde/button/primary
- Secondary action → izde/button/secondary
- Поисковое поле → izde/input/search (НЕ обычный input)
- Текстовое поле → izde/input/text
- Карточка жилья → izde/card/property (обязательно для любого списка жилья)
- Фильтр → izde/filter-chip
- Рейтинг → izde/rating
- Нижняя навигация (mobile) → izde/nav/bottom

## Брендинг
- Основной цвет: izde/color/brand/primary (оранжевый)
- Шрифт heading: izde/font/heading
- Шрифт body: izde/font/body
- НЕ используй Inter/Roboto/system если не прописано в izde/font/*

## Spacing (строго из списка)
Только: 4, 8, 16, 24, 32, 48 (через izde/spacing/*)
НЕ хардкод 15px, 22px, и т.п.

## Правило fallback
Если нужного компонента НЕТ в izde-ui-kit library:
1. ОСТАНОВИСЬ
2. Скажи: "Компонент X отсутствует. Создать или выбрать альтернативу?"
3. Жди ответа
4. НЕ создавай plain frame как fallback

## A11y обязательства
- Contrast text ≥ 4.5:1 для body, ≥ 3:1 для UI
- Touch targets ≥ 44×44 (mobile)
- Keyboard-navigable (tab order логичен)
- Focus indicator visible
```

**AI workflow:**

```
В claude.ai Project "Izde Design":
- Прикрепить izde-design skill
- Прикрепить brand guidelines (если есть)

Промпт: "Спроектируй end-to-end flow для Изде:
сценарий — пользователь ищет квартиру в Бишкеке,
фильтрует по цене и району, открывает детали,
бронирует. Нужны: 5 экранов (home → search →
filters → detail → booking). Все через MCP
в новом draft-файле. Используй izde-ui-kit."

→ Claude планирует flow
→ Создаёт 5 фреймов в Figma через use_figma
→ Использует твои компоненты
→ Ты iterate через comments "Sub-agent 1: критика на AI-slop
  Sub-agent 2: a11y audit через a11y-mcp"
```

### Week 8

**Read:**
- `02_reference/roadmap/03_ux_design/04_interaction_patterns.md`
- `02_reference/roadmap/03_ux_design/05_forms_inputs.md`
- `02_reference/roadmap/03_ux_design/06_empty_error_loading_states.md`
- A11y Project Checklist

**Watch:**
- Видео 1 (`JkuHKE_jfeI`) — Expert UX/UI Full AI Workflow
- Видео 7 (`Lk0FwLbkw5I`) — Top 3 AI Models for UI/UX Design

**Practice:**

Разработать **реальный Изде-flow** (не игрушка):

```
1. Детальный flow диаграмма в FigJam (от search до booked)
2. 7-10 экранов в Figma через Claude Design + MCP
3. Edge states: empty/loading/error для каждого
4. A11y audit через a11y-mcp:
   "Прогонись по 10 экранам, выдай WCAG 2.2 AA нарушения"
5. Apply fixes
6. Prototype (Figma prototyping + variables)
```

**Critique milestone (Week 8 end):**
- [ ] ADPList session №4 — показать full flow
- [ ] Freelance senior designer paid review ($100)
- [ ] Получить feedback: edge cases, flow logic, a11y

**Deliverable Phase 4:** Изде product flow — 7-10 экранов + interactive prototype + a11y report в `03_practice/week_07_08_ux_flow_ai/`

**Self-check Phase 4:**
- [ ] Могу спроектировать user flow для произвольной задачи
- [ ] Различаю IA / navigation / user flow
- [ ] 10 heuristics Nielsen применяю на автомате
- [ ] WCAG 2.1 AA — проверяю каждый экран
- [ ] Claude Design + Figma MCP + izde-skill используются ежедневно
- [ ] Получил feedback от middle/senior designer

---

## Phase 5 — Weeks 9–10: Capstone Project 🎯

**Goal:** реальный продукт middle+ уровня. Единица портфолио.

Выбираешь **Изде** как capstone (или похожий реальный продукт).

### Week 9

**Discovery + IA (1-2 дня):**
```
1. Brief на 1 страницу: audience, problem, success criteria
2. 3-5 конкурентов изучить:
   - Booking.com, Airbnb, Yandex.Недвижимость, Avito, Cian
   - Mobbin + их сайты
3. Собрать competitive insights (через Firecrawl MCP, если хочешь автоматизировать)
4. Разработать 3 core user flows:
   - "Найти аренду в конкретном районе"
   - "Забронировать с оплатой"
   - "Владелец выкладывает объявление"
```

**Wireframes (2 дня):**
```
1. Google Stitch (бесплатно) — 3-5 быстрых variants через промпт
2. Скопировать лучшее вручную в Figma
3. Low-fi → mid-fi iteration
```

**Watch (остаток видео):**
- Видео 11 (`19bVwESg7TU`) — Design App UI in 6 Minutes
- Видео 8 (`aYjKZS9WD7w`) — Generate UI Designs Faster
- Видео 14 (`FDPyLP6D-cs`) — UX Pilot + Figma

### Week 10

**Hi-fi execution (3 дня):**
```
1. Claude Design через claude.ai/design:
   - Onboarding с твоей Izde codebase (если код Изде есть)
   - Генерация 10+ экранов с capstone brief
2. Через Figma MCP переносим в Figma с izde-ui-kit library
3. Manual polish по каждому экрану
4. Edge states обязательно
```

**Prototype (1 день):**
```
1. Interactive prototype в Figma (variables, conditional logic)
2. + v0 Premium версия для production code demo:
   "Вот мой Figma дизайн, сгенерируй React + Next.js + Tailwind"
3. Deploy на Vercel (одна кнопка в v0)
```

**Review (1 день):**
```
1. Design review через Claude Design plugin (critique)
2. A11y audit через a11y-mcp
3. ADPList senior-designer session ($50 если не бесплатно)
4. Apply feedback
```

**Case study (1 день):**
```
Написать 1500-слов case study:
- Problem (context, constraints)
- Research (competitive, user flows, insights)
- Process (exploration, alternatives)
- Decisions + rationale
- Outcome (metrics, learnings)

Сохранить в 05_portfolio/izde_capstone/README.md
+ screenshots + Figma public link + v0 live URL
```

**Watch (финальные):**
- Видео 10 (`dBFOLQf4JsA`) — New AI UX/UI Tools
- Видео 13 (`wb44fMU6SIM`) — AI Design Review
- Видео 15 (`11ixIV656X0`) — New UX/UI Tools

**Deliverable Phase 5:** полный capstone в `05_portfolio/izde_capstone/`:
```
05_portfolio/izde_capstone/
├── README.md                    (case study 1500 words)
├── figma/                       (Figma file link + backup)
├── prototype/                   (v0 live URL + screenshots)
├── design-system/               (izde-ui-kit.fig v1.0)
├── a11y-report.md              (WCAG compliance)
└── screenshots/                 (all key screens)
```

**Self-check Phase 5:**
- [ ] Могу рассказать проект за 10 минут без запинки: problem → decision → tradeoff
- [ ] DS переиспользовалась без переработки
- [ ] Есть a11y-отчёт
- [ ] Random developer понимает экраны без объяснений
- [ ] Готов постить в Read.cv / Dribbble без стыда

---

## Phase 6 — Post Week 10: Портфолио + job hunt

### Week 11: публичное портфолио

```
1. Создать Read.cv профиль
   - About (кто ты, что делаешь)
   - Capstone case study как featured
   - Links: Figma prototype, v0 live demo
2. LinkedIn update
   - Headline: "Backend Engineer → Design Engineer"
   - Highlighted: capstone + side projects
3. Dribbble (опционально)
   - 3-4 shots из capstone
```

### Week 12: Networking + interview prep

```
1. ADPList mock interview session (бесплатно)
2. Применить на 3-5 Design Engineer позиций:
   - Linear, Vercel, Figma, Stripe, небольшие стартапы
3. Portfolio review prep:
   - 15-минутная презентация capstone
   - Whiteboard ready: любая задача с Nielsen heuristics
```

Если цель — не job hunt а свой проект (Изде actual product):
```
1. Портфолио как sales tool — landing Изде.com с demo
2. Первые 10 beta-пользователей → real feedback → iterate
3. Еженедельный дайджест через Claude Cowork scheduled task
```

---

## Бюджет

### Месячные (на 3 месяца)

| Item | Цена | Месяцы |
|------|------|--------|
| Figma Pro | $16 × 3 = $48 | 1-3 |
| Claude Pro annual | $17 × 3 = $51 | 1-3 |
| Mobbin | $25 × 3 = $75 | 1-3 |
| v0 Premium | $20 × 1 = $20 | с 7-8 недели |
| **Subtotal monthly** | **~$194** | |

### One-time

| Item | Цена |
|------|------|
| Refactoring UI | $129 |
| **Subtotal one-time** | **$129** |

### Critique (критично)

| Item | Цена | Частота |
|------|------|---------|
| ADPList 1:1 | FREE | Каждые 2 недели (сессии 2, 4, 6, 8, 10) |
| Freelance designer review | $100 × 2 = $200 | После недель 4 и 8 |
| **Subtotal critique** | **$200** | |

### **Итого за 10 недель: ~$523**

---

## Критик каждые 2 недели — schedule

| Week | Кто ревьюит | Что показать | Focus |
|------|-------------|--------------|-------|
| 2 | ADPList ментор (FREE) | 10 перерисовок + before/after | CRAP, basic hierarchy |
| 4 | Freelance designer ($100) | 3 landing варианта | Typography, color discipline |
| 6 | ADPList + freelance designer | izde-ui-kit v1 | DS structure, token architecture |
| 8 | Senior freelance designer ($100) | Full Izde flow 7-10 экранов | UX logic, a11y, edge cases |
| 10 | ADPList mock interview | Full capstone | Portfolio narrative, case study |

**Без critique — self-taught = blind spots.** Нельзя пропускать.

---

## Risk & Mitigation

| Риск | Mitigation |
|------|-----------|
| Теория без практики | Deliverable каждую неделю обязателен. Нет deliverable — нельзя идти дальше |
| Нагоняя с AI слишком рано | Weeks 1-4 без AI-генерации. Только как критик с Week 3 |
| Застревание на одной неделе | Если к середине недели нет deliverable — упрощать scope, не растягивать |
| DS не published или криво | Проверка на Week 6: промпт к Claude MCP. Если AI не использует компоненты → fix before Week 7 |
| Burnout | 10-12 ч/неделю максимум. 15+ → неделя отдыха |
| Изде не capstone | Выбрать другой реальный продукт. Главное — не абстрактный tutorial |
| Skill не работает | Тестируй на 3 промптах. Iterate 2-3 раза. Если не работает — упрости до 10 строк |

---

## Self-check финальный (после Week 10)

Проверь честно:

**Hard skills:**
- [ ] Figma Pro level: Variables, Auto Layout, Components + Variants, Dev Mode
- [ ] WCAG 2.1 AA compliance — на автомате
- [ ] Design tokens — понимаю primitive/semantic/component уровни
- [ ] Published library maintenance
- [ ] Claude Code + Figma MCP + custom skill — используется ежедневно
- [ ] v0 + React + Tailwind — могу генерить и править production code

**Soft skills:**
- [ ] Могу объяснить дизайн-решение на UX-языке
- [ ] Case study 1500 слов написан и понятен developer'у
- [ ] Выдерживаю design critique без обиды
- [ ] Договариваюсь со stakeholders о trade-off

**Portfolio:**
- [ ] 1 полный capstone (Изде) со case study
- [ ] 2-3 smaller pieces (weeks 7-8 flow, DS, etc)
- [ ] Read.cv или собственный сайт публично
- [ ] A11y compliance демонстрирована

Если 80%+ галочек — **ты middle-level Design Engineer готов apply.**
Если <60% — заплана 2-3 недели догона на слабые места.

---

## Next action — прямо сейчас

```
1. Открой claude.ai (браузер)
2. Settings → Profile → Billing → Pro annual $17/mo
3. Figma.com → Settings → Plan → Professional $16/mo
4. Mobbin.com → Subscribe $25/mo
5. Refactoringui.com → Buy $129
6. Вернись к этому файлу
7. Выполни Phase 0 step-by-step (90 минут)
```

После Phase 0 — откроешь `01_plan/LEARNING_PATH.md` Week 1 и начнёшь.

---

## Cross-references
- `../../01_plan/LEARNING_PATH.md` — оригинальный 10-недельный план (детали по неделям)
- `../../01_plan/PLAN.md` — 16 видео пайплайн
- `./AI_DESIGN_STACK_2026-04.md` — подробности AI-стека
- `../../02_reference/research/figma_write_to_canvas_2026-03.md` — Figma MCP verified details
- `../../02_reference/roadmap/` — вся теория по темам
- `../../INDEX.md` — master navigation

## Changelog
- **2026-04-20** — создан после всех research + discussions. Финальный master plan с Phase 0 setup + 5 фаз × 10 недель + Phase 6 job hunt.
