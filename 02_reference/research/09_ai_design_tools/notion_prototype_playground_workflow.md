# Notion Prototype Playground — Brian Lovin's workflow

> Источник: research, май 2026. Lenny's Newsletter «How I AI» episode (мар 2026).

## TL;DR

Brian Lovin (designer, Notion AI) построил **shared Next.js монорепо** для прототипирования через Claude Code. Каждый дизайнер работает в namespaced папке, использует **shared component library** (mirrors Notion DS), коммитит через **/deploy slash command**. Результат: «I haven't written a single line of front-end code in 3 months» — но **2.5× lift** в скорости shipping AI features через Statsig experimentation. Stack: Next.js + Tailwind + Bun + GitHub Desktop + Cursor + Claude Code. Полностью **воспроизводимо** для backend-dev → designer track. Главный принцип: «designs need to encounter reality as early as possible» — особенно для AI features где Figma не работает.

**Главное наблюдение Lovin'а**: «You can design what the chat input looks like in Figma, but what you can't design is what it actually feels like to use that thing.»

---

## 1. Что это

### Контекст

Notion AI — продукт, добавленный к Notion в 2023. К 2025 — основной revenue driver. Дизайн AI-фич в Figma оказался **тупиком**: статичные мокапы не передают realtime AI behavior (стриминг ответа, edge cases — пустой результат, медленная сеть, hallucinations). Brian Lovin (Senior Product Designer) построил решение.

### Что такое Prototype Playground

**Single Next.js repository в GitHub**, где **все дизайнеры команды** разрабатывают прототипы. Архитектура:

```
prototype-playground/
├── components/                    # Shared (mirrors Notion DS)
│   ├── ui/                        # Buttons, inputs, modals
│   ├── notion/                    # Notion-specific blocks
│   └── ai/                        # AI chat, suggestions, etc.
├── lib/                           # Shared utilities
│   ├── icons.ts                   # 5,000+ icon library
│   └── api.ts                     # Mock + real API clients
├── designers/                     # Namespaced — one per designer
│   ├── brian/
│   │   ├── ai-chat-v2/
│   │   ├── inline-suggestions/
│   │   └── feedback-prompt/
│   ├── alice/
│   │   └── onboarding-rev/
│   └── ...
├── .claude/                       # Custom slash commands & skills
│   ├── commands/
│   │   ├── figma.md
│   │   └── deploy.md
│   └── skills/
│       └── find-icon/
└── package.json
```

### Зачем именно так

**Преимущества shared монорепо**:
- **Component reuse**: новый дизайнер сразу получает Notion-look UI
- **Cross-pollination**: Alice видит Brian'a code → учится паттернам
- **Single source of truth** для tokens / design system
- **Lower onboarding cost**: новый дизайнер запускает `bun install` → работает за 5 минут

**Преимущества namespaced папок**:
- Никто не overwrite чужой работы
- Чистая история git
- Легко delete старые прототипы

**Преимущества Claude Code workflow**:
- Дизайнер пишет промпт, не код
- Claude использует shared components автоматически
- AI features тестируются с реальными моделями (не моки)

---

## 2. Setup / install

### Stack (точно как у Notion)

| Слой | Tool | Зачем |
|------|------|-------|
| Framework | **Next.js 15** (App Router) | SSR, server actions, React |
| Styling | **Tailwind CSS** | Utility-first, ai-friendly |
| Runtime | **Bun** | Быстрый install + dev server |
| Source control | **GitHub** | Standard |
| Git GUI | **GitHub Desktop** | Дизайнерам комфортнее GUI |
| Editor | **Cursor** | AI-native IDE |
| AI agent | **Claude Code** | Главный «исполнитель» |
| Browser preview | **Chrome** + DevTools MCP | Live preview + inspect |
| Experimentation | **Statsig** | A/B testing, feature flags |
| Analytics | **Vercel Analytics** | Page views, web vitals |

### Setup для backend-dev (воспроизводимый)

```bash
# 1. Создать Next.js
bun create next-app prototype-playground --tailwind --app --typescript

# 2. Установить shadcn (база для UI)
cd prototype-playground
bunx shadcn@latest init

# 3. Установить design system mirror (если есть)
# В Notion это закрытая lib; для своего проекта — твоя UI lib

# 4. Создать namespace
mkdir -p designers/yourname

# 5. Inicializa Claude Code
mkdir -p .claude/commands
mkdir -p .claude/skills

# 6. Установить frontend-design skill (anti-AI-slop)
/plugin install frontend-design@anthropic-agent-skills

# 7. Запустить dev server
bun dev
# → localhost:3000
```

### Three-pane layout (Lovin's screen setup)

```
┌─────────────────────┬─────────────────────┬─────────────────────┐
│                     │                     │                     │
│   Terminal          │   Cursor            │   Chrome browser    │
│   running           │   (code editor)     │   live preview      │
│   Claude Code       │                     │                     │
│                     │                     │                     │
│   chats with Claude │   reviews changes   │   sees results      │
│   issues prompts    │   manual tweaks     │   tests interactions│
│                     │                     │                     │
└─────────────────────┴─────────────────────┴─────────────────────┘
```

**Hardware**: ультраширокий монитор (34" ultrawide или больше) либо два 27" 4K. Без трёх pane — постоянное переключение фокуса убивает flow.

### Custom slash commands (Lovin's setup)

Пример `.claude/commands/figma.md`:

```markdown
---
name: figma
description: Convert Figma design to React code with self-correction loop
---

# /figma command

Workflow:
1. Read Figma URL from $ARGUMENTS
2. Use Figma MCP to fetch design tokens, components, layout
3. Generate React component matching Figma 1:1
4. Run Chrome DevTools MCP to render preview
5. Compare visual output vs Figma screenshot
6. Iterate (max 3 attempts) if mismatch detected

Constraints:
- Use existing shared components (in /components)
- Tailwind only (no CSS-in-JS)
- TypeScript strict mode
- Follow Notion DS tokens
```

И `.claude/commands/deploy.md`:

```markdown
---
name: deploy
description: Deploy current branch — git workflow + PR + CI
---

# /deploy command

Steps:
1. Check git status
2. If changes: git add . && git commit (gen message from diff)
3. Create branch (if on main)
4. Push to origin
5. Open PR via gh CLI
6. Wait for CI checks
7. Report status + PR URL
```

### Custom skill (`find-icon`)

```markdown
---
name: find-icon
description: Resolve icon name from Notion's 5,000+ icon library
---

# Find Icon

When user mentions an icon by name or function, search /lib/icons.ts:
1. Exact name match (case-insensitive)
2. Function keyword match (e.g., "trash" → matches "delete", "bin")
3. Category match (e.g., "navigation" → suggest 5 nav-related icons)

Output:
- Icon name (importable)
- Visual description
- Suggested alternatives (3)
```

---

## 3. Pricing / business model

### Notion'а сторона

- **Internal tool** — не SaaS, не продукт. Cost = developer time + infra.
- **Vercel hosting**: ~$100–500/mo для team prototypes
- **Claude Code**: Anthropic Enterprise plan (точная цена не разглашается)
- **Statsig**: Pro tier ~$1k–5k/mo для team experimentation
- **GitHub**: Team plan $4/seat/mo

### Для тебя (воспроизвести как solo)

| Tool | Cost (solo) |
|------|------------|
| Next.js + Tailwind | $0 |
| Bun | $0 |
| GitHub | $0 (private repos free) |
| Cursor | $0 free / $20 Pro |
| Claude Code | $20 Pro (Claude.ai) или $100 Max |
| Vercel hosting | $0 Hobby / $20 Pro |
| Statsig (если нужно) | $0 starter |
| **Итого / mo** | **$20–60** |

### ROI для команды (Notion's claim)

- **2.5× lift** в скорости shipping AI features через прототипы → Statsig experiments → faster validation
- **3 месяца без front-end кода** для Lovin'а — высвобождает время на дизайн, не имплементацию
- **Designer ships features напрямую** — нет очереди на eng

---

## 4. Workflow practical

### Daily flow (Lovin's)

```
09:00 — Open three-pane setup
        - Terminal: claude code --resume yesterday-session
        - Cursor: open designers/brian/current-project
        - Chrome: localhost:3000/designers/brian/current-project

09:15 — Review yesterday's prototype, list issues to fix
09:30 — Prompt Claude: «Fix the chat input — it shouldn't expand on focus, 
        keep it compact like Linear's command palette»
09:33 — Claude reads code, edits, dev server hot-reloads
09:35 — Test in browser → ok or new prompt
...
12:00 — Review с PM/eng team — share live URL (Vercel preview)
14:00 — Iterate based on feedback
17:00 — /deploy → create PR for production design system update
```

### «Teach Claude to do it itself» principle

Brian's правило: «**When Claude asks you to do something, teach it to do that thing itself.**»

**Example 1**: Claude задаёт «Could you check if the modal works in Chrome?»
**Wrong**: дизайнер открывает Chrome, проверяет вручную, отвечает «yes»
**Right**: дизайнер устанавливает Chrome DevTools MCP → Claude может сам открыть Chrome, инспектировать, тестировать

**Example 2**: Claude генерит «todo: add proper icon here»
**Wrong**: дизайнер находит иконку, копирует name, paste в код
**Right**: создать `find-icon` skill — Claude сам резолвит icon name из библиотеки

### Workflow для AI feature prototype

```
1. Brief (text or Figma): «Add inline AI suggestions in note editor»
   
2. Prompt Claude:
   «Build inline AI suggestion system:
   - When user types in /note editor
   - Detect pause (300ms idle)
   - Send context (last 2 paragraphs) to /api/suggest
   - Display suggestion as ghost text inline
   - Tab to accept, Escape to dismiss
   
   Stack: Next.js + Vercel AI SDK + Claude Sonnet
   Edge cases: empty editor, network error, slow response, rate limit
   Aesthetic: Notion DS — calm grey, minimal animation»

3. Claude генерит:
   - /api/suggest route with streaming
   - InlineSuggestion component
   - Hook (useInlineSuggestion)
   - Edge state handling
   
4. Test live: real Claude Sonnet API → real latency → real edge cases

5. Iterate: «Make suggestion more visible — add subtle highlight на ghost text»

6. Deploy preview URL → share с PM, eng, users for feedback

7. /deploy → PR → если ok, merge into design system
```

### Statsig integration (для experimentation)

```typescript
// lib/statsig.ts — wrapper
import { Statsig } from '@statsig/server-core'

export async function checkExperiment(userId: string, name: string) {
  const client = Statsig.getClient()
  return client.checkGate(userId, name)
}

// In prototype:
const variant = await checkExperiment(user.id, 'inline_ai_suggestions_v2')
if (variant === 'treatment') return <InlineSuggestionV2 />
return <InlineSuggestionV1 />
```

**Lift measurement**: Notion ship'ит prototype → Statsig assigns 50/50 split → measures key metrics (engagement, completion rate, retention) → if **lift > threshold**, ship to 100%.

«**2.5× lift**» — это медианная скорость shipping (от idea до 100% rollout) благодаря прототипам vs предыдущий Figma → eng → ship workflow.

### Self-correction loop (DevTools MCP + visual diff)

Brian'a `/figma` команда работает так:

```
1. Get Figma URL → render reference screenshot
2. Generate React code → render via Chrome DevTools MCP
3. Take screenshot of rendered output
4. Visual diff (pixel comparison) — score 0-100
5. If score < 90:
   - Ask Claude: «Compare images. List 5 differences. Fix code.»
   - Loop (max 3 iterations)
6. If score ≥ 90 OR loop exhausted: report
```

→ автономный loop пока не достигнет визуальной точности.

---

## 5. Сравнение с альтернативами

| Подход | **Prototype Playground** | **Figma prototype** | **v0/Bolt/Lovable** | **Manual code prototype** |
|--------|--------------------------|---------------------|---------------------|--------------------------|
| **Speed initial** | Medium (setup ~1h) | Fast (open Figma) | Fast (prompt) | Slow |
| **Speed iteration** | Fast (Claude prompts) | Fast | Fast | Slow |
| **Real AI behavior** | **Yes** (real APIs) | No (mock only) | Partial (depends) | Yes |
| **Edge cases** | Real | None | Need explicit prompts | Real |
| **Reusable assets** | **High** (shared lib) | Medium (components) | Low (per-prototype) | Low |
| **Team collaboration** | Excellent (PRs, share) | Excellent (multi-cursor) | Limited | Limited |
| **Designer can ship?** | **Yes** (PR to DS) | No (Figma → eng) | Partial | Possible if dev-skilled |
| **Cost** | Self-host + tools | $15/seat | $20-30/mo | Time only |
| **Lock-in** | None (your repo) | Figma | Vercel/StackBlitz/Lovable | None |

### Когда Prototype Playground

- AI features (Notion AI, Linear AI, любой AI feature)
- Realtime / streaming UI
- Edge cases важны для UX
- Designer хочет **ship напрямую**
- Команда из 3+ дизайнеров

### Когда Figma

- Static screens / mockups
- Concept ideation (быстрая отрисовка)
- Stakeholder review без tech overhead
- Брендинг / иллюстрация / motion mockups

### Когда v0 / Bolt / Lovable

- Solo founder MVP
- One-off demo для клиента
- Не нужна интеграция с existing DS
- Готовность к stack lock-in

### Когда manual code

- Production code, не прототип
- Custom backend logic
- Существующий проект с историей

---

## 6. Output examples / quality

### Brian's actual quote (Lenny's podcast)

> «I haven't written a single line of front-end code in 3 months. Claude does it. I describe what I want, review the diff, and approve. The code quality is **better** than what I'd write because Claude follows our DS strictly and doesn't take shortcuts.»

### Что shipped (publicly known features из Notion AI)

- **Q&A** (ask anything in workspace) — prototype iterations через playground
- **AI auto-fill** for databases — A/B tested через Statsig
- **Inline AI** suggestions in editor — multiple variants tested
- **Voice transcription** — UX iterated через playground

### Quality benchmarks (claim'ed by Brian)

- **Component fidelity**: Claude использует shared components в **>95%** случаев (нет «random divs»)
- **a11y baseline**: shadcn primitives → ARIA правильный из коробки
- **TypeScript strict**: код проходит CI без модификаций
- **Time to live prototype**: <30 минут для типового AI feature

### Pitfalls (что Brian отметил)

- **Hallucinated component names**: Claude иногда зовёт component, которого нет → fix через `find-icon`-style skills
- **Style drift**: иногда добавляет inline Tailwind вместо token references → CI lint правит
- **Edge cases**: realtime streaming UI требует тщательного prompt'а с явными edge cases

---

## 7. Limitations

### Технические

- **Setup overhead**: ~1–2 часа initial (Next.js + Tailwind + shadcn + Claude Code + skills)
- **Hardware**: three-pane setup требует ultrawide или dual 4K — без них workflow страдает
- **Repo size**: shared library + designs от всей команды → repo может разрастись (Notion использует Git LFS для assets)
- **Vercel build minutes**: команда из 10 дизайнеров с per-PR previews → ~$200/mo на builds

### Процессные

- **Onboarding кривая**: дизайнер должен научиться чему-то git basics, command line, Cursor, Claude Code
  - Notion инвестирует в onboarding (Brian менторит новых designers)
- **Custom skills maintenance**: 5–10 custom commands/skills нужно поддерживать (when API changes, when DS evolves)
- **Reviewer burden**: PRs от дизайнеров — кто-то с senior eng опытом должен review (особенно для production DS changes)

### Качественные

- **AI hallucinations**: Claude иногда вводит несуществующие props / methods → CI ловит, но iteration cost
- **Aesthetic homogenization**: все дизайнеры используют те же components → продукт может потерять «designerly» уникальные touches (anti-pattern: всё выглядит одинаково)
- **Не для visual-heavy дизайна**: motion, иллюстрация, branding — playground плох; для этого Figma + AfterEffects

### Социальные

- **«I don't write code» полит-некорректно**: некоторые eng воспринимают как угрозу job security
- **Not for everyone**: дизайнеры с фокусом на visual / branding не получат столько value
- **Risk of «designer writing code» backfire**: если PR качество плохое — eng потеряют доверие

---

## 8. Travel/housing app use cases

Контекст: backend-dev → designer applying Brian's playbook к hostel-booking app.

### A. Минимальный setup (week 1)

```bash
# 1. Создать репо
bun create next-app hostel-booking-playground --tailwind --typescript --app
cd hostel-booking-playground

# 2. shadcn для базы
bunx shadcn@latest init

# 3. Установить core components
bunx shadcn@latest add button card input label badge dialog tabs

# 4. Создать структуру
mkdir -p designs/{landing,booking-flow,owner-dashboard,traveler-dashboard}
mkdir -p .claude/{commands,skills}

# 5. Frontend-design skill
/plugin install frontend-design@anthropic-agent-skills
/plugin install theme-factory@anthropic-agent-skills

# 6. Generate theme
# В Claude Code: "Generate theme for warm-editorial hostel app, terracotta primary"

# 7. Запуск
bun dev
```

### B. Прототипировать AI feature (week 3+)

**Example**: AI-powered hostel recommendations

```
Promptable за час:
«Build AI recommendation feature:
- Sidebar: form (city, dates, budget, vibe — backpacker/family/business)
- Submit → /api/recommend (uses Claude Sonnet to suggest 5 hostels with reasoning)
- Results: 5 cards, each with hostel + 2-line AI explanation
- Edge: empty results («No matches — try wider budget»), API error, slow response
- Aesthetic: warm editorial. Cards have subtle terracotta accent.
Stack: Next.js + Vercel AI SDK + shadcn»
```

→ workable AI feature за 1–2 часа vs 1–2 недели через Figma → eng → ship.

### C. A/B test variants (week 5+)

**Statsig integration** для тестирования variants:
- v1: linear list of recommendations
- v2: card grid with hover interactions
- v3: chat-style («Here are my picks:») with streaming response

→ ship все 3, измерить engagement / booking conversion.

### D. Daily routine для solo (адаптировано)

```
09:00 — Open three-pane (terminal + Cursor + Chrome)
09:05 — Read yesterday's notes (memory/feedback_*.md)
09:15 — Pick today's prototype task (per LEARNING_PATH week)
09:30 — Prompt Claude → iterate
12:00 — Review против reference brand (e.g., compare with Hostelworld)
14:00 — Iterate
17:00 — Commit + push (deploy-style command)
17:30 — Update memory (что узнал)
```

### E. Portfolio piece из playground

Каждый прототип в `designs/<name>/` → готовый case study:
- README.md с context + decisions + screenshots
- Live Vercel URL для interactive demo
- GitHub PR с git history (показывает iteration)
- Можно paste в Notion portfolio page

→ к week 10 в портфолио 5–10 живых прототипов вместо статичных Figma frames.

### F. Custom slash commands для travel-app

```markdown
# .claude/commands/listing.md
---
name: listing
description: Generate property listing card with all variants
---

# Generate property listing

Args: $ARGUMENTS (description of property type)

Output:
- Card variant (compact for search results)
- Full-page variant (detail view)
- Gallery component (3-5 photos)
- Price/availability display
- All states: default, hover, saved, unavailable
- a11y: keyboard nav, ARIA labels
```

→ один промпт `/listing budget hostel в Барселоне` = готовый component с вариантами.

---

## Further reading

- [Lenny's Newsletter «How I AI» — Brian Lovin episode](https://www.lennysnewsletter.com/p/i-havent-written-a-single-line-of) — полный transcript, главный источник
- [ChatPRD: How Notion Designs with AI](https://www.chatprd.ai/how-i-ai/how-notion-designs-with-ai-brian-lovins-prototype-playground-and-claude-code-workflows) — детали setup
- [How Notion designers ship live prototypes (YouTube)](https://www.youtube.com/watch?v=s4HGbIhUgVo) — видео-демо
- [Brian Lovin LinkedIn](https://www.linkedin.com/in/brianlovin) — карьера
- [Notion's Prototype Playground (LinkedIn post)](https://www.linkedin.com/posts/brianlovin_i-havent-written-a-single-line-of-front-end-activity-7431778127883821056-UP5a)
- [Notion + Statsig + Vercel experimentation](https://vercel.com/go/experimentation-notion-statsig)
- [Claude Code documentation](https://docs.claude.com/en/docs/claude-code)
- [Cursor](https://cursor.com/) — AI-native IDE
- [Statsig docs](https://docs.statsig.com/) — experimentation platform
- [Vercel AI SDK](https://ai-sdk.dev/) — для AI features в Next.js
- [Roger Wong's notes on Brian Lovin episode](https://rogerwong.me/2026/03/notion-prototype-playground-brian-lovin)
- [Rapid prototyping with Claude Code (Thoughtbot)](https://thoughtbot.com/blog/rapid-prototyping-with-claude-code-how-we-transformed-our-design-sprint-process)

## Cross-references

- [`v0_vercel_react_ui.md`](v0_vercel_react_ui.md) — альтернатива для standalone компонентов (когда не нужен playground)
- [`bolt_new_lovable.md`](bolt_new_lovable.md) — sandbox альтернатива (browser-based, без локального setup)
- [`claude_design_skills_extended.md`](claude_design_skills_extended.md) — Skills которые Notion использует (frontend-design, custom find-icon)
- [`design_prompts_library_2026.md`](design_prompts_library_2026.md) — prompts patterns для playground promptов
- [`claude_skills_ecosystem.md`](claude_skills_ecosystem.md) — base research для Skills (apr 2026)
- [`mcp_for_design_2026.md`](mcp_for_design_2026.md) — Figma MCP + Chrome DevTools MCP (Brian'a self-correction loop)
- [`design_engineer_future.md`](design_engineer_future.md) — DE как профессия — это и есть Brian'a траектория
- [`../01_foundation/ux_ui_tools_landscape_2026.md`](../01_foundation/ux_ui_tools_landscape_2026.md) — место в общей карте AI-tools

## Changelog

- 2026-05-03 — создан. Контекст: Brian Lovin's Lenny's Newsletter episode (мар 2026) — образцовый case study для DE-track. Workflow воспроизводим solo за <60 мин setup.
