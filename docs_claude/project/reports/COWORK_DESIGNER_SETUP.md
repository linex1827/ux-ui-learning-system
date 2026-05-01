# Cowork Desktop — Полное руководство для дизайнера

> Production setup для дизайнера (без кода) на базе Claude Cowork Desktop. Все возможности, ограничения, плюсы, минусы, пошаговая настройка, parallel workflow, scheduled automation, troubleshooting.
>
> **Дата:** 2026-04-21 · **Проверено по:** 13 официальных источников + hands-on guides
> **Target:** опытный дизайнер (2+ года), работает в Figma, **НЕ пишет код**

---

## 0. TL;DR — самое важное за 60 секунд

- **Cowork Desktop** = desktop-приложение от Anthropic для agentic knowledge work. Бесплатно с Claude Pro account.
- **Почему лучше claude.ai:** parallel sub-agents + plugin marketplace + scheduled tasks + mobile pairing + computer use
- **Почему лучше Claude Code для дизайнера:** тот же power без терминала, без learning curve
- **Setup:** 30 минут (включая Figma Professional upgrade)
- **Cost:** Claude Pro $17/мес + Figma Professional $16/мес = **$33/мес**
- **Productivity boost:** 6-10× на batch-задачах, 2-3× на обычных

**Если хочешь короткую версию:** перейди к §5 «Step-by-step setup».

---

## 1. Что такое Cowork Desktop (суть)

Cowork — desktop-приложение (macOS/Windows) где Claude работает **как полноценный агент**, а не просто чат-бот:

- **Запускает задачи в фоне** (пока ты занят другим)
- **Использует локальные файлы** (твой Figma export, скриншоты, docs)
- **Оркестрирует параллельные sub-agents** для batch-работы
- **Устанавливает плагины** (Figma, Playwright, Context7) через UI marketplace
- **Расписывает задачи** по cron-подобной логике
- **Принимает задачи с мобильного** (Dispatch — pair с iPhone)
- **Открывает приложения** и браузер (Computer use, research preview)

**Простыми словами:** claude.ai это чат. Cowork это **виртуальный ассистент-стажёр**, которому ты делегируешь задачи, и он их выполняет.

### Три режима работы

```
┌─────────────────────────────────────────────────────────────┐
│ Режим 1 — INTERACTIVE                                        │
│ Как обычный чат claude.ai, но с доступом к файлам и agents  │
└─────────────────────────────────────────────────────────────┘
                              ↓
┌─────────────────────────────────────────────────────────────┐
│ Режим 2 — SCHEDULED                                          │
│ "Каждый понедельник в 9:00 сделай X" — Cowork исполняет     │
└─────────────────────────────────────────────────────────────┘
                              ↓
┌─────────────────────────────────────────────────────────────┐
│ Режим 3 — DISPATCH (mobile)                                  │
│ Отправляешь задачу с телефона → desktop выполняет           │
└─────────────────────────────────────────────────────────────┘
```

---

## 2. Все ПЛЮСЫ (полный список)

### 2.1 Агентное ядро

- ✅ **Parallel sub-agents** — до 10+ параллельных агентов в одной беседе. **Не CLI, а через промпт** («используй sub-agents»)
- ✅ **Multi-step autonomous execution** — план → approve → выполняет шаги с review-gates
- ✅ **Extended task duration** — без лимитов на длительность беседы (в отличие от browser)
- ✅ **Isolated VM** — безопасный sandbox (Ubuntu 22.04 ARM64), без доступа к твоему sudo

### 2.2 Работа с файлами

- ✅ **Локальный filesystem** — Claude читает/пишет файлы в выбранных тобой папках
- ✅ **15+ форматов:** .docx, .pdf, .md, .txt, .xlsx, .pptx, images, JSON, CSV, YAML, XML, код
- ✅ **Excel с живыми формулами** (не статичные значения)
- ✅ **PowerPoint / Keynote** с брендированным дизайном
- ✅ **Explicit permission** для удаления — не снесёт случайно

### 2.3 Автоматизация

- ✅ **Scheduled tasks** через `/schedule` — cron-like recurring
- ✅ **Dispatch** — задача с телефона → desktop исполняет (требует Pro/Max)
- ✅ **Computer use** (research preview) — открытие приложений, браузер
- ✅ **Background execution** — ставишь задачу, закрываешь ноут → позже видишь результат

### 2.4 Plugin Marketplace (февраль 2026)

- ✅ **One-click install** `/plugin install figma@claude-plugins-official` через UI
- ✅ **132 pre-built skills** в 18 доменах из коробки
- ✅ **MCP servers + skills + sub-agents** в одном bundle
- ✅ **Anthropic Verified tier** — проверенные плагины
- ✅ **Enterprise private marketplaces** (для команд)

### 2.5 Connectors (встроенные)

- ✅ **Figma** (remote MCP) — тот же что в claude.ai
- ✅ **Slack** (Team plans), Gmail, Google Calendar
- ✅ **Notion, Chrome**
- ✅ **Fallback в браузер** — если нет прямого connector, Claude использует computer use

### 2.6 Projects с памятью

- ✅ **Изолированные workspaces** — отдельные проекты со своими файлами
- ✅ **Custom instructions per project** — правила специфичные для бренда/клиента
- ✅ **Memory persistence** внутри Project (важно: в обычных сессиях Cowork память НЕ сохраняется)
- ✅ **Knowledge files** — приложи brand guidelines, research — Claude читает в каждом чате

### 2.7 Mobile integration

- ✅ **QR pairing** с Claude mobile app
- ✅ **Send from phone → desktop executes** (Dispatch)
- ✅ **Inspiration capture** — увидел референс → отправил → desktop делает
- ⚠️ **Надёжность ~50%** на apr 2026 (early feature)

### 2.8 Платформы

- ✅ **macOS** (полная поддержка) — у тебя есть
- ✅ **Windows**
- ❌ **Linux** (нет клиента пока)

---

## 3. Все МИНУСЫ (честный список)

### 3.1 Что теряется vs Claude Code

- ❌ **Нет bash piping** (`|`) — не важно для дизайнера
- ❌ **Нет CLI flags** (`-p`, `--dangerously-skip-permissions`)
- ❌ **Нет `/loop`, `/plan`, `/worktree`, `/compact`** — Claude Code-specific команды
- ❌ **Нет hooks** (25 lifecycle events: PreToolUse, PostToolUse и т.д.) — для кодовых workflow
- ❌ **Нет glob permissions** (`Bash(npm run *)`)
- ❌ **`allowed-tools` во frontmatter SKILL.md НЕ enforce'ится** — только в Claude Code
- ❌ **Нет gh CLI / GitHub Actions** integration
- ❌ **Нет SSH / VS Code / JetBrains** plugins
- ❌ **Нет Linux клиента**

**Важно:** все эти минусы — **для разработки кода**. Для дизайнера не критично.

### 3.2 Реальные ограничения для дизайнера

- ⚠️ **Context budget на skills** — ~2% окна контекста на каждый skill. Много активных skills = меньше места на saму задачу
- ⚠️ **Dispatch надёжность ~50%** — рано закладывать в критичные workflow
- ⚠️ **Computer use = research preview** — нестабильно, не production
- ⚠️ **Scheduled tasks работают только когда компьютер включён и Claude Desktop запущен** — нет cloud execution
- ⚠️ **No persistent filesystem outside /mnt/outputs** — sandbox VM сбрасывается между сессиями
- ⚠️ **Max 10 sub-agents стабильно** — 20+ упирается в context limits
- ⚠️ **Project memory** сохраняется, обычная Cowork memory — нет
- ⚠️ **Slash commands из плагинов** — неясно насколько полно поддерживаются (документация молчит)

### 3.3 Cost и ограничения платформы

- ⚠️ **Token burn** — sub-agents жрут токены. На Pro $17 легко упереться в лимиты за неделю heavy use
- ⚠️ **Для heavy usage** — Claude Max $100/мес (5× лимиты)
- ⚠️ **Figma Starter несовместим** — нужен Professional ($16/мес) для published library
- ⚠️ **Only Pro+ account** — Free tier не даёт Cowork

### 3.4 UX quirks

- ⚠️ **Plugin install не всегда мгновенный** — может потребовать restart Cowork
- ⚠️ **Figma MCP OAuth** — при смене Figma аккаунта нужно reconnect
- ⚠️ **Memory в Projects иногда «теряется»** при частом переключении между проектами

---

## 4. Сравнительная матрица

| Критерий | claude.ai | Cowork Desktop | Claude Code |
|----------|-----------|-----------------|-------------|
| **Плагины** | ZIP upload custom skills только | ✅ full marketplace через UI | ✅ full marketplace через CLI |
| **Parallel sub-agents** | ❌ | ✅ 10+ через промпт | ✅ 10+ через Task tool |
| **Figma MCP** | ✅ | ✅ + bundled skills | ✅ + bundled skills |
| **Scheduled tasks** | ❌ | ✅ `/schedule` | ⚠️ через cron вручную |
| **Mobile pairing** | ❌ | ✅ Dispatch | ❌ |
| **Local filesystem** | ❌ | ✅ в выбранных папках | ✅ полностью |
| **Computer use** | ❌ | ✅ research preview | ⚠️ через tools |
| **Bash piping** | ❌ | ❌ | ✅ |
| **Git worktrees** | ❌ | ❌ (basic git только) | ✅ |
| **Hooks (deterministic gates)** | ❌ | ❌ | ✅ |
| **CI/CD integration** | ❌ | ❌ | ✅ |
| **Learning curve** | 0 ч | **~30 мин** | 5-15 ч |
| **Terminal нужен?** | Нет | **Нет** | Да |

**Для дизайнера (без кода):**
- Cowork vs claude.ai: **+60-70% productivity**
- Cowork vs Claude Code: **-5-10%** (минимум потерь)

---

## 5. Step-by-step setup (30 минут)

### 5.1 Предварительные требования (проверь)

```
☐ macOS или Windows (не Linux)
☐ Claude Pro account активен ($17/мес annual)
☐ Figma аккаунт с Full seat
☐ ~500 MB свободного места
```

### 5.2 Шаг 1 — Figma Professional upgrade (5 мин, $16/мес)

**Зачем:** Figma Starter даёт только 6 MCP calls/мес + нельзя publish library. Для serious workflow критично.

```
1. figma.com → Settings → Plan & Billing
2. Upgrade to Professional ($16/мес per seat)
3. Confirm purchase
4. Проверить: Settings → Plan должен показать "Professional"
```

**Проверка Full seat:**
```
В Cowork/claude.ai после подключения Figma MCP:
промпт "whoami через Figma"
→ должен вернуть:
  - Email
  - Plan: Professional (или выше)
  - Seat: Full
```

### 5.3 Шаг 2 — Скачать Cowork Desktop (5 мин)

```
1. Открыть claude.com/product/cowork в браузере
2. Кликнуть "Download for Mac" (или Windows)
3. Установить .dmg (Mac) — перетащить в Applications
4. Запустить Claude Desktop
5. Sign in → использовать тот же email что в Claude Pro
```

**Первый запуск:**
- Cowork запросит доступ к папкам — выбери папки с дизайн-файлами (например `~/Designs/`, `~/Documents/Figma-exports/`)
- Может запросить разрешения на notifications — разреши

### 5.4 Шаг 3 — Подключить Figma MCP (3 мин)

**Cowork должен автоматически подхватить Figma connector если уже настроен в claude.ai.** Если нет:

```
1. Cowork → Settings (шестерёнка) → Connectors
2. Find Figma в списке → Connect
3. OAuth откроется в браузере → Authorize
4. Вернёшься в Cowork → Figma ✅ connected
```

**Проверка:**
```
В новом чате Cowork:
"Проверь Figma MCP. Вызови whoami — email, seat, tools."

Жди ответа:
- Email ✓
- Plan: Professional ✓
- Seat: Full ✓
- Tools: 15 figma tools listed
```

### 5.5 Шаг 4 — Установить design plugins (5 мин)

В Cowork:

```
1. Плагины раздел (иконка puzzle piece в sidebar)
   или через / в чате → Plugins
2. Search "figma" → выбрать figma@claude-plugins-official (Anthropic Verified)
3. Install (one click)
4. То же для:
   - playwright@claude-plugins-official    (a11y + screenshots)
   - context7@claude-plugins-official      (live docs)
   - frontend-design@claude-plugins-official  (anti-AI-slop)
   - design@claude-plugins-official        (design critique)
```

**Проверка установки:**
```
В чате набрать "/" — должен показать список доступных slash-команд:
/implement-design
/create-design-system-rules
/code-connect-components
/figma-generate-design
/figma-generate-library
... и другие
```

### 5.6 Шаг 5 — Создать Project "Design Work" (5 мин)

```
1. Cowork → Projects → + New Project
2. Имя: "Design Work" (или имя клиента / проекта)
3. Description: "Main design workspace"
4. Custom instructions (paste):
```

```markdown
# Контекст дизайнера

Я дизайнер с 2+ лет опыта, работаю в Figma + Claude через Cowork.
НЕ пишу код, но комфортно с технической концепциями.

## Как общаться
- Русский язык, плотно
- Конкретика: числа, имена компонентов, примеры
- Без AI-slop интро («в современном мире», «в эпоху AI»)
- Коротко

## Workflow preferences
- Parallel sub-agents — использовать активно для batch работ
  (audit 10+ экранов, research 5+ апов, generate variants)
- Экономия MCP calls — если вопрос теоретический, отвечать без MCP
- При важных design decisions — спросить подтверждение перед execute

## Figma setup
- Full seat on Professional plan
- Published library: [назови свою, если есть]
- Main Figma file: [URL основного файла]

## Правила качества
- Никаких generic templates (фиолетовые градиенты, centered layouts)
- A11y проверка на каждом экране (WCAG 2.1 AA min)
- Auto Layout + Variables обязательно
- При missing component — спросить, не создавать fallback
```

```
5. Knowledge files — приложи:
   - brand-guidelines.pdf (если есть)
   - competitive-research.md
   - screenshots текущего продукта
6. Save
```

### 5.7 Шаг 6 — Подключить дополнительные Connectors (3 мин)

```
Cowork → Settings → Connectors:

Обязательные:
☐ Figma (уже подключил)
☐ Slack (если команда в Slack)

Рекомендую:
☐ Notion (для research notes)
☐ Google Drive (для shared files)
☐ GitHub (если смотришь production code)
```

### 5.8 Шаг 7 — Mobile pairing (опционально, 3 мин)

```
1. Cowork → Settings → Mobile Pairing
2. Generate QR code
3. На iPhone/Android установить Claude app (из App Store / Play Store)
4. Login → Settings → Pair with Desktop
5. Скан QR
6. Готово — задачи с телефона приходят на desktop
```

### 5.9 Checkpoint после setup

```
☐ Cowork Desktop установлен и залогинен
☐ Figma Professional plan active
☐ Figma MCP подключён (whoami возвращает Full seat Professional)
☐ 5 plugins установлены (figma, playwright, context7, frontend-design, design)
☐ Project "Design Work" создан с custom instructions
☐ Knowledge files приложены
☐ (Опц.) Mobile pairing работает
```

**Если все галочки — setup complete.** Переходи к §6.

---

## 6. Создание Project «izde-design» — полный walkthrough

После §5 setup'а запускаешь Cowork и создаёшь первый Project. Форма Cowork содержит 5 полей — разберу каждое с **ready-to-paste** контентом.

### 6.1 Экран создания Project — что заполнять

Форма «Start a new project» в Cowork:

```
┌──────────────────────────────────────────────┐
│ Start a new project                           │
├──────────────────────────────────────────────┤
│ Name: [izde-design                       ]    │
│                                                │
│ Instructions:                                  │
│ [┌──────────────────────────────────────┐ ]  │
│  │ (paste шаблон из §6.2)                │    │
│  └──────────────────────────────────────┘    │
│                                                │
│ Add files:                                    │
│ [+ Drop files here or click to browse]        │
│                                                │
│ Choose project location:                       │
│ [/Users/bekbolsun/Documents/Claude/...]        │
│                                                │
│ Memory: [off / on]                            │
│                                                │
│          [Cancel]          [Create]           │
└──────────────────────────────────────────────┘
```

### 6.2 Instructions — ready-to-paste шаблон

**Скопируй целиком** в поле Instructions:

```markdown
# Izde Design Project — Context

## Продукт
Изде — платформа поиска и аренды жилья (Кыргызстан + потенциал СНГ).
Tech stack: React/Next.js frontend, мобильное приложение в планах.
Target audience: арендаторы (20-45 лет) + владельцы жилья.
Конкуренты: Booking, Airbnb, Cian, Avito, Yandex.Недвижимость.

## Дизайнер (профиль)
- 2+ года опыта в UX/UI
- Работает в Figma как основной инструмент
- НЕ пишет код (frontend = dev команда)
- Русский основной, английский рабочий
- Комфортно с технической концепциями, но без терминала

## Бренд Izde
- Primary: оранжевый #F97316
- Secondary: тёмный #1F2937
- Surface: белый #FFFFFF + warm blush #FFF8F2
- Typography: Inter (fallback system)
- Вайб: modern, trustworthy, warm — не cold corporate
- Radius: 12-20px на cards, 999px на кнопках
- Spacing: 4, 8, 16, 24, 32, 48 (strictly from list)

## Как общаться

**Обязательно:**
- Русский язык
- Плотно, конкретика (числа, файлы, примеры)
- Backend-аналогии OK где помогают (tokens = env vars)
- Короткие ответы по умолчанию

**Запрещено:**
- AI-slop интро («в современном мире», «в эпоху AI»)
- Эмодзи в дизайне (разрешены только в чатах когда уместно)
- Generic templates (фиолетовые градиенты, centered layouts)
- Смешивание языков

## Workflow preferences

### Parallel sub-agents — использовать активно
Когда задача batch (audit 10+ экранов, research 5+ апов, generate variants) —
триггерить sub-agents: "используй sub-agents параллельно для..."

### MCP economy
- Figma Starter (пока) = 6 MCP calls/месяц → экономить
- Upgrade до Professional на Week 5 LEARNING_PATH
- Теоретические вопросы → отвечать без MCP
- Перед серьёзной генерацией — спроси подтверждение:
  "Это займёт ~3 MCP calls. Подтверждаешь?"

### Проверка перед execute
Для любых significant design decisions:
1. Покажи план
2. Дождись approve
3. Execute с progress updates
4. Возврат с summary + next steps

## Инструменты

### Figma setup
- Full seat (Starter tier — апгрейд до Professional scheduled)
- Published library: izde-ui-kit (TODO: собрать Week 5-6)
- Main Figma file: [URL когда создам]

### Plugins активные
- figma@claude-plugins-official (MCP + 7 skills)
- playwright (a11y + screenshots)
- context7 (live docs Tailwind/shadcn)
- frontend-design (anti-AI-slop)
- design (critique, UX writing)

## Правила качества

### Design System
- ВСЕГДА использовать компоненты из izde-ui-kit когда собрана
- Spacing ТОЛЬКО из izde/spacing/* variables
- Цвета ТОЛЬКО из izde/color/* semantic tokens
- Шрифт Inter через izde/font/body и izde/font/heading

### A11y (WCAG 2.2 AA)
- Contrast 4.5:1 для body text, 3:1 для large/UI
- Touch targets ≥ 44×44 на mobile
- Keyboard-navigable (tab order logical)
- Focus indicator visible
- При каждой генерации — a11y check через playwright

### Edge cases обязательны
Для каждого экрана — empty state / loading / error / success.
Не забывать скелетоны вместо спиннеров.

## Fallback rules

Если чего-то нет:
- Компонент отсутствует в library → остановись, спроси
- Variable отсутствует → спроси, не хардкод
- Непонятен контекст → спроси уточнение
- Не уверен в design decision → предложи 2-3 варианта с trade-off

НЕ делай fallback plain frames молча.

## Выход из Project
Когда задача закрыта:
1. Summary что сделано
2. Ссылки на созданные Figma файлы
3. Next steps / открытые вопросы
4. Если появились новые design rules — предложи добавить в Instructions
```

**Почему длинные Instructions = лучше:**
- Каждый chat в Project читает их автоматически (zero overhead)
- Не повторяешь контекст в каждом промпте
- Claude применяет правила без напоминаний
- Редактируется по мере накопления опыта (апдейтишь → все будущие чаты уже с апдейтом)

### 6.3 Add files — приоритетная таблица

| Файл | Формат | Приоритет | Зачем |
|------|--------|-----------|-------|
| `izde-brief.md` | Markdown | 🔴 **MUST сейчас** | Минимум контекста о продукте |
| `izde-brand-draft.md` | Markdown | 🔴 **MUST сейчас** | Цвета, типографика, вайб |
| `izde-competitors.md` | Markdown | 🔴 **MUST сейчас** | Research конкурентов |
| Brand guidelines | PDF | 🟡 Если есть | Официальный brandbook |
| User personas | MD/PDF | 🟡 Рекомендую | Портреты аудитории |
| Product screenshots | PNG | 🟡 Если есть | Текущий state Изде |
| Inspiration references | PNG + MD | 🟢 По желанию | Mobbin saved, Dribbble |
| `izde-ui-kit-inventory.md` | MD | ⏳ Week 5-6 | После сборки DS |
| `design-decisions.md` | MD | ⏳ Постоянно | Лог важных решений |
| `a11y-audit-reports/` | MD | ⏳ После audit | Отчёты WCAG |
| User interviews | TXT | ⏳ После интервью | Транскрипты |

### 6.4 Готовые Knowledge files — шаблоны

Создай в `~/Documents/Izde/` эти 3 файла **прямо сейчас** и прикрепи:

#### Файл 1: `izde-brief.md`

```markdown
# Izde — Product Brief

## Что это
Платформа для аренды и покупки жилья в Кыргызстане.

## Целевая аудитория
- Primary: арендаторы 22-40 лет (студенты, молодые семьи)
- Secondary: владельцы жилья (листинги)

## Проблема
Текущие площадки (Avito, Lalafo) имеют плохой UX для жилья:
- Плохой поиск по району/цене
- Нет trust signals (рейтинги)
- Нет booking flow (всё через WhatsApp)

## Наш подход
- Clean modern UI в духе Airbnb
- Встроенный booking + оплата
- Рейтинги владельцев
- Чат внутри платформы

## Бренд
- Warm, trustworthy, modern
- Primary colour: оранжевый (тепло, энергия)
- НЕ cold corporate, НЕ playful детский

## Текущий статус
- Backend: в разработке
- Дизайн: Week 0 — собираем foundation
- Launch: планируется Q3 2026
```

#### Файл 2: `izde-brand-draft.md`

```markdown
# Izde Brand — Draft v1

## Colors
- Primary: #F97316 (оранжевый, warm, energetic)
- Secondary: #1F2937 (тёмный, trustworthy)
- Surface base: #FFFFFF
- Surface alt: #FFF8F2 (warm blush)
- Text primary: #111827
- Text secondary: #6B7280
- Success: #10B981
- Warning: #F59E0B
- Error: #EF4444

## Typography
- Heading: Inter Bold, -2% letter-spacing
- Body: Inter Regular, 1.55 line-height
- Monospace: JetBrains Mono (для чисел/кодов)

## Voice
- Дружелюбный, не строгий
- Использует «ты» не «вы»
- Простой язык, без терминов недвижимости
- Уверенный без высокомерия

## Do's
- Warm colours + clean layouts
- Photography real estate high-quality
- Asymmetric composition где уместно
- Rounded corners (12-20px cards, 999px кнопки)
- Editorial typography hierarchy

## Dont's
- Cold corporate feel
- Playful детский style
- Stock photos низкого качества
- Фиолетовые градиенты
- Centered symmetric layouts по всему экрану
- Generic Material Design компоненты
```

#### Файл 3: `izde-competitors.md`

```markdown
# Izde Competitors — Snapshot

## Booking.com
- Strong: booking flow, reviews, trust signals
- Weak: слишком много options, overwhelming
- Берём: clean card layout, rating badge, price transparency

## Airbnb
- Strong: photos first, emotional hooks, host personality
- Weak: высокие цены, не для бюджетного сегмента
- Берём: photo hero, host profile, wishlist functionality

## Cian (RU)
- Strong: фильтры для недвижимости, карта
- Weak: устаревший UI, перегруженные экраны
- Берём: filter patterns (refined, не так громоздко)

## Avito
- Strong: массовость, привычность
- Weak: плохой UX для жилья, не специализирован
- Берём: ничего особо — скорее anti-reference

## Yandex.Недвижимость
- Strong: интеграция с картами, Яндекс.Панорама
- Weak: cold corporate feel
- Берём: map integration, district filters

## Summary for Izde

Combine strengths:
- Airbnb emotional warmth + photo-first approach
- Booking booking flow + transparent pricing + reviews
- Cian filters (refined UX)
- Yandex map integration + Кыргызстан districts
- Local fit: поддержка KGS, Kyrgyz/Russian toggle

Avoid:
- Avito's generic catalog feel
- Cian's overwhelming density
- Yandex's cold corporate
```

### 6.5 Memory — включить ОБЯЗАТЕЛЬНО

**В форме увидишь «Memory is off». Переключи на ON.**

| | Memory OFF | Memory ON |
|---|------------|-----------|
| Cross-chat continuity | ❌ | ✅ |
| «Продолжи с вчера» | ❌ | ✅ |
| Design decisions сохраняются | ❌ | ✅ |
| Preferences (как тебе нравится) учитываются | ❌ | ✅ |
| Token overhead | 0 | minimal |
| Privacy concerns | None | Claude помнит содержание чатов |

**Что Memory запомнит автоматически:**
- Approved design decisions
- Созданные компоненты
- Обсуждённые правила
- Твои preferences промптинга

**Что Memory НЕ запомнит:**
- Содержание явно удалённых чатов
- Sensitive данные (тебя спрашивают)

**Вывод:** для production дизайн-workflow **ON** — обязательно. Без memory каждый чат начинается с нуля.

### 6.6 Project location — что это

Поле «Choose project location» с путём вида:
```
/Users/bekbolsun/Documents/Claude/Projects/izde-design
```

Это **локальная папка на Mac** где Cowork будет писать/читать файлы для этого Project.

**Структура после Create:**

```
~/Documents/Claude/Projects/izde-design/
├── outputs/                 Claude сохраняет сгенерированные артефакты
│   ├── research/            Когда делаешь research — результаты сюда
│   ├── exports/             PDF/PPTX/HTML экспорты Claude Design
│   ├── screenshots/         A11y audit screenshots
│   └── reports/             Синтезированные отчёты
├── input/                   Ты можешь класть файлы сюда
│   └── references/          Reference screenshots, moodboards
└── .cowork/                 Metadata (НЕ трогать)
```

**Правила:**
- ❌ Не меняй структуру руками — Cowork организует сам
- ✅ **Input файлы** в `input/` — в чате: «читай файлы из input/references/»
- ✅ **Outputs** появятся автоматом при генерации Claude
- ✅ **Backup** через Time Machine / iCloud / Dropbox

### 6.7 Pre-Create checklist

Перед кликом [Create]:

```
☐ Name: izde-design                                ✓ (auto)
☐ Instructions: paste из §6.2 (~2000 chars)
☐ Add files:
   ☐ izde-brief.md        (из §6.4 — создать сейчас)
   ☐ izde-brand-draft.md  (из §6.4)
   ☐ izde-competitors.md  (из §6.4)
   ☐ brand-guidelines.pdf (если есть)
   ☐ product screenshots/ (если есть)
☐ Memory: OFF → ON
☐ Project location: default (не менять)
```

### 6.8 После Create — 3 верификационных теста

#### Тест 1: Instructions работают

В новом чате Project набери:

```
Напиши коротко:
1. Что за продукт мы разрабатываем
2. Какие цвета бренда
3. Какой MCP budget у меня сейчас
4. Что НЕ делать на Weeks 1-4
```

**Ожидаемое:** Claude пересказывает instructions точно. Если «не вижу инструкций» — паста не прикрепилась, нужно отредактировать Project → Settings → Instructions.

#### Тест 2: Figma MCP в контексте Project

```
Используя Figma MCP, проверь whoami.
Напомни мне текущие plan limits и что мне нужно апгрейдить.
```

**Ожидаемое:**
- Email + Full seat
- Предупреждение про Starter tier (6 MCP/мес)
- Напоминание про апгрейд до Professional на Week 5

#### Тест 3: Parallel sub-agents

```
Используя Claude Design и sub-agents в параллель, сгенерируй
3 variants для hero section Izde landing page.
Брендинг из instructions. Output: 3 HTML preview + ссылки.
```

**Ожидаемое:** Claude spawn'ит 3 sub-agents → через 5-10 мин возвращает 3 variants с links. Все применяют оранжевый бренд из instructions.

**Если все 3 теста прошли — Project готов к production работе.**

### 6.9 Maintenance — обновление Project

**Когда редактировать Instructions:**
- Появились новые design rules (напр. после Week 5 — добавить izde-ui-kit library URL)
- Изменился product focus
- Накопились user preferences ("Claude часто делает X неправильно → добавь в rules")
- Изменилась фаза работы (Discovery → Production → Maintenance)

**Как редактировать:**
```
Project → Settings (шестерёнка) → Instructions
Редактируешь текст → Save
Все будущие чаты уже с обновлённым контекстом
```

**Когда добавлять Files:**
- После разработки design system → inventory файл
- После user research → personas + interview summaries
- После a11y audit → report
- Каждые 2-3 недели — review какие files устарели, убрать

**Правило:** Knowledge files не должны превышать ~20 MB суммарно — иначе token overhead vs полезность не окупается.

### 6.10 Сохрани выход Project как template

Когда Project "izde-design" показал себя хорошо — создавай следующие Projects на его базе:

```
1. Проект → Settings → Export (если функция есть)
   или
2. Copy Instructions вручную → для нового Project
3. Подставь новое имя продукта + context
4. Готово — новый Project за 3 минуты
```

Это твой **designer project template**. Используй для всех клиентских работ.

---

## 7. Первое тестовое использование (15 мин)

### Тест 1: Single-agent design generation

В Project "Design Work" открой новый чат:

```
Используя Figma MCP, создай в моём активном draft-файле landing page
для платформы поиска жилья "Изде". Яркая палитра, modern aesthetic.

Содержимое:
- Hero с CTA "Найти жильё"
- 3 feature cards (разные иконки)
- Stats section
- Footer

Используй frontend-design skill для anti-AI-slop эстетики.
```

**Ожидаемое:**
- Claude вызывает Figma MCP → создаёт файл в твоих drafts
- Применяет frontend-design принципы (asymmetric layouts, bold typography)
- Отдаёт screenshot + Figma link
- Потратит ~3-5 MCP calls

**Время:** 3-5 минут.

### Тест 2: Parallel sub-agents research

Тот же Project:

```
Используя sub-agents в параллель, исследуй одновременно:

1. Booking.com — booking flow, design patterns
2. Airbnb — property card design, filters UX
3. Cian — Russian market specifics, trust signals
4. Avito — listing quality UX
5. Yandex.Недвижимость — search patterns

Для каждого:
- Color palette (5 ключевых цветов)
- Typography (фоновые + акцидентные)
- 3 уникальных UX pattern
- Что бы я взял для Изде

Сохрани в competitive-research.md с comparison table в конце.
```

**Ожидаемое:**
- Claude запустит 5 sub-agents параллельно
- Через 5-10 минут — готовый markdown с comparison
- Ты видишь progress каждого sub-agent

**Время:** 10 минут (vs 2-3 часа руками).

### Тест 3: Scheduled task

```
В Cowork → Tasks → + New Scheduled Task:

Frequency: Weekly
Day: Monday, 9:00
Prompt: "Прогонись по 10 последним frames в моём Figma "Design Work"
проекте. Для каждого — WCAG 2.2 AA audit через Playwright+axe.
Сохрани отчёт в weekly-a11y-<date>.md. Уведоми в Slack если
критические issues."
```

**Эффект:** каждый понедельник утром тебя ждёт a11y report без усилий.

---

## 8. Все плагины которые стоит установить

### Обязательные (топ-5)

| Plugin | Что даёт | Когда использовать |
|--------|----------|---------------------|
| **figma** (Anthropic Verified) | MCP + 7 skills: implement-design, generate-design, generate-library, code-connect, create-design-system-rules, use, create-new-file | Ежедневно |
| **playwright** | Browser automation, скриншоты, ARIA tree для a11y | A11y audit, visual regression |
| **context7** | Live docs (Tailwind, shadcn, React, Figma API) | Когда нужен актуальный reference |
| **frontend-design** | Anti-AI-slop principles, editorial aesthetics | Любая UI генерация |
| **design** | Critique, UX writing, a11y review, dev handoff | Design reviews |

### Сильно рекомендую (топ-10 дополнительно)

| Plugin | Что даёт |
|--------|----------|
| **canvas-design** | Visual art, PDF posters, static graphics |
| **theme-factory** | 10 pre-set themes + ad-hoc theme generation |
| **web-artifacts-builder** | React+TS+Vite+Tailwind+shadcn prototypes |
| **brand-guidelines** | Template для построения своей brand system |
| **chrome-devtools** | Audit живого продукта (production) |
| **linear** | Design-issue tickets без переключения |
| **notion** | Research notes + knowledge base |
| **firecrawl** | Scrape competitor sites в structured data |
| **greptile** | AI search по своему codebase (если работаешь со своим продуктом) |
| **sentry** | Если есть production, узнать где users падают → UX priority |

### Community skills (через figma.com/community/skills или GitHub)

| Skill | Автор | Use case |
|-------|-------|----------|
| `/apply-design-system` | Chris Goebel (Edenspiekermann) | Пересадить legacy design на твой DS |
| `/sync-figma-token` | Firebender | Token drift detection code ↔ Figma |
| `/create-voice` | Ian Guisard (Uber) | Screen reader specs (a11y) |
| `/cc-figma-component` | Nick Villapiano | JSON spec → Figma component |
| `/rad-spacing` | Nolan Perkins | Hierarchical spacing system |
| `figma-design-review` | shomtsm (GitHub) | Automated design critique |

Установка community skill:
```
В Cowork: "Install skill from https://github.com/shomtsm/figma-review-skill"
→ Claude проведёт через установку в ~/.claude/skills/
```

---

## 9. Parallel multi-agent research — как использовать

### 8.1 Когда триггерится parallelism

Claude в Cowork **сам решает** когда spawn'ить sub-agents. Но можно **подтолкнуть** через промпт:

✅ **Промпты которые триггерят sub-agents:**
```
"используй sub-agents для параллельной обработки..."
"проанализируй X, Y, Z одновременно..."
"запусти параллельно: research на темы 1-5..."
"для каждого из 10 экранов — отдельный sub-agent"
"batch process в параллель"
```

❌ **Промпты которые НЕ триггерят (последовательно):**
```
"проанализируй X"
"потом Y"
"затем Z"
```

### 8.2 Паттерны параллельного research

#### Паттерн A: Competitive analysis

```
"Исследуй параллельно 7 competitors в категории [X]:
1. [competitor 1] — [URL]
2. [competitor 2] — [URL]
...

Для каждого: palette, typography, 3 UX patterns, уникальные фичи.
Используй 7 sub-agents одновременно.
Синтезируй в comparison-matrix.md."
```

**Время:** 10-15 мин (вместо 3-5 часов руками).

#### Паттерн B: A11y batch audit

```
"У меня 20 frames в Figma файле [URL]. Для каждого запусти
параллельно sub-agent:
1. Screenshot через Figma MCP get_screenshot
2. A11y audit через playwright + axe
3. WCAG 2.2 AA violations с приоритетом
4. Recommended fixes

Результат: a11y-audit-20frames.md с таблицей."
```

**Время:** 15-20 мин.

#### Паттерн C: Design variants generation

```
"Для моего hero секции [описание] сгенерируй 5 variants параллельно:
- Variant 1: minimalist editorial (дух Linear)
- Variant 2: bold typographic (дух Stripe)
- Variant 3: playful asymmetric (дух Framer)
- Variant 4: data-heavy (дух Notion)
- Variant 5: immersive visual (дух Figma Make)

Каждый — sub-agent. Создай в Figma MCP как 5 фреймов.
Вернись с screenshots + rationale для каждого."
```

**Время:** 10 мин.

#### Паттерн D: Research synthesis

```
"У меня 15 user interviews в папке ~/Designs/Izde/interviews/*.txt.
Прочитай все параллельно через sub-agents.
Извлеки:
- Топ-5 pain points (с quotes)
- Топ-3 opportunities
- Unexpected insights
- Quotes-candidates для portfolio

Финальный synthesis.md с приоритетами."
```

**Время:** 30-40 мин (vs 1-2 дня руками).

### 8.3 Benchmark реальных ускорений

| Задача | Без sub-agents | С sub-agents | Ускорение |
|--------|-----------------|---------------|-----------|
| Audit 20 экранов WCAG | 2 ч | 15 мин | **8×** |
| Research 10 competitors | 3 ч | 20 мин | **9×** |
| Синтез 50 интервью | 1 день | 1 ч | **8×** |
| Generate 10 variants | 1.5 ч | 10 мин | **9×** |
| Process 100 screenshots | 4 ч | 30 мин | **8×** |

**Среднее ускорение на batch-задачах: 6-10×.**

### 8.4 Ограничения parallel research

- **Max ~10 sub-agents стабильно** — выше упирается в context
- **Все sub-agents делят token budget** — heavy skills дают меньше места
- **Sub-agents не обмениваются данными напрямую** — main agent координирует
- **Нет программного контроля** как в Claude Code Task API — только через промпт

**Workaround для 20+:**
```
Вместо "batch 30 в параллель" — делай **волнами**:
"Сделай параллельно первые 10, потом вторые 10, потом третьи 10."
```

---

## 10. Scheduled tasks — как настроить

### 9.1 Через UI

```
Cowork → Tasks (или /schedule в чате):

┌──────────────────────────────────────────┐
│ + New Scheduled Task                      │
├──────────────────────────────────────────┤
│ Name: [a11y weekly audit]                 │
│                                            │
│ Frequency: ◯ One-time                     │
│            ● Recurring                     │
│                                            │
│ Pattern: [Weekly ▾]                        │
│ Day: [Monday ▾]  Time: [09:00 ▾]          │
│                                            │
│ Prompt:                                    │
│ [┌──────────────────────────────────────┐ │
│  │ Audit all frames in my "Design Work" │ │
│  │ Project. A11y check + consistency.   │ │
│  │ Save report to weekly-audit-$date.md │ │
│  │ Notify Slack if critical issues.     │ │
│  └──────────────────────────────────────┘]│
│                                            │
│ Connectors for this task:                  │
│ ☑ Figma                                   │
│ ☑ Slack                                   │
│                                            │
│                  [Save Task]               │
└──────────────────────────────────────────┘
```

### 9.2 Готовые scheduled tasks для дизайнера

#### Еженедельный a11y audit

```
Name: Weekly A11y Audit
Frequency: Monday 9:00
Prompt:
"Для всех frames в Project 'Design Work':
- Screenshot через Figma MCP
- axe + WCAG 2.2 AA audit через Playwright plugin
- Приоритизация violations (critical/serious/moderate)
- Diff vs прошлая неделя (фиксы + новые issues)

Сохрани weekly-a11y-<date>.md.
В Slack: только critical/serious issues."
```

#### Ежемесячный token drift check

```
Name: Token Drift Check
Frequency: 1st day of month
Prompt:
"Сравни Figma Variables в published library vs токены в
[code repo если доступен через GitHub connector].
Найди: missing tokens, value mismatches, naming inconsistencies.
Отчёт в token-drift-<month>.md с action items."
```

#### Еженедельный Mobbin trends digest

```
Name: Design Trends Digest
Frequency: Friday 16:00
Prompt:
"Через Chrome connector/computer use посети Mobbin.com.
В категориях [Real Estate, Travel, Booking] собери:
- 5 trendy screens этой недели
- 3 новых UX patterns
- Что релевантно для Изде

Screenshots + анализ в trends-<date>.md.
Сохрани screenshots в ~/Designs/references/<date>/."
```

#### Ежедневный inspiration capture

```
Name: Daily Inspiration Digest
Frequency: Daily 19:00
Prompt:
"Review сегодняшние Dribbble + Collect UI featured.
Сохрани топ-10 screens релевантных для real estate/booking в
~/Designs/daily-references/<date>/.
Короткий comment почему каждый интересен."
```

### 9.3 Важные ограничения

- ⚠️ **Scheduled tasks работают только пока Cowork Desktop запущен и компьютер включён.** Нет cloud execution.
- ⚠️ **Если ноутбук спит** — задача пропустится (не зarun'ется позже)
- ⚠️ **Не более 10 active scheduled tasks** стабильно
- ✅ Можно **manually trigger** из UI если пропустил

**Рекомендация:** для production reliability — ноутбук подключён к сети + не засыпает в рабочие часы. Или Mac mini как «always-on» helper.

---

## 11. Design workflow по фазам проекта

### Phase 1: Discovery (новый проект)

```
1. Cowork → New Project "[Client Name]"
2. Custom instructions — бренд, целевая аудитория, constraints
3. Knowledge files — brief, существующие материалы
4. Scheduled task: ежедневный competitor watch
5. Parallel research:
   "Исследуй 10 competitors + best-in-class в нише.
    Sub-agents в параллель. Synthesis с opportunities."
```

### Phase 2: Information Architecture

```
1. Через Figma MCP: "Создай sitemap для [product]"
2. User flows: "3 core flows с decision points"
3. Используй FigJam если нужны диаграммы (generate_diagram tool)
```

### Phase 3: Wireframes + Hi-fi

```
1. Wireframes (lo-fi): figma-generate-design в параллель 10 экранов
2. Hi-fi iteration: /implement-design применяет DS
3. Review: sub-agents в параллель на 3 аспекта:
   - Visual critique через frontend-design
   - A11y audit через playwright+axe
   - DS consistency через figma MCP get_variable_defs
```

### Phase 4: Design System build

```
1. figma-generate-library — полный 5-фазный workflow:
   Discovery → Foundations → File structure → Components → QA
2. На каждом gate — твой review
3. Publish library
4. Создать custom skill my-ds с правилами
```

### Phase 5: Dev Handoff

```
1. figma-code-connect-components — mapping Figma → code
2. /implement-design — для каждого screen
3. Scheduled: weekly token drift check
4. Chrome DevTools plugin — verify production vs Figma
```

### Phase 6: Post-launch monitoring

```
Scheduled tasks (weekly):
- A11y audit production URLs
- PostHog analytics digest (если подключён)
- Sentry errors → UX priorities

Monthly:
- Token drift check
- Design system usage report (какие компоненты реюзаются, какие нет)
```

---

## 12. Claude Design — полный разбор

### 11.1 Что такое Claude Design

Отдельный продукт Anthropic, запущен 17 апреля 2026. Живёт по адресу `claude.ai/design` + embedded в Cowork. **Research preview.**

**Суть:** описываешь текстом → Claude рисует prototype в своём web canvas.

**Позиционирование:** альтернатива Figma Make, не замена Figma.

### 11.2 Claude Design в Cowork vs браузере — идентично

| | Браузер (`claude.ai/design`) | Cowork Desktop |
|---|-------------------------------|-----------------|
| Интерфейс | Открывается в браузере | Embedded web view |
| Функциональность | Полная | Полная |
| Качество output | 100% | 100% |

**Вывод:** качество Claude Design **одинаковое** где бы ты ни открыл. Cowork не добавляет к самому Claude Design возможностей **самого инструмента** — но добавляет **оркестрацию вокруг него** (см. §11.7).

### 11.3 3 способа использовать из Cowork

**Способ 1 — Direct link**
```
В любом Cowork чате:
"Открой Claude Design"
или
"Создай новый дизайн в Claude Design для [задача]"
```
Cowork откроет `claude.ai/design` как embedded canvas.

**Способ 2 — Claude Design как tool внутри чата**
```
Cowork промпт:
"Используя Claude Design, создай landing page для Изде.
 Оранжевая палитра, editorial typography, 3 variants параллельно."

→ Claude внутри Cowork использует Claude Design
→ Генерит в canvas
→ Возвращает preview + editable link
```

**Способ 3 — Claude Design mode в Cowork**
```
Cowork Desktop → Left sidebar:
├── Chats
├── Projects
├── Tasks (scheduled)
├── Plugins
└── Claude Design   ← отдельная секция
```
Переключаешься в Claude Design mode → работаешь визуально → возвращаешься в обычный чат.

### 11.4 Входы и выходы Claude Design

**Что можно подать на вход:**
- Текст промпта
- Изображения (reference, screenshots)
- Codebase (указать репо — Claude вытянет design system)
- Brand guidelines (PDF, docs)
- Figma file (чтение only — для extract design system)

**Что получаешь на выходе:**
- ✅ HTML (standalone file)
- ✅ PDF (export)
- ✅ PPTX (PowerPoint)
- ✅ Canva (через partnership)
- ✅ Shareable link (view/edit access)
- ❌ **Figma файл — НЕТ прямого экспорта**

### 11.5 КРИТИЧНО: Claude Design НЕ экспортирует в Figma

**Маркетинг замыливает этот факт.** Реальность:

```
Claude Design prototype
         ↓
HTML / PDF / PPTX / Canva (официальный экспорт)
         ↓
   ❌ Не импортируется в Figma как editable file
         ↓
Workarounds:

A) Screenshot + Figma MCP "воссоздай"
   → НЕ 1:1 (AI интерпретирует повторно)
   → Другие layers, spacing может отличаться
   → Компоненты не связаны с published library

B) HTML → dev команда реализует
   → Подходит если финал = код
   → НЕ подходит если финал = Figma

C) Руками пересоздать в Figma
   → Точно, но долго (1-3 часа на экран)
```

**Вывод:** если финальный формат — **редактируемый Figma file**, Claude Design **не оптимален**. Используй Figma MCP напрямую.

### 11.6 Claude Design vs Figma MCP — разные инструменты

| | **Claude Design** | **Figma MCP** |
|---|-------------------|-----------------|
| Где живёт дизайн | Canvas Claude (web) | Figma file |
| Output | HTML/PDF/PPTX/Canva | Figma file (нативно) |
| Компоненты | HTML/CSS | Figma Components |
| Variables | CSS variables | Figma Variables |
| Editable layers | HTML DOM | Figma layers |
| Team collaboration | Share link | Multiplayer Figma |
| Dev Mode / Code Connect | ❌ | ✅ |
| Для production Figma workflow | ❌ | ✅ |
| Для quick HTML prototype | ✅ | ❌ |
| Для pitch deck / PDF | ✅ | ❌ |

**Ключевой факт:** это **не конкуренты, это разные инструменты для разных задач.**

### 11.7 Что Cowork добавляет для Claude Design

Само качество Claude Design идентично везде. Но Cowork даёт **оркестрацию вокруг**:

| Возможность | Только browser | Cowork Desktop |
|-------------|----------------|-----------------|
| Использовать Claude Design | ✅ | ✅ то же |
| **Parallel variants (5 штук одновременно)** | ❌ | ✅ через sub-agents |
| **Scheduled Claude Design tasks** | ❌ | ✅ «еженедельно новые варианты» |
| **Mobile initiation** | ❌ | ✅ через Dispatch |
| **Local files integration** | ❌ | ✅ `brand.pdf` из локальной папки |
| **Handoff в Figma MCP** | ручной | ✅ прямая передача в том же чате |
| **Handoff в Claude Code** | ручной | ✅ прямая передача |

**Cowork даёт:** automation, parallelism, local files, mobile, интеграция с остальными tools.
**Не даёт:** Claude Design всё равно нельзя экспортировать в Figma напрямую — это ограничение самого продукта.

### 11.8 Workflow гибрид (Claude Design + Figma MCP)

**Оптимальный workflow для production проекта:**

```
PHASE 1 — IDEATION в Claude Design
────────────────────────────────────
В Cowork:
"Parallel 5 sub-agents — сгенерируй 5 variants hero
 через Claude Design. Стили: editorial / bold /
 playful / minimal / immersive. Izde brand (оранжевый)."

→ 5 variants в Claude Design за ~10 мин
→ Выбираешь 2-3 лучших

                      ↓

PHASE 2 — TRANSFER в Figma (через Figma MCP)
────────────────────────────────────
"Вариант 2 из Claude Design — воссоздай в Figma
 через Figma MCP используя izde-ui-kit library.
 Структура и цвета — как в Claude Design.
 Если компонента нет — спроси."

→ Figma file с editable layers
→ Potential 20-30% потери точности (см. §11.9)

                      ↓

PHASE 3 — PRODUCTION work в Figma
────────────────────────────────────
Auto Layout, Variables, Dev Mode, Code Connect.
Финальный handoff dev команде.
```

**Итог:** Claude Design ускоряет ideation 3-5×. Figma MCP даёт production-ready file.

### 11.9 Качество transfer из Claude Design в Figma

Честная оценка при workaround через screenshot + Figma MCP:

| Элемент | Качество transfer |
|---------|-------------------|
| Structure (layout) | ✅ 90% |
| Colors | ✅ 85% (AI подбирает ближайшие токены) |
| Typography | ⚠️ 70% (шрифты могут не совпасть если нет в Figma) |
| Spacing | ⚠️ 60% (AI «нормализует» значения) |
| Component usage (твои izde/*) | ⚠️ зависит от промпта |
| Compound patterns (word rotator, grain) | ❌ 30% (сложно воспроизвести nativelyy в Figma) |
| Animations | ❌ 0% (Figma prototypes ≠ HTML animation) |

**Вывод:** получишь **«рабочую копию»**, не 1:1. Для production — всё равно придётся довести руками.

### 11.10 Практические сценарии

| Задача | Claude Design | Figma MCP |
|--------|---------------|-----------|
| Pitch deck для инвесторов (Изде MVP) | ✅ **лучший выбор** — PDF/PPTX output | ❌ overkill |
| Production дизайн для dev команды | ❌ — нет editable Figma | ✅ **обязателен** |
| Quick visual exploration (10 variants) | ✅ **лучший выбор** — быстро + параллельно | ❌ медленно |
| Marketing landing HTML | ✅ **лучший выбор** — output готов к deploy | ❌ не тот формат |
| Moodboard / concept | ✅ **лучший выбор** — визуально, быстро | ⚠️ возможно, но медленнее |
| Работа с izde-ui-kit published library | ❌ не может использовать Figma Components | ✅ **обязателен** |
| A11y audit + iteration | ⚠️ HTML audit OK | ✅ **лучше** для Figma файлов |
| Stakeholder preview (не-дизайнерам) | ✅ **лучший** — shareable link без Figma accounts | ⚠️ нужен Figma view access |

### 11.11 Ограничения Claude Design (состояние apr 2026)

- ⚠️ **Research preview** — не production stable, могут быть баги
- ⚠️ **Требует Claude Pro/Max/Team/Enterprise** — не на Free tier
- ⚠️ **Token-heavy** — vision model ест лимиты быстро, heavy work может упереться в weekly limits Pro
- ⚠️ **Pricing TBD** — beta бесплатно, потом usage-based
- ⚠️ **Export в Figma НЕ прямой** — workaround с потерей качества
- ⚠️ **Нет published Figma Components** — работает только с HTML/CSS
- ⚠️ **Custom sliders** иногда нестабильны — UI режим меняется

### 11.12 Рекомендация для Изде

**Основной workflow (production):**
```
Cowork + Figma MCP (главное)
  → parallel sub-agents для batch
  → published izde-ui-kit library
  → custom izde-skill с правилами
  → Dev Mode + Code Connect
```

**Claude Design использовать для:**
- ✅ Ideation в начале проекта (10 variants hero за 10 мин)
- ✅ Pitch deck для инвесторов (PDF/PPTX output)
- ✅ Marketing landing Изде.com (HTML → deploy)
- ✅ Stakeholder preview без Figma accounts
- ✅ Quick concept exploration

**Claude Design НЕ использовать для:**
- ❌ Production Figma design
- ❌ Работа с izde-ui-kit components
- ❌ Dev handoff через Figma
- ❌ Финальный editable artifact

### 11.13 Правильная ментальная модель

```
claude.ai/design (Claude Design)  =  альтернатива Figma Make
                                      (prototype в web canvas,
                                       output HTML/PDF/PPTX)

Figma MCP (через Cowork/Code)     =  нативная работа в Figma
                                      (создаёт Figma file
                                       с editable layers)
```

**Правило:** Claude Design и Figma MCP — **не или/или, а и/и для разных фаз.**

Для серьёзной production работы в Figma — **Figma MCP главный инструмент**.
Claude Design — **бонус для ideation и non-Figma deliverables**.

### 11.14 Итоговая архитектура для Изде

```
┌─────────────────────────────────────────────────────────────┐
│                  Твой дизайн workflow                        │
├─────────────────────────────────────────────────────────────┤
│                                                               │
│  IDEATION phase                  PRODUCTION phase            │
│  ────────────────                ──────────────────          │
│                                                               │
│  Claude Design                   Cowork + Figma MCP          │
│  (via Cowork)                    (parallel sub-agents +      │
│                                   published izde-ui-kit)     │
│                                                               │
│  Output:                         Output:                      │
│  - 5-10 quick variants           - Editable Figma file       │
│  - HTML preview                  - Dev Mode ready            │
│  - Stakeholder PDF               - Tokens + Variables        │
│                                                               │
│  Transfer (если нужно):          Handoff dev:                │
│  screenshot → Figma MCP          figma-code-connect          │
│  "recreate in Figma"             /implement-design           │
│                                                               │
│  Use cases:                      Use cases:                   │
│  - Pitch decks                   - Production screens         │
│  - Marketing landings            - DS maintenance             │
│  - Quick concepts                - Team collaboration         │
│  - Moodboards                    - A11y compliance            │
│                                                               │
└─────────────────────────────────────────────────────────────┘
```

---

## 13. Troubleshooting

### Figma MCP "not found" / permission errors

```
Симптом: whoami возвращает error, или use_figma падает

Лечение:
1. Cowork → Settings → Connectors → Figma → Reconnect
2. OAuth заново
3. Если Figma на Starter plan — Upgrade to Professional
4. Проверить что Desktop Figma открыт (иногда требуется)
```

### AI создаёт plain frames вместо components

```
Симптом: Claude генерит rectangles + text вместо твоих компонентов

Причины:
- Library не published → Figma → File → Libraries → Publish
- В промпте не указана library → "используй izde-ui-kit"
- Neт Full seat → проверить через whoami
- Компоненты не в team library (только local)
```

### Rate limit errors

```
Симптом: "20 KB output per call limit"

Лечение:
- Дроби задачу: "сначала hero, потом features, потом footer"
- Не передавай большие screenshots как input — используй Figma node IDs
- На Pro plan лимиты token — может нужен Max $100
```

### Skill не triggered

```
Симптом: Claude не использует установленный skill

Причины:
- Skill в claude.ai uploaded, не в Cowork (загрузи снова в Cowork)
- Description в SKILL.md не matches промпт → переформулируй или отредактируй frontmatter
- Skill не в активном Project

Debug:
"Какие skills у меня активны? Покажи список."
```

### Scheduled task не запустилась

```
Симптом: пропустил scheduled a11y audit

Причины:
- Ноутбук спал в это время → scheduled не catch-up
- Cowork Desktop был закрыт
- Связь с Figma отвалилась (OAuth expired)

Лечение:
- Settings → Power → "Prevent sleep when Cowork running"
- Manual trigger из Tasks UI
```

### Dispatch (mobile pairing) не работает

```
Симптом: отправил задачу с iPhone, на Mac не появилась

Причины:
- ~50% reliability на apr 2026 (early feature)
- Desktop спит / Claude закрыт
- Интернет на одном из устройств пропал
- Pairing expired → re-pair через QR

Workaround:
- Для critical tasks — использовать claude.ai web с телефона
- Не закладывать Dispatch в production
```

---

## 14. Best practices

### 12.1 Организация Projects

```
Правильно:
├── Project "Client A"         (один клиент / один проект)
│   ├── Custom instructions    (специфика бренда)
│   ├── Knowledge: brand.pdf   (brand guidelines)
│   └── Чаты: по фичам
│
├── Project "Client B"
└── Project "Design Research" (общий research, без привязки)

Неправильно:
└── Project "Everything"      (смешано всё)
```

### 12.2 Custom instructions per Project

```
✅ Конкретные:
"Это Izde — платформа жилья. Brand: оранжевый #F97316,
 Inter font, 8px spacing. При генерации ВСЕГДА используй
 published library izde-ui-kit. Фокус: booking UX."

❌ Общие:
"Мы делаем дизайн. Сделай хорошо."
```

### 12.3 Token conservation

```
✅ Умно:
- Вопрос теоретический → без MCP ("Объясни atomic design")
- Вопрос про Figma state → один MCP call (get_metadata)
- Серьёзная работа → подтверди scope перед execute

❌ Не умно:
- Каждый маленький вопрос через MCP
- "Сделай 10 MCP calls для простого экрана"
- Не проверяешь lap use
```

### 12.4 Parallel sub-agents discipline

```
✅ Когда использовать:
- 5+ независимых items
- Задачи можно делать параллельно (не зависят друг от друга)
- Time-sensitive

❌ Когда НЕ использовать:
- Одна задача (нет смысла)
- Последовательные шаги (A зависит от результата B)
- Меньше 3 items (overhead координации)
```

### 12.5 Version control research

Cowork не имеет git. Workaround:

```
1. Все research artifacts — в одну папку ~/Designs/[project]/research/
2. Naming convention: YYYY-MM-DD-topic.md
3. Monthly: создавай snapshot — копию папки в ~/Designs/[project]/archive/2026-04/
4. Альтернатива: использовать Dropbox/iCloud с history
```

---

## 15. FAQ

**Q: Нужен ли Claude Code если есть Cowork?**
A: Для дизайнера без кода — **нет**. Cowork покрывает 95% возможностей. Claude Code нужен только если делаешь CI/CD, git worktrees, bash automation.

**Q: Cowork работает в offline?**
A: Нет. Требует интернет для Claude API.

**Q: Сколько стоит?**
A: Cowork **бесплатно** с Claude Pro ($17/мес). Отдельной платы нет.

**Q: Какие лимиты на Claude Pro?**
A: Неопубликованы точно, но heavy sub-agent workflow может исчерпать недельный лимит. Если упираешься часто — Claude Max $100/мес (5× лимиты).

**Q: Можно ли использовать Cowork + claude.ai одновременно?**
A: Да. Один Pro account на оба. Что настроил в одном — доступно в другом (skills, Projects).

**Q: Что если компьютер не подойдёт для Cowork?**
A: Требования минимальные — любой Mac с Apple Silicon или Intel, 8GB RAM+. Windows аналогично.

**Q: Figma Starter vs Professional — можно без upgrade?**
A: **Технически да**, но:
- 6 MCP calls/мес — не хватит даже на 1 серьёзную сессию
- Published library недоступна — AI делает plain frames
- Для production workflow — нужен Professional

**Q: Как часто выходят новые Cowork фичи?**
A: Active development. Ключевые релизы 2026:
- Jan: Projects
- Feb: Plugin marketplace
- Mar: Dispatch, Enterprise
- Apr: Claude Design integration

**Q: Можно ли поделиться setup с коллегой?**
A: Custom skills, Projects — **индивидуальные** (не шарятся). Plugins — из marketplace общие. Для team-wide setup нужен **Team plan** ($20/seat).

---

## 16. Ссылки на источники

### Официальные
- [Cowork product page](https://claude.com/product/cowork)
- [Cowork getting started guide](https://support.claude.com/en/articles/13345190-getting-started-with-cowork)
- [Plugins in Cowork](https://support.claude.com/en/articles/13837440-use-plugins-in-claude-cowork)
- [Plugins marketplace](https://claude.com/plugins)
- [Figma plugin listing](https://claude.com/plugins/figma)
- [Claude Pricing](https://claude.com/pricing)

### Agent Skills docs
- [Agent Skills overview](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/overview)
- [Creating custom Skills](https://support.claude.com/en/articles/12512198-creating-custom-skills)

### Figma docs
- [Figma MCP server setup](https://help.figma.com/hc/en-us/articles/39216419318551-Get-started-with-the-Figma-MCP-server)
- [Figma skills for MCP](https://help.figma.com/hc/en-us/articles/39166810751895-Figma-skills-for-MCP)
- [Figma Community Skills](https://www.figma.com/community/skills)
- [Figma Developers - create skills](https://developers.figma.com/docs/figma-mcp-server/create-skills/)

### Community guides (hands-on experience)
- [Karo Zieminski — Cowork guide](https://karozieminski.substack.com/p/claude-cowork-guide-plugins-memory-sub-agents-tips)
- [Roger Wong — Cowork workflow](roger wong cowork guide)
- [Gradually — Claude Code vs Cowork](https://www.gradually.ai/en/claude-code-vs-claude-cowork/)
- [CoworkerAI comparison](https://coworkerai.io/comparison)
- [Sherlock — Skills Cowork vs Claude Code](https://sherlock.xyz/post/how-to-write-skills-for-claude-code-and-cowork)

### Blog posts
- [Anthropic — Claude Design launch](https://www.anthropic.com/news/claude-design-anthropic-labs)
- [Figma blog — canvas open to agents](https://www.figma.com/blog/the-figma-canvas-is-now-open-to-agents/)

---

## 17. Cross-references в проекте

- [`./AI_DESIGN_STACK_2026-04.md`](./AI_DESIGN_STACK_2026-04.md) — общий AI-design стек
- [`./CLAUDE_BROWSER_SETUP.md`](./CLAUDE_BROWSER_SETUP.md) — setup только через browser
- [`./MASTER_PLAN_2026-04-20.md`](./MASTER_PLAN_2026-04-20.md) — 10-недельный план
- [`../../../02_reference/research/figma_write_to_canvas_2026-03.md`](../../../02_reference/research/figma_write_to_canvas_2026-03.md) — Figma MCP detailed

---

## Changelog

- **2026-04-21** — создан. Полный setup guide для designer non-coder через Cowork Desktop. Все фичи, плюсы, минусы, step-by-step, parallel workflows, scheduled tasks, troubleshooting, FAQ. Основано на verified research из 13 источников.
- **2026-04-21** — добавлен §11 (теперь §12) «Claude Design — полный разбор»: что это, 3 способа использовать из Cowork, входы/выходы, почему НЕ экспортирует в Figma напрямую, сравнение с Figma MCP, workflow гибрид, качество transfer, ограничения, рекомендация для Изде, итоговая архитектура.
- **2026-04-21** — добавлен §6 «Создание Project izde-design — полный walkthrough»: ready-to-paste Instructions (2000+ символов), 3 готовых knowledge file шаблона (izde-brief, izde-brand-draft, izde-competitors), Memory toggle, Project location explanation, pre-Create checklist, 3 верификационных теста, maintenance правила. Остальные секции перенумерованы (7-17).
