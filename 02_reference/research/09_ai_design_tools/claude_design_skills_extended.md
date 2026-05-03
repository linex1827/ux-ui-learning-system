# Claude Design Skills — расширенный каталог для дизайнеров

> Источник: research, май 2026. Дополняет `claude_skills_ecosystem.md` детальным описанием 7 design-related skills из официального `anthropics/skills` репо.

## TL;DR

Anthropic Skills (формально: **Agent Skills**) — переиспользуемые модули для Claude Code / claude.ai / Claude API. Официальный репо `anthropics/skills` содержит **17 skills**, из них **7 design-фокусных**: `frontend-design` (564,908 installs!), `canvas-design`, `brand-guidelines`, `theme-factory`, `web-artifacts-builder`, `algorithmic-art`, `skill-creator`. Бэкенд-аналог: npm packages для дизайн-задач — устанавливаешь раз, агент переиспользует. Marketplace: `claude.com/plugins`. Установка: `/plugin marketplace add anthropics/skills` → `/plugin install <name>@anthropic-agent-skills`.

---

## 1. Что это

### Концепция Agent Skills

Skill = **предзагруженный набор инструкций + файлов + tool definitions** для конкретной задачи. Когда агент видит подходящий контекст, **автоматически активирует** skill (через description matching).

Структура файла skill (упрощённо):

```markdown
---
name: frontend-design
description: Generate distinctive, production-grade frontend interfaces 
             that avoid generic "AI slop" aesthetics. Triggers on: build/design 
             frontend, create UI, generate landing page, etc.
---

# Frontend Design

## Process
1. Identify purpose, audience, aesthetic direction
2. Choose design family (brutalist, maximalist, retro-futuristic, ...)
3. Avoid: Inter, purple gradients, glass-morphism overuse
...
```

### Где живут skills

| Source | Путь | Назначение |
|--------|------|------------|
| **Official repo** | [github.com/anthropics/skills](https://github.com/anthropics/skills) | 17 first-party skills |
| **Plugin marketplace** | [claude.com/plugins](https://claude.com/plugins) | Включая community |
| **Local** | `.claude/skills/<name>/SKILL.md` | Custom для проекта |
| **Global** | `~/.claude/skills/<name>/SKILL.md` | Custom user-wide |

### Backend-аналог
Skill ≈ **npm package** для AI-агента. Description = `package.json` keywords. Files = source code. Auto-activation = lazy import based on usage context.

Или: Skill ≈ **kubectl plugin** — расширение базовой функциональности через well-defined interface.

---

## 2. Setup / install

### Через Claude Code marketplace

```bash
# 1. Add Anthropic skills marketplace
/plugin marketplace add anthropics/skills

# 2. Install plugin bundle
/plugin install document-skills@anthropic-agent-skills
/plugin install example-skills@anthropic-agent-skills
```

После установки — Claude Code автоматически загружает skills при запуске.

### Через claude.ai (Pro / Max / Team)

- В UI: Settings → Skills → Browse → Install
- Все official skills доступны без manual setup на платных планах

### Manual install (для custom)

```bash
mkdir -p .claude/skills/frontend-design
curl -O https://raw.githubusercontent.com/anthropics/skills/main/skills/frontend-design/SKILL.md
mv SKILL.md .claude/skills/frontend-design/SKILL.md
```

После — restart Claude Code или `/reload`.

### CLI (для скриптов)

```bash
npx claude-plugins install @anthropics/claude-code-plugins/frontend-design
# или (если используешь clawhub)
clawhub install anthropics/web-artifacts-builder
```

### API (для programmatic use)

```python
from anthropic import Anthropic
client = Anthropic()

response = client.messages.create(
    model="claude-opus-4-7",
    max_tokens=4096,
    messages=[{"role": "user", "content": "Build a landing page"}],
    skills=[{"type": "frontend-design"}]  # активирует skill
)
```

---

## 3. Семь design-фокусных skills (детально)

### 3.1 `frontend-design` (564,908 installs — флагман)

**Цель**: генерация distinctive frontend без AI-slop.

**Когда активируется**: «build frontend», «create UI», «design landing page», «make a dashboard» — auto-trigger.

**Что делает**:
1. **Спрашивает / выводит aesthetic direction** до кода — purpose, audience, family
2. Выбирает из 9 семейств (см. ниже)
3. Применяет «anti-slop» правила:
   - **Не Inter / system-ui** (предлагает Source Serif, IBM Plex, JetBrains Mono, Manrope)
   - **Не purple gradients** (warm palettes, terracotta, oxblood, deep teals)
   - **Не glass-morphism overuse** (intentional, не везде)
   - **Не perfect symmetry** (asymmetry, grid-breaking accents)
   - **Не generic emojis** (custom illustration style или Lucide)

**Aesthetic families** (поддерживаются):
1. Brutalist (hard edges, raw)
2. Maximalist (dense, ornate)
3. Retro-futuristic (80s / 90s sci-fi)
4. Luxury (oxblood, gold, serif, generous space)
5. Playful (saturated, illustrated)
6. Editorial (Source Serif, columns)
7. Terminal-core (monospace, phosphor)
8. Cinematic dark (gradients, oversized type)
9. Glass / Soft-futurism (frosted blur, intentional)

**Use case**: каждый раз когда прыгаешь в Bolt / v0 / Lovable — `frontend-design` skill включён → output не выглядит как «ещё один AI startup landing».

**Пример активации**:

```
User: Build a settings panel with dark mode support.

Claude (with frontend-design active):
"Before building, let me set the design direction.

PURPOSE: Settings panel — should feel calm, organized, technical.
AUDIENCE: Power users, mid-to-senior technical role.
AESTHETIC: I'll go with **Terminal-Core** — monospace for keyboard shortcuts, 
phosphor accent on toggles, dark default, generous spacing.

Reference: Warp, Linear's settings, Raycast.

Now building..."
```

**Не использовать когда**: нужен максимально-конформный «B2B SaaS обычный look» — skill будет тащить в более distinctive направление.

**Install**:
```bash
/plugin install frontend-design@anthropic-agent-skills
```
Или через claude.com/plugins/frontend-design.

### 3.2 `canvas-design`

**Цель**: создавать **визуальный арт** в `.png` и `.pdf`.

**Что делает**:
- Применяет design philosophy (composition, color theory, typography)
- Генерирует через образы / SVG / canvas API
- Output: статичные изображения, не интерактивный UI

**Use case**:
- Постеры, обложки, social media graphics
- Diagrams (когда не подходит Mermaid / FigJam)
- Print-ready PDF собственного дизайна

**Не путать с**: `algorithmic-art` (генеративные паттерны через p5.js).

**Когда брать**: одноразовый visual artifact (постер для конференции, обложка статьи), **не итерация**.

**Install**:
```bash
/plugin install canvas-design@anthropic-agent-skills
```

### 3.3 `brand-guidelines`

**Цель**: применять **Anthropic's official brand** (цвета, шрифты, стиль) к артефактам.

**Что внутри**:
- Anthropic colors (terracotta, claude oranges, neutrals)
- Anthropic typography (Söhne, Tiempos)
- Visual formatting standards
- Воочие: «делай как Anthropic делает»

**Use case (для пользователя)**:
- Если работаешь над **Anthropic-related** контентом (статьи, презентации, документация для Anthropic-стека)
- Как **template** для своего brand-guidelines skill (форкнуть структуру)

**Не для общего использования** — это специфично Anthropic look.

**Что заимствовать**: структуру skill как **шаблон для собственного brand skill**:

```markdown
---
name: my-brand-guidelines
description: Apply [Brand Name]'s visual identity to generated artifacts
---

# My Brand Guidelines

## Colors
- Primary: #E63946 (warm terracotta)
- Secondary: #F1FAEE (cream)
- ... (full palette)

## Typography
- Display: Source Serif Pro
- Body: Inter
- Mono: JetBrains Mono

## Spacing rhythm
- Base: 4px
- Scale: 4 / 8 / 16 / 24 / 32 / 48 / 64

## Anti-patterns
- Never use purple gradients
- Never use stock photos
```

### 3.4 `theme-factory`

**Цель**: генерация и кастомизация **тем (themes)** — light/dark/custom.

**Что делает**:
- Из 1 brand color → полноценная палитра (primitive + semantic tokens)
- Light + dark variants с правильными контрастами
- Generates token files (CSS vars, JSON, Tailwind config)
- Учитывает WCAG (auto-checks contrast ratios)

**Use case**:
- Быстрый bootstrap дизайн-системы
- Создать тему из brand color (e.g., «#3D5A80 — terracotta accent»)
- Multi-tenant продукт (per-customer themes)
- Holiday / event-specific themes

**Workflow**:

```
User: Generate a theme based on terracotta (#E07856) for our hostel-booking app.

theme-factory output:
- Tailwind config с extended colors
- CSS variables file (light + dark)
- WCAG-checked semantic tokens (text-on-bg ratios)
- Documentation в Markdown
```

**Install**:
```bash
/plugin install theme-factory@anthropic-agent-skills
```

**Не путать с**: `frontend-design` (он про общий aesthetic), `theme-factory` про конкретные colour systems.

### 3.5 `web-artifacts-builder`

**Цель**: создавать **complex multi-component HTML artifacts** для claude.ai.

**Когда нужен**:
- НЕ простой single-file artifact (для этого встроенный artifact mode)
- Нужны: state management, routing, multiple components, shadcn/ui
- Технически: React + Tailwind + shadcn/ui в одном HTML

**Что включает**:
- Bundling React + Tailwind + shadcn в один self-contained HTML
- Routing (react-router-dom inlined)
- State (Zustand / context)
- shadcn primitives ready

**Use case**:
- Интерактивный демо для презентации (один HTML файл — share via email)
- Прототип для usability test без deploy
- Обучающий interactive artifact для Notion / docs

**Пример output**:
```html
<!DOCTYPE html>
<html>
<head>
  <script src="https://unpkg.com/react@18/umd/react.production.min.js"></script>
  <script src="https://cdn.tailwindcss.com"></script>
  <!-- ... -->
</head>
<body>
  <div id="root"></div>
  <script type="text/babel">
    // Full multi-component app
  </script>
</body>
</html>
```

**Install**:
```bash
/plugin install web-artifacts-builder@anthropic-agent-skills
```

**Не использовать для**: production deploy (для этого — v0, Bolt, Lovable). Это **artifact**, не app.

### 3.6 `algorithmic-art`

**Цель**: генерация **алгоритмического арта через p5.js** — geometric patterns, flow fields, particle systems, fractals.

**Что делает**:
- Использует seeded randomness (reproducible art)
- Параметрический подход — задаёшь tweakable params
- Output: p5.js sketch (HTML + JS)
- Interactive parameter exploration (slider controls)

**Use case**:
- Background patterns для hero sections
- Generative wallpapers / posters
- Interactive desktop / mobile wallpapers
- Demo / showcase для портфолио (показать «AI-augmented designer»)

**Пример активации**:
```
User: Generate a flow field background pattern for a music app hero section. 
Warm tones (orange + yellow). Subtle, not distracting.

algorithmic-art output:
- p5.js sketch с tunable parameters
- HTML preview file
- Parameter sliders для регулировки density, speed, opacity
- Export to PNG with seed value (reproducible)
```

**Install**:
```bash
/plugin install algorithmic-art@anthropic-agent-skills
```

**Pair с**: `frontend-design` для интеграции pattern в полный landing.

### 3.7 `skill-creator`

**Цель**: meta-skill для **создания, тестирования, бенчмаркинга других skills**.

**Что внутри**:
- Templates для нового skill (frontmatter + structure)
- Eval framework (test cases для проверки skill triggering)
- Performance benchmark (variance analysis)
- Description optimizer (улучшение auto-trigger accuracy)

**Use case**:
- Создать **custom skill для своего проекта** (e.g., `hostel-booking-design-system` skill)
- Улучшить description у существующего skill
- Запустить eval — реально ли skill срабатывает на нужных промптах

**Workflow создания**:
```
User: Create a skill for our hostel-booking design system.
It should trigger on "design X", "build X", "generate X" 
where X is anything related to our hostel app.

skill-creator output:
1. Asks for skill purpose, scope, examples
2. Generates SKILL.md frontmatter + structure
3. Suggests directory layout
4. Adds 5-10 example invocations
5. Runs eval — tests on synthetic prompts, reports trigger accuracy
```

**Install**:
```bash
/plugin install skill-creator@anthropic-agent-skills
```

**Pair с**: любой другой skill — для итеративного улучшения.

---

## 4. Сводная таблица

| Skill | Installs | Trigger | Output | Best for |
|-------|----------|---------|--------|----------|
| **frontend-design** | 564,908 | "build UI", "design X" | React + Tailwind + bold aesthetic | Anti-AI-slop frontend |
| **canvas-design** | n/a | "create poster", "make image" | PNG / PDF | Static visuals |
| **brand-guidelines** | n/a | "Anthropic style" | Anthropic-styled artifact | Anthropic-related work + template |
| **theme-factory** | n/a | "create theme", "color system" | Token files (CSS/JSON/Tailwind) | Design system bootstrap |
| **web-artifacts-builder** | n/a | "complex artifact", "multi-component HTML" | Self-contained HTML | Demos, portfolios |
| **algorithmic-art** | n/a | "generative pattern", "p5.js art" | p5.js sketch | Background patterns, wallpapers |
| **skill-creator** | n/a | "create skill", "improve skill" | New SKILL.md + evals | Meta — building custom skills |

---

## 5. Use-cases для backend-dev → designer

### A. Каждый день: `frontend-design` always-on

Включи **frontend-design** глобально (`~/.claude/skills/`). Это даёт:
- Любой prompt про UI = output без AI-slop
- Заставляет AI думать про aesthetic ДО кода
- Учит **тебя** думать про aesthetic direction (метатренировка)

### B. Bootstrap design system: `theme-factory` + custom skill

```
1. theme-factory → generate tokens из brand color
2. skill-creator → create custom "<my-project>-design-system" skill
   → embed tokens + components + DOs/DON'Ts
3. С этого момента твой агент в Cursor / Claude Code
   автоматически придерживается твоей системы
```

### C. Портфолио: `web-artifacts-builder` + `algorithmic-art`

Каждый case study можно завернуть в **interactive HTML artifact**:
- `algorithmic-art` для hero pattern
- `web-artifacts-builder` для multi-section interactive case
- One-file → share via portfolio URL

### D. Custom team skill: `skill-creator` + `brand-guidelines`

Если ты в команде:
1. `skill-creator` создаёт `team-design-language.md`
2. Структура — как `brand-guidelines` (форкнуть)
3. Commit в team repo → все агенты команды используют
4. Eval каждый месяц — где skill не срабатывает, fix

### E. Daily critique: своя `design-critique` skill

```markdown
---
name: design-critique
description: Critique designs against hierarchy, a11y, microcopy, anti-slop
---

# Design Critique

## Process
1. Hierarchy audit (Gestalt + visual weight)
2. a11y check (WCAG 2.1 AA quick scan)
3. Microcopy review (button labels, errors, empty states)
4. Anti-slop scan (Inter check, purple gradient check, ...)

## Output format
Markdown — issue list, then score table.
```

→ один промпт «critique my design» = глубокая проверка.

---

## 6. Сравнение с альтернативами

| Источник skills | Преимущества | Недостатки |
|-----------------|--------------|------------|
| **Official `anthropics/skills`** | Verified, поддержка Anthropic, обновления | Limited (17), generic |
| **Community marketplaces** ([buildwithclaude.com](https://buildwithclaude.com/), [aitmpl.com](https://www.aitmpl.com/)) | 1000+ skills, специализация | Качество вариируется, security risks |
| **Custom (skill-creator)** | Точно под твой проект | Время на разработку + eval |
| **MCP servers** | Доступ к external systems (Figma, GitHub) | Skill ≠ MCP — это разные слои |

### Skills vs MCP — разница

- **Skill** = предзагруженные инструкции + статические файлы
- **MCP** = протокол для подключения внешних систем (Figma API, GitHub, Notion)

Можно комбинировать: **Skill + MCP** = «следуй этим инструкциям + используй Figma MCP для чтения файла».

---

## 7. Limitations

### Технические
- **Auto-trigger не идеален**: skill может не сработать на синонимах. Eval через `skill-creator` помогает, но не гарантирует
- **Token cost**: каждый активный skill добавляет к context (минорно, но при 10+ — заметно)
- **Версионирование**: skills обновляются — может сломать привычный output

### Процессные
- **Отсутствие community curation**: official 17 — мало; community quality неравномерное
- **Нет dependency management**: если skill A требует B — это manual
- **Нет sandboxing**: skill = инструкции AI, не код, но всё равно влияет на результаты

### Качественные
- **frontend-design слишком «distinctive»** для conservative B2B — иногда нужен generic look
- **canvas-design / algorithmic-art** ограничены SVG/canvas API — не для сложной генерации (используй DALL-E / Midjourney для photorealistic)
- **theme-factory** не учитывает существующий brand — если у тебя уже есть identity, он может предлагать конфликтующие токены

### Безопасность
- **Установка community skills** = выполнение чужих инструкций. Аудит SKILL.md перед install
- **Custom skills с external file refs** — proverить что не качают с подозрительных URLs

---

## 8. Travel/housing app use cases

### A. Bootstrap design system для hostel-booking app

```
1. theme-factory: «Generate theme from terracotta #E07856 для warm-editorial hostel-booking app»
   → Tailwind config + CSS vars + dark variant + WCAG check
   
2. skill-creator: «Create skill 'hostel-booking-ds' that enforces our tokens»
   → custom SKILL.md с tokens, components, anti-patterns
   
3. frontend-design всегда on → каждый new component адекватен
```

### B. Hero pattern для landing

```
algorithmic-art: «Generate flow field pattern для travel app hero. 
Warm palette (orange + amber). Subtle, не отвлекает от CTA. 
Mobile + desktop variants. Reproducible (seeded).»

→ p5.js sketch + PNG export для production. Tunable params.
```

### C. Interactive case study для portfolio

```
web-artifacts-builder: 
«Build interactive case study artifact:
- Section 1: Problem (text + image)
- Section 2: Process (4 steps with click-through)
- Section 3: Solution (interactive prototype embed)
- Section 4: Results (animated metrics counter)
- Stack: React + Tailwind + shadcn + framer-motion
- Single HTML file для портфолио»
```

### D. Brand guidelines для проекта

```
1. Fork brand-guidelines skill structure
2. Edit: 
   - Colors → твой terracotta + cream + neutrals
   - Typography → Source Serif + Inter + JetBrains
   - Voice → warm, anti-corporate
3. Save as ~/.claude/skills/hostel-booking-brand/SKILL.md
4. Каждый new asset (slide, post, doc) — Claude следует
```

### E. Critique skill для weekly design reviews

```
Custom critique skill:
- Hierarchy audit
- a11y WCAG 2.1 AA
- Microcopy review (warmth + brevity)
- Anti-slop check (Inter, purple gradients, glass-morphism)
- Mobile-first check (touch targets, safe areas)
- Travel-app specific (price visibility, booking funnel friction)
```

→ каждую неделю: «critique attached screen» = consistent quality bar.

---

## Further reading

- [github.com/anthropics/skills](https://github.com/anthropics/skills) — official repo
- [frontend-design plugin](https://claude.com/plugins/frontend-design) — 564k installs landing
- [canvas-design](https://github.com/anthropics/skills/tree/main/skills/canvas-design)
- [brand-guidelines](https://github.com/anthropics/skills/tree/main/skills/brand-guidelines)
- [theme-factory](https://github.com/anthropics/skills/tree/main/skills/theme-factory)
- [web-artifacts-builder](https://github.com/anthropics/skills/blob/main/skills/web-artifacts-builder/SKILL.md)
- [algorithmic-art](https://github.com/anthropics/skills/blob/main/skills/algorithmic-art/SKILL.md)
- [skill-creator](https://github.com/anthropics/skills/blob/main/skills/skill-creator/SKILL.md)
- [skill-creator plugin page](https://claude.com/plugins/skill-creator)
- [Anthropic Agent Skills overview](https://docs.claude.com/en/docs/build-with-claude/agents-and-tools/agent-skills/overview)
- [Discover plugins (Claude Code docs)](https://code.claude.com/docs/en/discover-plugins)
- [The 18 Best Claude Code Skills for UI/UX Design](https://pasqualepillitteri.it/en/news/576/claude-code-skills-design-uiux-guide)
- [awesome-claude-skills (community curation)](https://github.com/travisvn/awesome-claude-skills)
- [Anthropic Skills walkthrough (claudecn)](https://claudecn.com/en/blog/claude-official-skills-walkthrough/)

## Cross-references

- [`claude_skills_ecosystem.md`](claude_skills_ecosystem.md) — base research для Skills (apr 2026 snapshot)
- [`claude_ecosystem.md`](claude_ecosystem.md) — Claude Design + plugin overview
- [`mcp_for_design_2026.md`](mcp_for_design_2026.md) — Skills vs MCP сравнение
- [`design_prompts_library_2026.md`](design_prompts_library_2026.md) — prompts которые можно завернуть в skills
- [`v0_vercel_react_ui.md`](v0_vercel_react_ui.md) — frontend-design skill spasает от AI-slop в v0
- [`bolt_new_lovable.md`](bolt_new_lovable.md) — frontend-design + Lovable = production-quality MVP
- [`notion_prototype_playground_workflow.md`](notion_prototype_playground_workflow.md) — Notion использует custom skills (find-icon, /figma, /deploy)
- [`../05_design_systems/design_tokens.md`](../05_design_systems/design_tokens.md) — для theme-factory output

## Changelog

- 2026-05-03 — создан. Расширенный каталог 7 design-skills из `anthropics/skills` репо. Дополняет `claude_skills_ecosystem.md` детальными use-cases для backend-dev → designer transition.
