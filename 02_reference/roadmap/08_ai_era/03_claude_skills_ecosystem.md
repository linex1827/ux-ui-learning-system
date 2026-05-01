# 03 — Claude Skills, Plugins, MCP — экосистема для дизайнера 2026

## TL;DR

К апрелю 2026 у Anthropic сформировалась **трёхслойная экосистема расширяемости** Claude:
1. **Skills** (SKILL.md + assets + код) — процедурное знание, progressive disclosure (метаданные ~100 токенов → полный контент при триггере).
2. **Plugins** (Cowork каталог) — готовые продукты (subagents, slash-commands, готовые UI).
3. **MCP** (Model Context Protocol) — стандарт для tool integration: каждый tool становится сервером, любой LLM-клиент его читает.

Для дизайнера это значит: вместо 10 одинаковых промптов «audit this for WCAG» — **один Skill** `accessibility-audit`, который читается из метаданных и активируется по триггеру. **Figma MCP** (open beta март 2026) даёт чтение/запись Variables, Components, Code Connect из Claude Code/Cursor. Sub-agents позволяют запустить parallel research (3 агента читают 3 competitor sets одновременно). Что писать как Skill дизайнеру: dev-handoff, a11y audit, token export, case study writer. Reference research — [`../../research/claude_ecosystem.md`](../../research/claude_ecosystem.md).

---

## 1. Контекст: что такое MCP и почему это важно

**Model Context Protocol** — открытый стандарт от Anthropic (ноябрь 2024), который к 2026 стал **де-факто стандартом** для интеграции LLM с внешними системами.

### 1.1. До MCP

Каждая интеграция писалась отдельно:
- ChatGPT plugin (только OpenAI, OpenAPI spec)
- Claude tool use (только Anthropic, JSON schema)
- LangChain agents (Python framework)
- Function calling в каждой модели — свой формат

Tool, написанный для одного клиента, не работал в другом. Это **N×M проблема** (N клиентов × M tools).

### 1.2. После MCP

Tool пишется один раз как **MCP server** — JSON-RPC сервер с разделёнными примитивами:
- **Tools** — функции, которые модель может вызвать (read/write API)
- **Resources** — данные, которые модель может прочитать (файлы, query results)
- **Prompts** — переиспользуемые prompt-шаблоны

Любой клиент с MCP-поддержкой (Claude Desktop, Claude Code, Cursor, Zed, Continue, vs Code Copilot — к 2026 практически все) может его использовать.

### 1.3. Что это для дизайнера

- **Figma MCP** (open beta март 2026, [blog](https://www.figma.com/blog/introducing-figma-mcp-server/)) — даёт Claude Code чтение Variables, Components, Code Connect mappings. Из IDE просишь «implement frame X, используя реальные tokens» — получаешь production-grade код.
- **GitHub MCP** — Claude может читать issues, PR, code из вашего repo.
- **Filesystem MCP** — локальные файлы (design files, brand assets, Markdown brief'ы).
- **Browser MCP** — открыть live URL, screenshot, audit.
- **Notion / Linear / Slack MCP** — context из tools команды.
- **Stitch MCP** (март 2026, [Google blog](https://blog.google/innovation-and-ai/models-and-research/google-labs/stitch-ai-ui-design/)) — handoff из Stitch в Antigravity / Flutter / AI Studio.

**Mental model для backend-dev:** MCP = REST API стандарт для LLM-tools. Универсальный коннектор, не vendor-specific.

---

## 2. Claude Skills — что это

### 2.1. Анатомия Skill'а

Skill — это **папка** с минимум одним файлом `SKILL.md`:

```
my-skill/
├── SKILL.md           ← обязательно: метаданные + инструкции
├── examples/          ← опционально: образцы input/output
├── scripts/           ← опционально: Python/Bash для tool-use
├── assets/            ← опционально: иконки, шрифты, шаблоны
└── README.md          ← опционально: human-readable доки
```

`SKILL.md` структура:

```markdown
---
name: accessibility-audit
description: Audit a UI screenshot or live URL for WCAG 2.1 AA compliance.
  Returns prioritized list of violations with severity, criterion, and fix suggestions.
triggers:
  - "audit this for accessibility"
  - "wcag check"
  - "a11y review"
---

# Accessibility Audit

## Instructions
You are an accessibility expert. When the user provides a UI (screenshot or URL):

1. Identify all elements with text, color, focus states, interactive controls
2. Check against WCAG 2.1 AA criteria:
   - 1.4.3 Contrast (minimum 4.5:1 for body, 3:1 for large)
   - 2.1.1 Keyboard
   - 2.4.7 Focus visible
   - 4.1.2 Name, Role, Value
3. Group violations by severity (Critical, Major, Minor)
4. For each: cite the criterion, describe the fix

## Output format
Markdown table | # | Severity | Criterion | Element | Fix |
+ summary: total count by severity
```

### 2.2. Progressive disclosure (важная часть)

Главное отличие Skills от просто «промпта в файле»:

- **Метаданные** (name + description + triggers) ~100 токенов читаются **всегда** в системном контексте.
- **Полный SKILL.md + assets** загружаются **только когда триггер срабатывает**.

Это значит: можно установить **150 skills**, и контекст не взорвётся. Релевантный загружается по требованию.

### 2.3. Где работает

| Среда | Поддержка Skills | Как установить |
|---|---|---|
| Claude.ai (web) | ✓ | claude.ai/settings/capabilities |
| Claude Code (CLI) | ✓ | `claude plugin install <name>@<marketplace>` или локальная папка |
| API (Anthropic) | ✓ | Agent Skills API ([docs](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/overview)) |
| Cowork (Anthropic enterprise) | ✓ | Через каталог plugins |

### 2.4. Каталоги Skills (community)

На апрель 2026:

- **Anthropic official** — [github.com/anthropics/skills](https://github.com/anthropics/skills) (canonical, MIT-licensed)
- **claude-skills.org** — community, 150+ skills + 50+ MCP integrations
- **SkillsMP** — [skillsmp.com](https://skillsmp.com), 96 000+ skills (массовый, качество разное)
- **awesome-claude-skills** — [GitHub](https://github.com/travisvn/awesome-claude-skills) — кураторская подборка
- **Anthropic plugin marketplace** — [claude.com/plugins](https://claude.com/plugins) (Verified-теги для проверенных)

⚠️ **Не путай**: claude-skills.org — community, не Anthropic. Официальные ресурсы — `claude.com/skills` и `github.com/anthropics/skills`.

---

## 3. Топ-7 Skills для дизайнера (апрель 2026)

### 3.1. frontend-design (Anthropic official)

**~565k установок.** Главное оружие против AI slop. Заставляет Claude генерировать distinctive типографику, palette, asymmetric layouts, depth, orchestrated motion вместо «generic SaaS» ([GitHub](https://github.com/anthropics/skills/blob/main/skills/frontend-design)).

```bash
claude plugin install frontend-design@anthropic
```

Когда триггерить: любая задача «сгенерируй UI / лендинг / dashboard».

### 3.2. UI/UX Pro Max

67 UI-стилей, 161 палитра, 57 font-pairs, 11 layout-патернов. Авто-генерация design system на React/Next/Vue/Flutter/SwiftUI ([GitHub](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill)).

Когда триггерить: ideation, system-from-scratch, variant exploration.

### 3.3. Taste Skill

Три слайдера контроля «смелости»: DESIGN_VARIANCE, MOTION_INTENSITY, VISUAL_DENSITY (1–10) ([GitHub](https://github.com/Leonxlnx/taste-skill)).

Когда триггерить: когда default output слишком safe / слишком wild — выкручиваешь явно.

### 3.4. canvas-design (Anthropic official)

Музейного качества PNG/PDF через Python ([GitHub](https://github.com/anthropics/skills/tree/main/skills/canvas-design)).

Когда триггерить: иконки, illustrations, decorative assets.

### 3.5. shadcn/ui

[Skills page](https://ui.shadcn.com/docs/skills). Заставляет Claude генерировать code, который соответствует shadcn-конвенциям (cn helper, Radix primitives, asChild pattern).

Когда триггерить: code generation для проектов на shadcn (de facto стандарт 2026 для React UI).

### 3.6. brand-guidelines

Запоминает бренд (color, typography, voice, logo usage). Применяет ко всем последующим запросам.

Когда триггерить: long-running проект с одним брендом.

### 3.7. web-asset-generator

Favicons, OG images, app icons, social share — генерация полного set'а из одного primary asset.

Когда триггерить: финал лендинга, перед deploy.

---

## 4. Что писать самому: 4 Skills для дизайнерской команды

Дизайнер 2026 пишет свои Skills так же, как dev пишет свои utility функции. Это **переиспользуемая ценность**.

### 4.1. Skill: dev-handoff

```markdown
---
name: dev-handoff
description: Generate a complete dev handoff doc for a Figma frame.
  Includes design tokens used, component spec, edge cases, a11y notes.
triggers:
  - "handoff doc"
  - "dev spec"
  - "implementation guide"
---

# Dev Handoff Generator

## Inputs expected
- Figma frame URL (use figma MCP to read)
- Optional: design system Storybook URL

## Process
1. Read Figma frame via figma MCP
2. Identify:
   - Tokens used (colors, spacing, typography) — semantic names only
   - Components from DS (with variants)
   - States (default, hover, active, focus, disabled, loading, error, empty)
   - Responsive breakpoints
   - Animations (entry, exit, micro)
3. Cross-reference with Storybook (if available)
4. Generate handoff:
   - Component name + path in DS
   - Props table
   - Token table
   - States with screenshots links
   - A11y checklist
   - Edge cases (long text, i18n, RTL)
   - Implementation notes

## Output
Markdown doc, ready to paste in PR description / Notion.
```

См. [`../09_workflow/05_dev_handoff_qa.md`](../09_workflow/05_dev_handoff_qa.md) для процесса.

### 4.2. Skill: a11y-audit

```markdown
---
name: a11y-audit
description: Audit a UI (Figma frame, screenshot, or live URL) against WCAG 2.1 AA.
  Returns severity-grouped issues with criterion and fix.
triggers:
  - "a11y audit"
  - "accessibility check"
  - "wcag review"
---

# A11y Audit

## Process
1. Identify input type (Figma URL, image, web URL)
2. For Figma: use figma MCP to read tokens, components
3. For URL: use browser MCP to render + screenshot
4. Analyze:
   - Color contrast (4.5:1 body, 3:1 large, 3:1 UI)
   - Text size (min 16px body)
   - Touch targets (min 44x44 mobile, 24x24 desktop)
   - Focus visible (2px min, 3:1 contrast)
   - Keyboard order
   - ARIA labels (missing, redundant, incorrect)
   - Semantic HTML (h1 only once, lists for lists)
   - Forms (labels, errors, instructions)
   - Motion (prefers-reduced-motion)

## Output
| # | Severity | WCAG | Element | Issue | Fix |
+ summary by severity
+ remediation priorities (top 3)
```

См. [`../06_accessibility/01_wcag_principles.md`](../06_accessibility/01_wcag_principles.md) для теории.

### 4.3. Skill: token-export

```markdown
---
name: token-export
description: Export design tokens from Figma Variables to W3C Design Token JSON.
  Compatible with Style Dictionary, Tokens Studio, Tailwind.
triggers:
  - "export tokens"
  - "tokens to json"
  - "style dictionary export"
---

# Token Export

## Process
1. Use figma MCP to read all Variables in collection
2. Map Figma Variable types → W3C Token types:
   - COLOR → color
   - FLOAT → dimension/number
   - STRING → string
   - BOOLEAN → other
3. Group by primitive / semantic / component layers
4. Resolve aliases (semantic.button.bg → primitive.color.purple-600)
5. Output W3C-compliant JSON

## Output
- tokens/primitives.json
- tokens/semantic.json
- tokens/components.json
- README with how to consume (Style Dictionary, Tailwind config)
```

См. [`../05_design_systems/02_design_tokens.md`](../05_design_systems/02_design_tokens.md).

### 4.4. Skill: case-study-writer

```markdown
---
name: case-study-writer
description: Generate a case study draft from project notes, Figma URLs, and metrics.
  Output: structured Problem → Research → Decisions → Outcome → Reflection.
triggers:
  - "case study draft"
  - "portfolio writeup"
---

# Case Study Writer

## Inputs expected
- Project name + duration
- Role (and team composition)
- Problem statement
- Research notes / interviews
- Key design decisions (3–5) with reasoning
- Final designs (Figma URLs)
- Metrics (before / after)
- Reflection (what worked, what'd you do differently)

## Process
1. Structure into:
   - Hook (1 sentence outcome metric)
   - Context (company, audience, scale)
   - Problem
   - Research methods
   - Insights (3–5 themes)
   - Design exploration (3 alternatives considered)
   - Final solution + reasoning
   - Outcome (metrics, qualitative feedback)
   - Reflection
2. Tone: factual, no superlatives, show trade-offs
3. Length: 800–1500 words

## Output
Markdown, ready for portfolio (read.cv, Notion, Bento).
```

См. [`../11_career/01_case_study_writing.md`](../11_career/01_case_study_writing.md).

---

## 5. Plugins (Cowork) — что это и где границы

### 5.1. Что такое Plugin

Plugin в Cowork (Anthropic enterprise / Claude.com plugins) — это **готовый продукт**, не «тулза»:

- Может содержать subagents (специализированные роли).
- Может содержать slash-commands (`/audit`, `/handoff`).
- Может включать готовый UI (форма ввода + structured output).
- Anthropic Verified теги для проверенных.

### 5.2. Skills vs Plugins vs MCP

| Критерий | Skills | Plugins | MCP servers |
|---|---|---|---|
| Что это | Файл с инструкциями + assets | Готовый продукт (subagents/skills/commands) | Внешний tool-сервер (RPC) |
| Триггер | По метаданным (progressive) | Установлен — всегда активен | Постоянное соединение |
| Назначение | Процедурное знание | End-user продукт | Доступ к данным/действиям |
| Где работает | Claude.ai, Code, API | Cowork / Claude.ai | Claude Code, Claude.ai, API |
| Для дизайнера | a11y-audit, token-export | Design plugin, frontend-design | Figma MCP, Notion MCP |

**Решение какой формат:**

- Если **процедурное знание** (как делать аудит) → Skill.
- Если нужно **внешний tool/data** (read Figma, write GitHub) → MCP.
- Если **готовый продукт для команды** (с UI, slash-commands) → Plugin.

---

## 6. Figma MCP подробно

### 6.1. Установка

Из Claude Code:

```bash
claude mcp add --transport http figma https://mcp.figma.com/mcp
```

Или через Claude Code UI: Settings → MCP servers → Add HTTP server.

После установки в Claude Code появятся tools: `figma_read_frame`, `figma_read_variables`, `figma_read_components`, `figma_write_to_frame` (если discovery / write enabled).

Для Cursor / VS Code Copilot — аналогично через их MCP UI.

### 6.2. Что даёт

**Чтение:**
- Frames (структура, layout, contents)
- Variables (collections, modes — light/dark/brand)
- Components + variants
- Code Connect mappings (Figma component → реальный React/Vue/SwiftUI компонент в коде)
- Comments

**Запись (с разрешением):**
- Создание frames из кода
- Update Variables (token sync code → Figma)
- Comments

### 6.3. Реальный пайплайн

```
1. Дизайнер делает frame в Figma (с tokenized DS)
2. В Claude Code:
   "Implement this Figma frame as a React component using our DS:
    https://www.figma.com/file/.../?node-id=123:456"
3. Claude через figma MCP читает frame, Variables, Components
4. Через Code Connect видит реальные React-компоненты
5. Генерирует TSX, который использует именно их (не shadcn-generic)
6. Результат — production-quality код с реальными tokens
```

Раньше (без MCP): дизайнер открывал Inspect, копировал hex/spacing вручную, dev транслировал в код. С ошибками. С MCP — straight-through.

### 6.4. Limits

- **Open beta** (не GA), могут быть API breaks.
- **Available на Dev/Full seat** всех платных планов Figma (Starter — нет).
- **Write API** — gradual rollout.
- **Performance** — большие файлы (1000+ слоёв) могут быть медленны.
- **Accuracy of Code Connect** зависит от того, насколько mapping настроен.

См. [Figma MCP guide](https://help.figma.com/hc/en-us/articles/32132100833559-Guide-to-the-Figma-MCP-server).

---

## 7. Claude Code в дизайн-пайплайне

Claude Code = CLI Claude'а (`brew install claude` / npm package). Изначально для разработки, к 2026 — **ключевой tool для Design Engineer'а**.

### 7.1. Зачем дизайнеру

- **Дизайн-файлы как код**: Markdown brief'ы, design tokens JSON, config — всё под git.
- **Figma MCP интеграция**: «implement this frame» из консоли.
- **Skills + Plugins локально**: можно положить SKILL.md в `.claude/` папку проекта, активируется автоматически.
- **Sub-agents** для parallel задач (см. ниже).
- **Browser-tool**: открыть live URL, screenshot, audit.
- **Filesystem-tool**: читать/писать локальные ассеты.

### 7.2. Типичная сессия дизайнера в Claude Code

```bash
# 1. Открываешь проект
cd ~/work/acme/design

# 2. Запускаешь Claude Code
claude

# 3. В сессии:
> /skills                            # покажет все локальные SKILL.md
> Use a11y-audit skill on
> https://staging.acme.com/dashboard  # browser-tool откроет, audit скажет

> Use token-export skill on figma file XYZ
                                      # figma MCP прочитает, выведет JSON

> Read brief.md, generate 5 wireframe concepts,
> save each as wireframe-N.md
```

См. [`04_design_engineer_future.md`](04_design_engineer_future.md) для глубже.

---

## 8. Sub-agents для parallel research

Sub-agent — это **отдельная Claude-сессия**, запущенная из основной для конкретной задачи. Изоляция context (sub-agent не засоряет main).

### 8.1. Use case 1: Parallel competitor research

```
В main session:
> Research onboarding patterns of B2B SaaS competitors.
> Spawn 5 sub-agents:
>   1. Linear
>   2. Notion
>   3. Vercel
>   4. Stripe
>   5. Datadog
> Each sub-agent: read marketing site + try sign-up flow + report
> Then synthesize cross-cutting patterns.
```

Время: 15 минут (parallel) vs 1.5 часа (serial).

### 8.2. Use case 2: Multi-format generation

```
> Generate landing page hero section.
> Spawn 3 sub-agents:
>   1. Conservative variant (safe, proven patterns)
>   2. Bold variant (asymmetric, unconventional)
>   3. Minimal variant (text + 1 visual)
> Compare in main session, recommend.
```

### 8.3. Use case 3: A11y + Performance + SEO audit одновременно

```
> Audit https://staging.acme.com/landing
> Spawn 3 sub-agents:
>   1. a11y-audit skill
>   2. Lighthouse perf audit
>   3. SEO audit (meta, OG, structured data)
> Combine results in single report.
```

### 8.4. Limits

- Каждый sub-agent потребляет токены — большие parallel runs быстро жрут лимит.
- Synchronization между sub-agents отсутствует — sub-agent A не знает о B.
- Best practice: давать sub-agent'у узкую задачу с чётким output форматом.

---

## 9. Browser, Filesystem, GitHub plugins

### 9.1. Browser plugin

Открывает URL, делает screenshots, читает DOM, может interact (click, fill form). На апрель 2026 — стандартный плагин Claude Desktop / Code.

Use cases для дизайнера:
- A11y audit live URL
- Visual diff staging vs production
- Onboarding flow walkthrough
- Competitor screenshots

### 9.2. Filesystem plugin

Читает/пишет локальные файлы. Активирован по умолчанию в Claude Code в текущей рабочей папке.

Use cases:
- Чтение brief.md, requirements.md
- Запись handoff.md, tokens.json
- Импорт screenshots в research synthesis

### 9.3. GitHub plugin

MCP-сервер от GitHub. Чтение issues, PR, code, comments. Запись (с auth).

Use cases:
- «Read PR #234, generate design QA checklist»
- «Read issue #12 user feedback, create design proposal»
- «Open PR with token export changes»

---

## 10. Anti-patterns

### 10.1. Skill для всего

Skill — для **переиспользуемого процедурного знания**. Если использовал промпт 1 раз — это просто промпт. Если используешь регулярно (>5 раз) — Skill.

### 10.2. Skills, которые конфликтуют

Два Skill с одинаковым триггером → хаос. Уникальные триггеры обязательны.

### 10.3. MCP server без auth

Production MCP-сервер без proper auth — security hole. Особенно для write APIs.

### 10.4. Polluted context из 10 одновременных MCP

Каждый активный MCP добавляет tool definitions в context. 10+ серверов → большой baseline. Активируй только нужные для проекта.

### 10.5. Sub-agents на простых задачах

Sub-agent — overhead. Для «сгенерируй 5 headlines» — лишнее. Для parallel research / multi-source synthesis — оправдано.

### 10.6. Trust в MCP write без human review

MCP write APIs (Figma write, GitHub commit) — **destructive потенциал**. Всегда review перед commit.

### 10.7. Vendor lock на community Skill

Установил community Skill, написал workflow, через месяц автор удалил. Best practice — clone в свой repo, version-pin.

### 10.8. Skills без description

Без хорошего description Claude не понимает, когда триггерить. Не «my-skill» / «Helper», а «Audit UI screenshot/URL for WCAG 2.1 AA — returns severity-grouped issues».

---

## 11. Пример end-to-end пайплайна (синтез)

Полный цикл «brief → deployed page» с использованием экосистемы:

```
1. Brief в Markdown (filesystem)
2. Sub-agents — 3 competitor research
3. Skill `frontend-design` + UI/UX Pro Max → 5 концептов в Claude Design
4. Выбираешь 1, polish в Figma руками
5. Skill `token-export` → tokens JSON
6. Style Dictionary build → CSS/Tailwind/iOS/Android
7. Figma MCP read frame → Claude Code generate React
8. Skill `a11y-audit` на staging URL
9. Skill `dev-handoff` → handoff.md в PR
10. browser plugin → screenshot перед merge
11. Skill `case-study-writer` → portfolio entry
```

Полный гайд: [Claude Design — Figma MCP — Claude Code: Full Loop](https://medium.com/design-bootcamp/claude-design-complete-guide-figma-to-frontend-d94dcc06320c).

---

## 12. Установка и conventions

### 12.1. Личный setup (рекомендуемый baseline)

```bash
# 1. Claude Code
brew install --cask claude
# or: npm install -g @anthropic-ai/claude-code

# 2. Подключить MCP servers
claude mcp add --transport http figma https://mcp.figma.com/mcp
claude mcp add --transport http github https://mcp.github.com/mcp
# filesystem уже встроен

# 3. Установить core plugins/skills
claude plugin install frontend-design@anthropic
claude plugin install design@anthropic        # для critique/audit
claude plugin install canvas-design@anthropic

# 4. Добавить локальные skills в проект
mkdir -p ~/work/acme/.claude/skills
# скопировать твои SKILL.md (a11y-audit, dev-handoff, token-export, case-study-writer)
```

### 12.2. Командной репозиторий Skills

Команда дизайна → один Git repo `design-skills/`:

```
design-skills/
├── README.md
├── skills/
│   ├── a11y-audit/
│   ├── dev-handoff/
│   ├── token-export/
│   └── case-study-writer/
└── .claude/
    └── plugins.json    ← список approved community plugins
```

Каждый дизайнер клонит в `~/work/acme/.claude/skills/`. Updates — через PR.

### 12.3. Token / cost management

- Pro $20: ~1.5M токенов/нед input + output (грубо)
- Max $100: ~10M
- Max $200: ~20M
- 2 Claude Design сессии = 58% Pro лимита. План token usage заранее.

См. [research/claude_ecosystem.md](../../research/claude_ecosystem.md) для актуальных чисел.

---

## 13. Further reading

- [Anthropic Skills documentation](https://docs.claude.com/en/docs/build-with-claude/agents-and-tools/agent-skills/overview) — официальные доки
- [github.com/anthropics/skills](https://github.com/anthropics/skills) — official skills repo
- [Model Context Protocol spec](https://modelcontextprotocol.io/) — open standard документация
- [Figma MCP guide](https://help.figma.com/hc/en-us/articles/32132100833559-Guide-to-the-Figma-MCP-server) — установка и use cases
- [Claude Code documentation](https://docs.claude.com/en/docs/claude-code) — полные доки CLI
- [Claude Design + Figma MCP loop](https://medium.com/design-bootcamp/claude-design-complete-guide-figma-to-frontend-d94dcc06320c) — практический guide
- [awesome-claude-skills](https://github.com/travisvn/awesome-claude-skills) — кураторская подборка

---

## Cross-references

- [`01_ai_augmented_workflow.md`](01_ai_augmented_workflow.md) — где AI помогает (контекст для Skills)
- [`02_prompt_engineering_for_design.md`](02_prompt_engineering_for_design.md) — Skills как переиспользуемые промпты
- [`04_design_engineer_future.md`](04_design_engineer_future.md) — Claude Code в DE workflow
- [`../05_design_systems/02_design_tokens.md`](../05_design_systems/02_design_tokens.md) — для Skill `token-export`
- [`../06_accessibility/01_wcag_principles.md`](../06_accessibility/01_wcag_principles.md) — для Skill `a11y-audit`
- [`../07_tools_stack/05_handoff_devmode_storybook.md`](../07_tools_stack/05_handoff_devmode_storybook.md) — handoff контекст
- [`../09_workflow/05_dev_handoff_qa.md`](../09_workflow/05_dev_handoff_qa.md) — dev-handoff Skill use case
- [`../11_career/01_case_study_writing.md`](../11_career/01_case_study_writing.md) — case-study-writer Skill use case
- [`../../research/claude_ecosystem.md`](../../research/claude_ecosystem.md) — глубокий research source

---

## Changelog

- **2026-04-20** — создан. Контекст: MCP стал de facto стандартом, Figma MCP open beta март 2026, Claude Design GA preview апрель 2026. Структура: MCP/Skills/Plugins, топ-7 skills, 4 кастомных skills для команды, sub-agents, end-to-end pipeline.
