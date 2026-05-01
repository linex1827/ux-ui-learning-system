# 02 — Prompt engineering для дизайн-AI

## TL;DR

Промпт для дизайн-AI — это **бриф клиенту**, а не «магическое заклинание». Структура: **context + role + task + constraints + examples + format**. Для Claude — XML-структура и длинный контекст, для ChatGPT — markdown и пошаговость, для Midjourney — модификаторы и weights, для Figma Make / Stitch — frame + DS attachment + конкретный output. Chain-of-thought (рассуждай перед ответом) для iteration. System prompt — постоянная роль, user prompt — конкретный запрос. Few-shot (2–3 примера в промпте) — лучший hack для style transfer. Anti-patterns: vague prompts, no examples, no constraints, promptzilla. В файле — 6 production-промптов: dashboard redesign, empty state, microcopy, icon variants, color palette, competitive analysis.

---

## 1. Почему backend-dev'у это легко

Промпт — это **спецификация функции**. Backend-dev уже умеет:

- Писать API spec (input → output, types, errors).
- Думать в terms of contracts.
- Отделять signal от noise.

Дизайн-промпт — то же самое, но output измеряется taste'ом, не tests'ами. Это и есть основная сложность: **acceptance criteria размыты**, поэтому компенсируешь точностью brief'а и examples'ами.

**Mental model:** промпт = «junior дизайнер, который никогда не работал в твоей компании, не знает бренд, не имеет doмен-знаний, но имеет всё ремесло мира». Что ему нужно сказать?

---

## 2. Универсальная структура промпта (CRTCEF)

**C**ontext + **R**ole + **T**ask + **C**onstraints + **E**xamples + **F**ormat. Запоминаешь как «CRTCEF» (или «Crystal Café», если нужна мнемоника).

### 2.1. Context (что и зачем)

```
Контекст: B2B SaaS для observability (мониторинг production-инфраструктуры).
Аудитория: SRE и backend-инженеры, 5+ лет опыта, работают с Datadog/Grafana.
Этап продукта: scale-up (2 года в production, ~3000 paying teams).
Задача в roadmap: Q2 2026 — упростить onboarding.
```

Без context AI генерит generic. С context — speaks к твоей задаче.

### 2.2. Role (кто говорит)

```
Ты — senior product designer с 8 годами в B2B SaaS, специализация — dashboards и data-viz.
Знаешь Material 3, HIG, WCAG 2.2, Figma Variables.
Опыт работы в Datadog, Linear.
```

Помогает Claude/ChatGPT «выбрать tone» ответа. Особенно ценно для критики и synthesis.

### 2.3. Task (что делать)

```
Спроектируй empty state для нового dashboard, которого пользователь ещё не настроил.
```

Конкретный, глагол-первый, single-task. Если несколько задач — раздели на промпты.

### 2.4. Constraints (рамки)

```
- Язык: English
- Tone: encouraging, не patronizing
- Длина copy: ≤15 слов в headline, ≤30 в подзаголовке
- Должна быть 1 primary action (button), max 1 secondary link
- Бренд: minimal, sans-serif, accent color #5E5CE6
- Accessibility: WCAG 2.1 AA контраст
- Edge case: учесть, что пользователь уже видел onboarding tour
```

**Ключевой принцип:** constraints конкретны и измеримы. «Make it cleaner» — мусор. «Reduce visual elements to ≤5» — работает.

### 2.5. Examples (few-shot)

```
Хорошие примеры empty states (paste screenshots или описания):
1. Linear: «No issues yet. Time to make some progress.» + 1 button «Create issue»
2. Notion: «This page is empty. Press / to add content.» + inline hint
3. GitHub Actions: «Get started with GitHub Actions» + 3 template cards

Плохие примеры:
1. «No data» (бесполезно, не помогает next step)
2. «You haven't done anything yet» (passive-aggressive tone)
```

Few-shot **самый мощный** инструмент для style transfer. 2–3 примера лучше длинного описания.

### 2.6. Format (как отдавать)

```
Output:
- 5 вариантов headline + body
- Для каждого: tone-marker (encouraging | technical | playful)
- Markdown table: | # | Headline | Body | Primary CTA | Tone |
- В конце: 1-параграф рекомендация, какой вариант лучший и почему
```

Чёткий output избавляет от 50% follow-ups.

---

## 3. Особенности по моделям 2026

### 3.1. Claude (Sonnet 4.6 / Opus 4.7) — XML и длинный контекст

Claude обучен на XML-теги. Структура:

```xml
<context>
B2B SaaS observability tool. Senior backend audience.
</context>

<role>
Senior product designer, 8 years B2B, ex-Datadog.
</role>

<task>
Design 5 empty state variants for new dashboard.
</task>

<constraints>
- WCAG AA contrast
- Max 15 words headline
- 1 primary action only
- Tone: encouraging
</constraints>

<examples>
<good>Linear: «No issues yet. Time to make some progress.»</good>
<bad>«No data» (no next step hint)</bad>
</examples>

<output_format>
Markdown table with: # | Headline | Body | CTA | Tone
</output_format>
```

**Длинный контекст:** Opus 4.7 = 1M токенов. Можно вкинуть весь brand guideline, codebase snippets, 5 транскриптов интервью — обработает.

**Тонкость:** Claude любит «think step by step» в начале — chain-of-thought повышает качество reasoning-задач (audit, critique).

### 3.2. ChatGPT (GPT-5 / GPT-5 Pro) — markdown и пошаговость

ChatGPT лучше с markdown-структурой:

```markdown
# Context
B2B SaaS observability...

# Role
Senior product designer...

# Task
Design 5 empty state variants

## Steps
1. Analyze the use case
2. Generate 5 variants with different tones
3. Recommend the best one

## Output
Markdown table
```

**ChatGPT Projects** — аналог Claude Projects: загружаешь brand guideline, design tokens — используются во всех чатах проекта.

**Custom GPTs** — можно собрать своего «UX Writer» / «A11y Auditor» с system prompt, переиспользуемого в команде.

### 3.3. Midjourney (v7+) — модификаторы и weights

Для image generation (illustrations, moodboards, hero images):

```
modern dashboard UI for B2B observability,
dark theme, accent purple #5E5CE6,
data density medium, sans-serif typography,
inspired by Linear and Vercel,
clean grid layout,
--ar 16:9 --style raw --v 7 --s 250
```

Ключевое:
- `--ar` aspect ratio (16:9 для dashboards, 4:5 для mobile)
- `--style raw` для меньшей «artistic» обработки
- `--s` (stylize) 100–500: меньше = ближе к промпту
- Weights: `purple::2 pink::1` — purple важнее
- `--no` для исключения: `--no logo, watermark`

**Для UI mockups:** Midjourney слабее, чем Claude Design / Stitch. Используй для mood, не для production.

### 3.4. Figma Make — frame-first

Figma Make работает лучше всего, когда вход — **существующий frame** (даже rough):

```
Контекст: см. attached frame (sidebar layout с 3 колонками).
Используй кит "Acme DS" (Make Kit, attached).
Бренд: см. brand-guideline.pdf (Make Attachment).

Задача: добавить empty state в правую колонку
для случая «no widgets configured yet».

Constraints:
- Используй компонент EmptyState из DS
- Primary CTA: «Add your first widget»
- Иллюстрация: использовать SVG из DS, не генерируй новую
- Не меняй sidebar и header
```

**Make Kits** (npm-пакеты + tokens) и **Make Attachments** (PDF, MD, TSX, CSV) — главное оружие против generic output ([blog](https://www.figma.com/blog/introducing-make-kits-and-make-attachments/)).

**Frame-based prompting** — селектишь frame → Make видит его как контекст и не «переизобретает» layout.

### 3.5. Google Stitch — short prompts + theme

Stitch ценит лаконичность + явный theme:

```
B2B observability dashboard for SRE.
Dark theme, accent #5E5CE6.
Sidebar nav, 3 widgets in main area: status overview, recent alerts, top services.
Multi-screen: include detail view for one service.
Style: Linear-inspired, minimal, dense data.
```

**Voice Canvas** (март 2026) — можно надиктовать: «add a side panel for filters». Полезно для ideation в pair-design.

**DESIGN.md** — текстовый design system, который Stitch уважает. Простой markdown с tokens / patterns.

### 3.6. Claude Design (Opus 4.7) — иерархия + sliders

Помимо текстового промпта, Claude Design имеет **слайдеры**:

- `DESIGN_VARIANCE` 1–10 — насколько смелые варианты (1 = safe, 10 = experimental)
- `MOTION_INTENSITY` 1–10 — статика → мощная анимация
- `VISUAL_DENSITY` 1–10 — sparse → dense

Промпт сам:

```
Дизайн lending page для open-source dev tool (CLI).
Audience: senior engineers, hate marketing-speak.
3 sections: hero, features (3 cards), CTA.
Tone: technical, no superlatives, no «революционный».
Reference: rauno.me, vercel.com, linear.app.

DESIGN_VARIANCE: 7 (хочу не-обычный layout)
MOTION_INTENSITY: 4 (subtle hover transitions)
VISUAL_DENSITY: 5 (medium)
```

---

## 4. Chain-of-thought и iteration

### 4.1. Chain-of-thought (CoT)

Просишь модель **рассуждать перед ответом** — качество подскакивает на reasoning-задачах:

```
Перед тем как генерировать варианты, подумай:
1. Какие user goals на этом экране?
2. Какие antipatterns empty states ты избегаешь?
3. Какой tone уместен для этой аудитории?
4. Какие visual elements конкурируют за attention?

Потом сгенерируй 5 вариантов.
```

Особенно ценно для:
- Critique (выводит reasoning)
- A11y audit (показывает, какой WCAG criterion)
- Information architecture (разбор trade-offs)

**Не нужно** для простых задач (переименование слоёв, генерация цветов) — добавляет токенов и времени.

### 4.2. Iteration loop

Не пиши 1 идеальный промпт. Пиши 5 промптов, каждый — refinement.

```
Промпт 1: «5 empty states для X» → AI выдаёт 5 вариантов
Промпт 2: «Вариант 3 хорош, но слишком formal. Переделай в tone Linear» → 3 варианта
Промпт 3: «headline вариант 2 лучший, поменяй CTA на verb-first» → финал
```

Каждый промпт — короткий, точечный. Иногда лучше 5 коротких промптов, чем 1 длинный.

### 4.3. Reflexion / self-critique

Просишь AI **критиковать своё output**:

```
Сгенерируй 5 вариантов.
Потом отдельным блоком — раскритикуй каждый по 3 критериям:
1. Clarity для нового user'а
2. Accessibility (контраст, длина)
3. Bren-fit (Linear-like minimalism)

Финал: укажи 1 лучший.
```

Часто self-critique выявляет проблемы, которые модель не учла в первом проходе.

---

## 5. System prompt vs User prompt

### 5.1. System prompt (постоянная роль)

Используется в:
- Claude Projects → «Project instructions»
- ChatGPT Custom GPTs → «Instructions»
- API → `system` параметр
- Claude Skills → SKILL.md (см. [`03_claude_skills_ecosystem.md`](03_claude_skills_ecosystem.md))

Содержит то, что не меняется между чатами: роль, бренд, tone, tools.

```
Ты — senior product designer для Acme (B2B observability).
Бренд:
- Tone: technical, не маркетинговый
- Цвета: --acme-purple #5E5CE6, --neutral-50..900, --semantic-error #DC2626
- Шрифт: Inter Variable
- Spacing: 4px base, 8/12/16/24/32/48/64

Принципы:
- Density над white space (наша audience любит много данных)
- Keyboard-first
- WCAG 2.1 AA минимум

Output:
- Всегда markdown
- Code в ```tsx fenced blocks
- Ссылки на компоненты Acme DS, не shadcn

Никогда не используй: emoji, exclamation marks, маркетинг-фразы.
```

### 5.2. User prompt (конкретный запрос)

Короткий, task-specific. System prompt уже задал контекст.

```
Empty state для billing dashboard, no invoices yet.
5 вариантов. Markdown table.
```

**Правило:** если повторяешь одно и то же в начале каждого промпта — переноси в system prompt / project instructions.

---

## 6. Few-shot для style transfer

Самый мощный hack. 2–3 example лучше 200 слов описания.

### 6.1. Style transfer для копирайтинга

```
Tone reference (примеры из Linear):
- «Edit to add an attachment»
- «Bring your own provider — works with any LLM»
- «You don't need permission to ship.»

Это: short, action-oriented, no hyperbole, occasional second-person, no exclamation.

Сгенерируй 5 headlines для нашей feature «AI-powered alert grouping»
в этом tone.
```

### 6.2. Visual style transfer (Midjourney / Claude Design)

```
Style reference: см. attached screenshots:
1. Linear sidebar (compact, 4px borders, neutral grays)
2. Vercel dashboard (asymmetric, monospace numbers, subtle dividers)
3. Stripe API docs (3-column, syntax-highlighted code blocks)

Сгенерируй dashboard в этом combined style.
```

### 6.3. Component pattern transfer

```
Pattern reference (из shadcn/ui):
- Button: cn(baseStyles, variantStyles, sizeStyles), forwardRef, asChild
- DropdownMenu: composition pattern (Root + Trigger + Content + Item)

Спроектируй наш `<Combobox>` в этой же паттерн-конвенции.
```

---

## 7. Production-промпты (готовые шаблоны)

### 7.1. Dashboard redesign

```xml
<context>
SaaS dashboard для project management. Текущая версия — 2 года, технический долг.
Audience: PM и engineering managers, 5–50 человек в команде.
Pain points (из 12 user-interviews):
- «Слишком много полей в filter bar»
- «Не понимаю, что приоритет»
- «Mobile нечитаем»
</context>

<role>
Senior product designer, 8 лет в B2B PM tools.
</role>

<task>
Спроектируй redesign main dashboard view.
Сгенерируй 3 концепта в порядке возрастания «смелости»:
A. Conservative refresh (то же IA, лучше hierarchy)
B. Reorganized (новая IA, агрегаты сверху, list ниже)
C. Bold (cards-based, AI-prioritized, mobile-first)
</task>

<constraints>
- WCAG 2.1 AA
- Tokenized colors (semantic only, no hex)
- Поддержка 50+ items в list
- Filter bar ≤5 видимых полей (rest in dropdown)
- Bulk actions (sticky bar)
- States: empty, loading, error, success
</constraints>

<examples>
<good_pattern>Linear inbox: density + clear hierarchy</good_pattern>
<good_pattern>Stripe dashboard: progressive disclosure</good_pattern>
<bad_pattern>Old Jira: 30 fields visible by default</bad_pattern>
</examples>

<output_format>
Для каждого варианта:
1. ASCII wireframe (или описание sections + grid)
2. Key design decisions (3–5 пунктов)
3. Risk + mitigation
4. Estimated dev effort (S/M/L)

В конце: рекомендация + reasoning.
</output_format>
```

### 7.2. Empty state

```
Context: settings page → "Webhooks" tab.
User: technical (developer / DevOps).
Empty state: ещё не создал ни одного webhook.

Task: 5 вариантов empty state.

Constraints:
- Headline ≤8 слов
- Body ≤25 слов
- 1 primary action: "Create webhook"
- Опционально: 1 secondary link (docs)
- Не использовать emoji
- Tone: helpful, не condescending

Reference (good):
- GitHub Actions: 3 template cards
- Linear: short + action

Reference (bad):
- "No data" (бесполезно)
- "You haven't done anything yet" (passive-aggressive)

Output: markdown table | # | Headline | Body | Primary | Secondary |.
+ recommend one with reasoning (1 параграф).
```

### 7.3. Microcopy (button labels)

```
Контекст: SaaS billing flow.
User: admin аккаунта, нужно отменить план.

Task: 5 вариантов label для button "cancel subscription".

Constraints:
- Verb-first
- ≤4 слов
- Чётко обозначает destructive action
- Не пугающее, но честное (не «Maybe later»)
- В paired set с confirm-button label

Reference (good):
- Stripe: «Cancel plan»
- GitHub: «Delete repository»

Output:
| # | Cancel button | Confirm modal title | Confirm button | Secondary action |
| 1 | ... | ... | ... | ... |

После таблицы: какой вариант наиболее unambiguous и почему.
```

### 7.4. Icon variants

```
Context: B2B SaaS, минималистичный design system.
Existing icon style: Lucide-like, 24x24, 1.5px stroke.

Task: создай icon set для нового feature "Insights" (analytics layer):
- pie-chart
- trending-up
- spark
- ai-magic
- compare

Constraints:
- Single SVG, 24x24 viewBox
- Stroke 1.5px, round-cap, round-join
- Geometric, без декоративных деталей
- Должны быть консистентны с Lucide (style match)
- Поддержка currentColor

Output:
1. SVG-код для каждой
2. Filled-вариант (для active state) каждой
3. Note: какие иконки заведомо переиспользуют существующие Lucide (если уже есть)
```

### 7.5. Color palette

```
Context: rebrand B2B SaaS (observability tool).
Старая палитра: navy + green, перенасыщена.

Task: спроектировать tokenized palette.

Constraints:
- Primary brand color: 1 hue (предложи 3 варианта на выбор)
- Neutral scale: 50, 100, 200, 300, 400, 500, 600, 700, 800, 900, 950 (light + dark mode)
- Semantic: success, warning, error, info (light + dark)
- Все pairs основной/фон должны проходить WCAG 2.1 AA (4.5:1) для text, AAA (7:1) preferable для body
- Должна работать в dark mode (паре neutral-950 + accent)
- Не похожа на: Datadog purple, New Relic green, Grafana orange

Output:
1. 3 предложенных primary hue + reasoning
2. Полная neutral scale (hex + OKLch)
3. Semantic mapping
4. Контраст-таблица (primary on neutral-50, primary on neutral-900, etc)
5. Token JSON (W3C draft format) для Style Dictionary
```

См. [`../04_ui_design/02_color_theory.md`](../04_ui_design/02_color_theory.md) для теории.

### 7.6. Competitive analysis

```
Context: подготовка к Q3 planning. Тема — improve onboarding для нашего B2B SaaS.

Task: проанализируй onboarding 5 leading B2B tools:
- Linear
- Notion
- Vercel
- Stripe
- Datadog

Для каждого:
1. First 60 секунд после sign-up (что user видит)
2. Tour / walkthrough / empty states (паттерн)
3. Time to first value (TTFV) — сколько до first meaningful action
4. Personalization (вопросы при sign-up)
5. Email/in-app drip

Output:
1. Markdown table с критериями × tools
2. 5 cross-cutting patterns (что общее)
3. 3 anti-patterns (что плохо у multiple)
4. 5 рекомендаций для нашего onboarding
5. Список вопросов для user-interview, чтобы валидировать рекомендации

Если у тебя нет точных данных по конкретному tool, отметь как "[need verification]".
```

См. [`../02_ux_research/01_methods_overview.md`](../02_ux_research/01_methods_overview.md).

---

## 8. Anti-patterns

### 8.1. Vague prompts

```
❌ «Сделай dashboard покрасивее»
✅ «Уменьши плотность filter bar до 5 видимых полей, увеличь tap targets до 44px, добавь sticky bulk-actions»
```

### 8.2. No examples

```
❌ «В tone Linear»
✅ «Tone Linear: examples — "Edit to add attachment", "Bring your own provider". Short, no exclamation, occasional second-person.»
```

### 8.3. No constraints

```
❌ «Empty state для dashboard»
✅ «Empty state для dashboard. Headline ≤8 слов, 1 primary CTA, no emoji, tone — Linear, WCAG AA.»
```

### 8.4. Promptzilla

10 страниц с противоречивыми constraints. Лучше:
1. Минимальный промпт.
2. Iterate в 3–5 коротких follow-ups.
3. Если возвращаешься к одному и тому же контексту — выноси в system prompt / project.

### 8.5. No format spec

```
❌ «Дай мне варианты»
✅ «Markdown table | # | Headline | Body | CTA | Tone | + 1 параграф рекомендации»
```

### 8.6. AI-generated final без review

См. [`01_ai_augmented_workflow.md`](01_ai_augmented_workflow.md) anti-pattern #1.

### 8.7. «Make it pop»

Subjective, untranslatable. Замени на конкретику: «увеличь contrast accent на CTA», «добавь subtle drop-shadow elevation-2».

### 8.8. Ignoring constraints в follow-up

Часто после 5-го follow-up'а AI «забывает» constraints. Решение — periodic re-grounding: «Напомню constraints: WCAG AA, no emoji, max 8-word headline». Или Claude Projects / system prompt.

### 8.9. Trust without verify

AI hallucinates URL, component names, library imports. Всегда проверяй:
- Цвета через actual contrast checker
- Шрифт-стили через реальный браузер
- Компоненты через реальную DS

### 8.10. Используешь промпт «единым blob» вместо CRTCEF

Структура CRTCEF — каркас. Можно сокращать (если context очевиден), но не мешай части.

---

## 9. Хранение и переиспользование промптов

Промпты — **artifact**, не одноразовый текст. Веди библиотеку.

### 9.1. Где хранить

- **Notion / Obsidian / Roam** — промпты по категориям (UX writing, audit, IA, components)
- **Claude Projects** — system prompt для частых ролей
- **Custom GPTs** — для команды
- **Claude Skills (SKILL.md)** — для процедурного знания (см. [`03_claude_skills_ecosystem.md`](03_claude_skills_ecosystem.md))
- **GitHub repo** — `prompts/` папка с .md, version controlled

### 9.2. Шаблон записи промпта

```markdown
# Prompt: Empty State Generator

**Use case:** generate 5 empty state variants for SaaS feature.
**Best model:** Claude Sonnet 4.6 (быстро, достаточно качества).
**Last tested:** 2026-04-15.

## Prompt
[промпт]

## Notes
- Хорошо работает с tone Linear
- Иногда забывает CTA verb-first → reminder в follow-up
- Token cost: ~3k input, ~2k output
```

### 9.3. Versioning

Промпты эволюционируют. Когда перестроил — сохрани old (для rollback) и новый. Иногда «улучшения» дают худший output.

---

## 10. Bench: измерение качества промпта

Для production-промптов (которые ты или команда используете часто):

1. **Сделай 5 запусков** одного промпта на 5 близких задачах.
2. **Оцени output** по 3 критериям (например: clarity, brand-fit, completeness) на шкале 1–5.
3. **Среднее >4** = production-ready.
4. **Ниже 3.5** = переделать.
5. **Variance высокий (3 → 5)** = промпт нестабилен, добавь constraints.

Для команды — публичный leaderboard в Notion («наши лучшие промпты, протестированные»).

---

## 11. Tooling 2026

| Категория | Инструмент |
|---|---|
| Promp library | Notion, Obsidian, Raycast snippets |
| Custom AI roles | Claude Projects, ChatGPT Projects, Custom GPTs |
| Reusable across team | Claude Skills, MCP servers |
| Image generation | Midjourney v7, Recraft, Ideogram |
| UI generation | Figma Make, Stitch, Claude Design, v0 |
| Research synthesis | Claude Projects + Dovetail AI |
| A/B test prompts | promptlayer.com, langfuse.com |

---

## 12. Further reading

- [Anthropic Prompt engineering guide](https://docs.claude.com/en/docs/build-with-claude/prompt-engineering/overview) — официальный гайд по Claude
- [OpenAI Prompt engineering guide](https://platform.openai.com/docs/guides/prompt-engineering) — для GPT
- [Midjourney Prompt guide](https://docs.midjourney.com/docs/prompts) — для image gen
- [Claude Design + Figma MCP loop](https://medium.com/design-bootcamp/claude-design-complete-guide-figma-to-frontend-d94dcc06320c) — реальные промпты в пайплайне
- [Frontend-design Skill source](https://github.com/anthropics/skills/blob/main/skills/frontend-design/SKILL.md) — pattern для design system промптов
- [Learn Prompting](https://learnprompting.org/) — comprehensive course

---

## Cross-references

- [`01_ai_augmented_workflow.md`](01_ai_augmented_workflow.md) — где AI помогает (контекст для промптов)
- [`03_claude_skills_ecosystem.md`](03_claude_skills_ecosystem.md) — Skills как переиспользуемые промпты
- [`04_design_engineer_future.md`](04_design_engineer_future.md) — промпты в Claude Code пайплайне
- [`../03_ux_design/06_empty_error_loading_states.md`](../03_ux_design/06_empty_error_loading_states.md) — теория empty states (для промпта 7.2)
- [`../04_ui_design/02_color_theory.md`](../04_ui_design/02_color_theory.md) — теория палитр (для промпта 7.5)
- [`../05_design_systems/02_design_tokens.md`](../05_design_systems/02_design_tokens.md) — token output из промпта 7.5
- [`../06_accessibility/01_wcag_principles.md`](../06_accessibility/01_wcag_principles.md) — A11y constraint
- [`../09_workflow/03_design_critique.md`](../09_workflow/03_design_critique.md) — Reflexion-промпты для critique

---

## Changelog

- **2026-04-20** — создан. Каркас CRTCEF, особенности по моделям 2026 (Claude 4.7, Figma Make Claude 4.6/Gemini 3, Stitch, Midjourney v7), 6 production-промптов.
