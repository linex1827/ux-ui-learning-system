# 02_reference/research — индекс файлов

> Нумерованная карта research-snapshots. Файлы НЕ переименованы (чтобы не ломать 30+ cross-references по проекту), нумерация — только в этом README по дате создания.

## Сводка (11 файлов)

| # | Дата создания | Файл | Строк | Тема | Статус |
|---|---------------|------|-------|------|--------|
| **1** | 2026-04-20 12:40 | [`UI_UX_AI_TOOLS_2026_RESEARCH.md`](UI_UX_AI_TOOLS_2026_RESEARCH.md) | 1099 | **Master research:** 4-слойная AI-модель (Ideation → Grounding → Handoff → QA), Anthropic Skills каталог, рекомендованные стеки | Master doc (read-first) |
| **2** | 2026-04-20 13:40 | [`claude_ecosystem.md`](claude_ecosystem.md) | 159 | Claude Design (research preview 17.04.2026, Opus 4.7) + Claude Skills каталог + плагин Design в Cowork | Snapshot |
| **3** | 2026-04-20 13:40 | [`figma_ai_suite.md`](figma_ai_suite.md) | 147 | Figma AI экосистема: Make, First Draft, AI image tools, Dev Mode MCP, цены (Starter/Pro/Org/Enterprise) | Snapshot |
| **4** | 2026-04-20 13:41 | [`google_stitch.md`](google_stitch.md) | 126 | Google Stitch (ex-Galileo AI после acquisition mid-2025): voice input, multi-screen canvas, free 350+200 ген/мес | Snapshot |
| **5** | 2026-04-20 13:51 | [`video_understanding.md`](video_understanding.md) | 396 | Методы анализа видео для PLAN.md пайплайна (16 YouTube-видео по дизайну) | Pipeline support |
| **6** | 2026-04-20 14:06 | [`asr_landscape.md`](asr_landscape.md) | 217 | ASR модели для русской транскрипции: Whisper, GigaAM, MLX-Whisper | Pipeline support |
| **7** | 2026-04-20 21:12 | [`figma_write_to_canvas_2026-03.md`](figma_write_to_canvas_2026-03.md) | 201 | Figma Write-to-Canvas (24.03.2026): 15 tools, `use_figma` primitive, skills system, Bitovi independent test | Snapshot |
| **8** | 2026-05-01 03:42 | [`ux_ui_tools_landscape_2026.md`](ux_ui_tools_landscape_2026.md) | 947 | **Универсальная карта 11 слоёв инструментов** (L-1 Foundation → L10 AI), travel/housing stack по 3 уровням бюджета, senior workflow, Design Engineer track для backend-dev, 30+ фактов которые GPT упустил | Snapshot |
| **9** | 2026-05-01 03:41 | [`production_workflow_deep_dive_2026.md`](production_workflow_deep_dive_2026.md) | 965 | **Production deep-dive по 4 темам:** education для backend-dev (10-week ~$778), UX testing 17 методов с math, prototyping production (Linear/Vercel/Notion/Stripe/Airbnb), DS production case studies (Spotify Encore/Polaris/Spectrum) | Snapshot |
| **10** | 2026-05-01 04:06 | [`mcp_for_design_2026.md`](mcp_for_design_2026.md) | 624 | **MCP для дизайна:** 5 категорий серверов (Figma/Penpot/Sketch/Adobe + DS MCPs Spotify Encore/Polaris/Carbon/Spectrum/shadcn/Storybook + Refero/Mobbin + Dovetail/axe/Chrome DevTools + Linear/Notion), workflow paths, setup commands, OWASP security, production кейсы Notion/Affirm/Spotify/Vercel | Snapshot |
| **11** | 2026-05-03 | [`baymard_institute_2026.md`](baymard_institute_2026.md) | 488 | **Baymard Institute deep-dive:** методология (Think-Aloud 4400+ sessions, 200K hours, 788 guidelines, 327 sites benchmarked), top findings 2025-2026 (cart abandonment 70.22%, checkout 64% mediocre, $260B recoverable, travel 1/11 decent), Premium products (UX-Query, UX-Ray 2.0 95% accuracy, Shopify App, Figma Plugin), pricing $129/мо, применение для travel/housing app, top-15 must-comply travel guidelines, vs NN/g/Smashing/Mobbin | Этой сессии |

**Итого: 5369 строк research-материала.**

## Карта по темам

### AI и автоматизация дизайна (4 файла)
- **#1** master research (4-слойная модель)
- **#2** Claude Design + Skills
- **#3** Figma AI suite
- **#4** Google Stitch
- **#7** Figma Write-to-Canvas (MCP write)
- **#10** MCP для дизайна (полный inventory)

### Универсальная карта инструментов (1 файл)
- **#8** ux_ui_tools_landscape — 11 слоёв, цены, статусы, travel/housing stack

### Production methodology + case studies (1 файл)
- **#9** production_workflow_deep_dive — education + testing + prototyping + DS case studies

### Pipeline support (для PLAN.md, 16 видео) (2 файла)
- **#5** video_understanding
- **#6** asr_landscape

### Foundation reference (e-commerce / travel / forms / search / filter)
- **#11** baymard_institute_2026 — единственный исследовательский reference для transactional UX

## Decision tree — какой файл открыть первым

```
User вопрос про инструменты, цены, что использовать
  → #8 ux_ui_tools_landscape_2026.md (карта 11 слоёв)

User вопрос про методологии, как реально работают, реальные кейсы
  → #9 production_workflow_deep_dive_2026.md

User вопрос про MCP, Cursor + Claude Code, Skills vs MCP
  → #10 mcp_for_design_2026.md
  + #7 figma_write_to_canvas_2026-03.md (Figma MCP детально)

User вопрос про AI ускорение работы дизайнера
  → #1 UI_UX_AI_TOOLS_2026_RESEARCH.md (master, 4-layer)
  + #2 claude_ecosystem.md
  + #3 figma_ai_suite.md
  + #4 google_stitch.md

User вопрос про PLAN.md видео-пайплайн
  → #5 video_understanding.md
  + #6 asr_landscape.md

User вопрос про checkout, forms, search, filter, sort, e-commerce, travel/booking
  → #11 baymard_institute_2026.md (788 guidelines + методология benchmarking)
```

## Правила работы с research/

1. **#1 — master doc, не редактировать без явного запроса** (правило CLAUDE.md)
2. **Snapshot character:** все файлы — datasets на момент создания. AI-инструменты меняются каждые 2-4 недели. **Re-verify через 2 месяца.**
3. **Cross-references:** при переименовании файла — `grep -r "old_name"` по всему проекту. Минимум 30+ мест ссылаются на research-файлы (`.claude/rules/`, roadmap/, docs_claude/, INDEX.md, CLAUDE.md, master plan files).
4. **Confidence markers:** на спорных утверждениях используются `<!-- CONFIDENCE: HIGH/MEDIUM/LOW -->` маркеры.

## Cross-references

- [`../roadmap/`](../roadmap/) — 56 файлов теории UX/UI (11 секций)
- [`../../01_plan/LEARNING_PATH.md`](../../01_plan/LEARNING_PATH.md) — 10-недельный план (использует research как input)
- [`../../01_plan/PLAN.md`](../../01_plan/PLAN.md) — пайплайн 16 видео (использует #5, #6 как support)
- [`../../INDEX.md`](../../INDEX.md) — master navigation
- [`../../CLAUDE.md`](../../CLAUDE.md) — правила работы

## Changelog

- **2026-05-01** — создан README.md как нумерованная карта 10 research-snapshots. Файлы физически НЕ переименованы (cross-refs защищены). Нумерация — только в этом индексе.
- **2026-05-03** — добавлен #11 `baymard_institute_2026.md` (488 строк) — deep-dive Baymard Institute (методология Think-Aloud at scale, 788 guidelines, top findings 2025-2026, Premium products UX-Query/UX-Ray 2.0, travel/housing application). Создан после анализа что Baymard был under-represented (7 mentions в 2 файлах) для проекта который сильно завязан на transactional UX. Decision tree обновлён.
