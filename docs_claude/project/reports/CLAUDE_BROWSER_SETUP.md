# Claude.ai Browser Setup — MCP + Skills + Projects (step-by-step)

> Детальное руководство как настроить claude.ai в браузере для работы с Figma.
> Дата: 2026-04-20. UI may change — описано по состоянию на apr 2026.

---

## TL;DR

В браузере claude.ai можно:
1. ✅ Подключить **MCP servers** (Figma + others) — через Settings → Connectors
2. ✅ Установить **Skills** (markdown instructions) — через Settings → Capabilities → Skills
3. ✅ Создать **Projects** (для прикрепления файлов/контекста) — главное меню → Projects
4. ⚠️ **Plugins** полноценно — в Cowork desktop (в браузере базовая поддержка)

**Минимум для Figma workflow:** MCP + Project с прикреплённым skill = достаточно.

---

## Часть 1 — MCP setup через браузер

### Шаг 1: Открыть Settings

```
1. Зайти на claude.ai (залогиниться как Pro)
2. Иконка профиля справа сверху (инициалы или аватар)
3. В выпадающем меню → Settings
```

### Шаг 2: Найти секцию Connectors / Integrations

```
В левой панели Settings ищи один из вариантов:
  ┌─────────────────────────────┐
  │ Settings                     │
  ├─────────────────────────────┤
  │ Profile                      │
  │ Appearance                   │
  │ Notifications                │
  │ Privacy                      │
  │ Capabilities                 │
  │ ★ Connectors                 │ ← сюда
  │   (или "Integrations")       │
  │   (или "MCP Servers")        │
  │ Account                      │
  │ Data controls                │
  └─────────────────────────────┘
```

UI иногда меняет названия. Ищи пункт связанный с **connectors / integrations / MCP**.

### Шаг 3: Добавить Figma MCP

```
В секции Connectors:
  ┌─────────────────────────────────────────┐
  │ Connectors                               │
  │                                          │
  │ Available integrations:                  │
  │   □ Google Drive                         │
  │   □ Gmail                                │
  │   □ Google Calendar                      │
  │   □ Slack                                │
  │   □ GitHub                               │
  │   □ Notion                               │
  │   □ ...                                  │
  │                                          │
  │   ┌──────────────────────────────────┐  │
  │   │ + Add custom connector           │  │ ← кликнуть
  │   └──────────────────────────────────┘  │
  └─────────────────────────────────────────┘
```

Появляется форма:
```
┌──────────────────────────────────────┐
│ Add custom MCP connector              │
├──────────────────────────────────────┤
│ Name: [Figma                    ]    │
│ URL:  [https://mcp.figma.com/mcp]    │
│ Type: [HTTP         ▾]               │
│                                       │
│                  [Cancel] [Connect]   │
└──────────────────────────────────────┘
```

Нажимаешь **Connect**.

### Шаг 4: OAuth в Figma

```
1. Открывается новое окно Figma
2. Если не залогинен — login в Figma
3. Figma показывает permission request:
   "Claude is requesting access to your Figma files"
4. Scope должен включать:
   - View files
   - Edit files (нужен Full seat!)
   - Read libraries
5. Нажимаешь "Allow"
6. Окно закрывается, возвращаешься в claude.ai
```

### Шаг 5: Проверка что работает

```
В любом новом чате claude.ai набрать:

  Проверь что Figma MCP подключён. Покажи whoami tool результат.

Ожидаемый ответ:
  "Подключён к Figma как [твой email]. Seat: Full.
   Available tools: use_figma, generate_figma_design,
   get_variable_defs, search_design_system, ...".

Если говорит "Figma не найден" — connector не подключился.
Переподключи через Settings → Connectors → Figma → Reconnect.
```

---

## Часть 2 — Skills setup через браузер

### Что такое Skills в claude.ai browser

Skills = markdown-инструкции, которые Claude **читает перед каждым промптом** и применяет правила.

В браузере Skills доступны через **Capabilities** или через **Projects**.

### Способ A — Через Capabilities (глобальные skills)

```
1. Settings → Capabilities → Skills
2. Видишь список встроенных skills + "+ Custom skill"
3. Клик "+ Custom skill"
4. Форма:
   ┌──────────────────────────────────────────┐
   │ Create custom skill                       │
   ├──────────────────────────────────────────┤
   │ Name:        [Izde Design Rules      ]   │
   │ Description: [Design rules for Izde  ]   │
   │ Content:                                  │
   │ ┌────────────────────────────────────┐   │
   │ │ # Izde Design System Rules         │   │
   │ │                                     │   │
   │ │ ## Компоненты                      │   │
   │ │ - CTA → izde/button/primary       │   │
   │ │ - Поиск → izde/input/search       │   │
   │ │ ...                                 │   │
   │ └────────────────────────────────────┘   │
   │                                           │
   │                [Cancel]  [Save skill]     │
   └──────────────────────────────────────────┘
5. Save — skill активен на всех чатах.
```

### Способ B — Через Projects (рекомендую, чище)

Projects = контейнеры для чатов с общим контекстом. Удобнее чем глобальные skills.

```
1. Главное меню claude.ai → левая панель → + New Project
2. Назвать "Izde Design"
3. Внутри проекта:
   ┌──────────────────────────────────────────┐
   │ Izde Design                               │
   ├──────────────────────────────────────────┤
   │ Description:                              │
   │ [Design work for Izde rental platform]   │
   │                                           │
   │ Custom instructions:                      │
   │ [Весь текст izde-skill.md сюда         ] │
   │                                           │
   │ Knowledge (files):                        │
   │ [+ Add files]                             │
   │                                           │
   │ Connectors:                               │
   │ ☑ Figma                                   │
   │                                           │
   │ Chats:                                    │
   │ (пусто)                                   │
   │                                           │
   │                      [Save project]       │
   └──────────────────────────────────────────┘
```

**В Custom instructions прикрепляешь свой izde-skill.md:**

```markdown
# Izde Design System Rules

Когда создаёшь любой экран для Изде:

## Компоненты (строго из library)
- CTA → izde/button/primary
- Secondary → izde/button/secondary
- Поиск → izde/input/search
- Карточка жилья → izde/card/property

## Брендинг
- Оранжевый: izde/color/brand/primary
- Шрифт: Inter через izde/font/*

## Spacing
Только: 4, 8, 16, 24, 32, 48 через izde/spacing/*

## Fallback
Если компонент отсутствует — остановись и спроси.
НЕ создавай plain frame.
```

**В Knowledge загружаешь файлы:**

```
Можно прикрепить:
- izde-brand-guidelines.pdf (если есть)
- competitor-research.md
- izde-ui-kit-inventory.md (список твоих компонентов)
- screenshots текущего product
- user-personas.md
```

Всё что в Project Knowledge — Claude читает в каждом чате этого Project.

### Как это используется

```
В чате внутри Project "Izde Design":

Промпт: "Создай через Figma MCP экран поиска жилья"

Claude автоматически:
1. Читает Project instructions (твой izde-skill)
2. Читает прикреплённые файлы
3. Использует Figma MCP connector
4. Применяет ВСЕ твои правила в генерации
```

**Тот же промпт в обычном чате (вне Project):**
```
Claude не знает про izde-skill →
генерирует generic экран без твоих компонентов.
```

Поэтому **Projects = правильный путь** для работы над Изде.

---

## Часть 3 — Plugins в браузере

Короткий ответ: **частично, не полноценно.**

### Что есть в браузере

- **Connectors** (same as MCP) — Gmail, Drive, Figma, Slack, GitHub из marketplace
- **Skills** — свои и встроенные
- **Projects** — с custom instructions + knowledge

### Что только в Cowork desktop

- Полный **Plugins marketplace** (100+ плагинов с claude.com/plugins)
- **Scheduled tasks** (еженедельный дайджест)
- **Dispatch** (background tasks)
- **Computer use** (research preview)

### Для Figma workflow — что нужно из plugins

Главное что нужно из плагинов — **figma@claude-plugins-official** (для /implement-design, /create-design-system-rules, /code-connect-components).

**В браузере:** эти команды недоступны напрямую, но Figma MCP сам по себе даёт ту же функциональность через свои 15 tools. Плагин — это обёртка над MCP, без неё тоже работает, просто без удобных slash-команд.

**Вывод:** для browser workflow плагины **не обязательны**. MCP + Skills + Projects = 90% возможностей.

Если потом захочешь полных плагинов — скачай Cowork desktop с `claude.com/product/cowork` (бесплатно, тот же Pro account).

---

## Часть 4 — Claude Design в браузере

**`claude.ai/design`** — отдельный web-интерфейс (НЕ чат) для дизайна через промпты.

### Когда использовать

- Когда нужен полноценный visual canvas (как у Figma Make, но от Claude)
- Hi-fi prototype из codebase + brand
- Экспорт в Canva / PDF / PPTX / HTML

### Setup

```
1. claude.ai/design → Get access
2. Research preview onboarding:
   - Upload code repo (или указать GitHub)
   - Upload brand guidelines (если есть)
   - Connect Figma (OAuth)
3. Claude читает codebase → извлекает design system
4. Готов принимать промпты типа:
   "Создай новую landing page для Изде в нашем стиле"
```

### Работает полностью в браузере. Desktop не нужен.

---

## Часть 5 — Полный setup checklist для Izde (браузер-only)

```
☐ 1. Figma Pro подписка (Full seat) - figma.com/pricing
☐ 2. Claude Pro annual - claude.com/pricing
☐ 3. claude.ai → Settings → Connectors → Add Figma MCP
     URL: https://mcp.figma.com/mcp → OAuth
☐ 4. Проверка: новый чат → "whoami через Figma" → должен вернуть seat info
☐ 5. claude.ai → + New Project → "Izde Design"
     a. Custom instructions: paste izde-skill.md content
     b. Connectors: enable Figma
     c. Knowledge: upload brand files если есть
     d. Save
☐ 6. (Опционально) claude.ai/design → Get access
     — для hi-fi prototype workflow через web UI
☐ 7. (Опционально позже) Cowork desktop с claude.com/product/cowork
     — когда захочется scheduled tasks или full plugins
```

**Всё что выше — полностью в браузере. Никакого терминала.**

---

## Часть 6 — Verification tests

После setup — 3 теста чтобы убедиться что работает.

### Test 1: MCP basic

```
В любом чате claude.ai:

Промпт: "Проверь Figma MCP. Вызови whoami tool и verify что
я могу писать в файлы."

Ожидается:
- Email твой
- Seat: Full (если Dev — не будет работать в team files)
- List available tools включает use_figma
```

### Test 2: Skill работает в Project

```
В чате внутри Project "Izde Design":

Промпт: "Какие правила у меня в izde-skill? Перечисли
все пункты по памяти."

Ожидается:
Claude пересказывает твой skill content. Если вместо этого
он говорит "я не вижу инструкций" — Project instructions
не прикреплены правильно.
```

### Test 3: Full workflow (нужна published library)

```
⚠️ Этот тест работает только после Week 5-6 когда есть published Izde library.

В Project "Izde Design" чат:

Промпт: "Через Figma MCP создай в новом draft-файле экран
'Test Search' 375×812. Используй компоненты izde/*.
Если компонента нет — остановись и спроси."

Ожидается:
1. Claude вызывает search_design_system → находит твои izde/*
2. Создаёт instances компонентов (не plain frames)
3. Применяет izde/spacing/* variables
4. Возвращает screenshot + список использованного

Если Claude сделал plain frames вместо components →
либо library не published, либо MCP не нашёл.
```

---

## Troubleshooting

| Проблема | Причина | Лечение |
|----------|---------|---------|
| «Figma tool not found» | MCP не подключён | Settings → Connectors → Figma → Reconnect |
| «Permission denied» при создании фрейма | Dev seat или нет edit permission | Upgrade to Full seat, check file sharing settings |
| AI создаёт plain frames вместо компонентов | Library не published или нет в team | В Figma: Assets → Libraries → Publish, проверь team access |
| Claude не применяет izde-skill | Проект не активен, или skill не прикреплён | Проверь что пишешь в Project, не в обычный чат |
| Rate limit errors | Упёрся в 20KB per tool call | Дроби задачу (1 секция экрана за раз) |

---

## Cross-references
- `./MASTER_PLAN_2026-04-20.md` — общий план 10 недель
- `./AI_DESIGN_STACK_2026-04.md` — полный стек инструментов
- `../../02_reference/research/figma_write_to_canvas_2026-03.md` — Figma MCP verified spec
- `../../01_plan/LEARNING_PATH.md` — week-by-week course

## Changelog
- **2026-04-20** — создан. Step-by-step setup claude.ai browser для Figma workflow (MCP + Skills + Projects + Claude Design web).
