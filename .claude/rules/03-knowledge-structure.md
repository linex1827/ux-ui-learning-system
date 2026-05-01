# 03 — Структура знаний: что где лежит

## TL;DR

5 слоёв по workflow: корень (entry), `01_plan/` (план), `02_reference/` (справочники), `03_practice/` (работа), `04_pipeline/` (видео-данные), `05_portfolio/` (финал). Плюс `.claude/` (config) и `docs_claude/` (архив).

## 1. Полная карта репо

```
design/
├── README.md                           ← публичное лицо проекта
├── INDEX.md                            ← master navigation (эта точка входа)
├── CLAUDE.md                           ← guardrails для Claude (auto-load)
│
├── .claude/
│   ├── settings.local.json             permissions
│   ├── rules/                          6 rules-файлов (auto-load)
│   └── hooks/                          (empty — нет кода для хуков)
│
├── docs_claude/                        архив (не auto-load)
│   ├── README.md                       навигация по архиву
│   ├── project/architecture/           PROJECT_STRUCTURE, ROADMAP_INVENTORY
│   ├── project/business/               LEARNING_GOALS
│   ├── project/issues/                 (tech debt если появится)
│   ├── project/reports/                AI_DESIGN_STACK, REORG_PLAN
│   └── sessions/
│       ├── README.md                   journal index
│       └── 2026-04-20/                 session_001 (онбординг + reorg)
│
├── 01_plan/                            план работы
│   ├── LEARNING_PATH.md                10-недельный план (403 строки)
│   └── PLAN.md                         пайплайн 16 видео (467 строк)
│
├── 02_reference/                       справочники
│   ├── roadmap/                        56 файлов UX/UI теории
│   │   ├── README.md                   навигация + статусы
│   │   ├── 00_ROADMAP_OVERVIEW.md      мета-карта + seniority matrix
│   │   ├── 01_foundation/              5: роли, DT, laws, психология, gestalt
│   │   ├── 02_ux_research/             5: методы, интервью, personas, JM, usability
│   │   ├── 03_ux_design/               7: IA, flows, wire, patterns, forms, states, onboarding
│   │   ├── 04_ui_design/               6: typography, color, layout, hierarchy, icons, principles
│   │   ├── 05_design_systems/          5: atomic, tokens, components, docs, theming
│   │   ├── 06_accessibility/           4: WCAG, contrast, keyboard, inclusive
│   │   ├── 07_tools_stack/             6: stack, Figma, prototyping, research, handoff, motion
│   │   ├── 08_ai_era/                  4: workflow, prompts, Claude, DE future
│   │   ├── 09_workflow/                5: daily, agile, critique, stakeholders, handoff
│   │   ├── 10_specializations/         5: mobile, responsive, dashboards, SaaS, brand
│   │   └── 11_career/                  4: case study, portfolio, interview, ladder
│   └── research/                       6 snapshots apr 2026
│       ├── UI_UX_AI_TOOLS_2026_RESEARCH.md   1099 строк — master research
│       ├── asr_landscape.md                  217 — ASR модели (Whisper, GigaAM)
│       ├── claude_ecosystem.md               159 — Claude Skills, MCP, Design
│       ├── figma_ai_suite.md                 147 — Figma Make, AI features
│       ├── google_stitch.md                  126 — Stitch обзор
│       └── video_understanding.md            396 — методы анализа видео
│
├── 03_practice/                        еженедельные deliverable (пусто)
│   ├── week_01_02_visual_fundamentals/       3 экрана before/after
│   ├── week_03_04_typography_color/          3 landing варианта
│   ├── week_05_06_design_systems/            мини-DS
│   ├── week_07_08_ux_flow_ai/                5–7 экранов + a11y
│   └── week_09_10_capstone/                  capstone project
│
├── 04_pipeline/                        данные PLAN.md (пусто до запуска)
│   ├── scripts/                              01_fetch_metadata, 02_transcribe, 03_verify
│   ├── prompts/                              10_per_video_card, 11_cross_kb_extraction
│   ├── raw/                                  mp3 + srt + txt × 16
│   └── knowledge_base/                       CONCEPTS/OPINIONS/WORKFLOWS/PROMPTS/TOOLS
│
└── 05_portfolio/                       финальные case studies (пусто до week 10)
```

## 2. 56 файлов roadmap (inventory)

| Секция | Файлов | Строк (итого) | Главные темы |
|--------|--------|---------------|--------------|
| 01 Foundation | 5 | ~2100 | Роли, Design Thinking, Laws of UX, психология, Gestalt |
| 02 UX Research | 5 | ~2600 | Методы, интервью, personas/JTBD, journey, usability |
| 03 UX Design | 7 | ~4260 | IA, flows, wireframes, patterns, forms, edge states, onboarding |
| 04 UI Design | 6 | ~3200 | Typography, color, layout, hierarchy, icons, principles |
| 05 Design Systems | 5 | ~2700 | Atomic, tokens, components, docs, theming |
| 06 Accessibility | 4 | ~1800 | WCAG, contrast, keyboard/ARIA, inclusive |
| 07 Tools Stack | 6 | ~3000 | Stack by seniority, Figma, prototyping, research, handoff, motion |
| 08 AI Era | 4 | ~2200 | Augmented workflow, prompts, Claude ecosystem, DE future |
| 09 Workflow | 5 | ~2500 | Daily, agile, critique, stakeholders, handoff/QA |
| 10 Specializations | 5 | ~2300 | Mobile, responsive, dashboards, SaaS, brand |
| 11 Career | 4 | ~1800 | Case study, portfolio, interview, seniority ladder |
| **Total** | **56** | **~30400** | |

## 3. Master docs — что и зачем

### `01_plan/LEARNING_PATH.md` (403 строки)
10-недельный план. Ссылается на `02_reference/roadmap/` и `01_plan/PLAN.md` (видео по неделям).

### `01_plan/PLAN.md` (467 строк)
Пайплайн транскрипции 16 YouTube-видео. Данные живут в `04_pipeline/`.

### `02_reference/research/UI_UX_AI_TOOLS_2026_RESEARCH.md` (1099 строк)
Глобальный обзор AI-инструментов для UX/UI на apr 2026. База для остальных research snapshots.

## 4. Как читать карту

**Сценарий «учу тему X»:**
1. `02_reference/roadmap/README.md` → найди секцию
2. Читай файл (400–700 строк)
3. Cross-references в конце → связанные файлы
4. `01_plan/LEARNING_PATH.md` → когда эта тема по плану

**Сценарий «обновить факт про инструмент»:**
1. `02_reference/research/{tool}.md` → основной snapshot
2. `02_reference/roadmap/07_tools_stack/*` — упоминания
3. `02_reference/roadmap/08_ai_era/*` — если AI-инструмент
4. `grep -r "ToolName" 02_reference/ docs_claude/`

**Сценарий «неделя N LEARNING_PATH»:**
1. `01_plan/LEARNING_PATH.md` → неделя N
2. `01_plan/PLAN.md` → какие видео смотреть
3. `02_reference/roadmap/...` → какие главы читать
4. Deliverable → `03_practice/week_NN_*/`

## 5. Где что НЕ лежит

Проект намеренно НЕ содержит:
- Кода (knowledge base)
- Dependencies (package.json, requirements.txt)
- Видео/транскриптов (будут в `04_pipeline/raw/` после PLAN.md запуска)
- Готовых Figma-файлов (идут в `03_practice/` и `05_portfolio/`)
- Git (не инициализирован)

## 6. Обновление структуры

Если добавляется новый файл в roadmap:
1. Создать файл с правильным форматом (см. `02-content-conventions.md`)
2. Обновить `02_reference/roadmap/README.md` — секция «Структура»
3. Обновить `02_reference/roadmap/00_ROADMAP_OVERVIEW.md` — матрица если нужна
4. Добавить cross-references из 2+ sibling файлов

Если добавляется новая секция (NN_new_section/):
1. Создать папку + файлы
2. Обновить README, OVERVIEW, CLAUDE.md, `03-knowledge-structure.md` (этот файл), INDEX.md

## Cross-references
- `./01-project-purpose.md` — зачем эти слои
- `./02-content-conventions.md` — формат файлов
- `../../docs_claude/project/architecture/PROJECT_STRUCTURE.md` — расширенная версия
- `../../INDEX.md` — master navigation

## Changelog
- 2026-04-20 — создан при онбординге (Session 001)
- 2026-04-20 — **reorg:** структура перегруппирована по workflow (01_plan/02_reference/03_practice/04_pipeline/05_portfolio). Все paths обновлены.
- 2026-05-01 — добавлен `01_plan/study_system/` (operational layer над LEARNING_PATH, 7 файлов: README/START_HERE/METHODOLOGY/CONCEPTS_MAP/READING_ORDER/PROGRESS_TRACKER/PRACTICE_DRILLS). Добавлено `02_reference/research/README.md` (нумерованный индекс 10 research-файлов). Infrastructure для 03_practice/04_pipeline/05_portfolio (26 файлов: READMEs, templates, executable scripts) — Session 004.
