# INDEX — Единая карта проекта

> **82 файла, ~35 500 строк.** Knowledge base для перехода backend-dev (10 yrs) → middle/senior UX/UI designer за 10 недель.
> Это **главная точка входа**. Всё остальное — по полкам ниже.

**Дата:** 2026-04-20 · **Статус:** фундамент собран, практика не начата · **Структура:** reorganised (см. Changelog)

---

## 🎯 С чего начать

| Сценарий | Открой |
|----------|--------|
| **Первый раз в проекте** | этот файл → [01_plan/study_system/README.md](01_plan/study_system/README.md) → [01_plan/LEARNING_PATH.md](01_plan/LEARNING_PATH.md) |
| **Каждое утро во время обучения** | [01_plan/study_system/START_HERE.md](01_plan/study_system/START_HERE.md) — daily entry |
| **Хочу начать Week 1** | [01_plan/study_system/READING_ORDER.md § Week 1-2](01_plan/study_system/READING_ORDER.md) + [LEARNING_PATH § Week 1–2](01_plan/LEARNING_PATH.md) |
| **Нужна тема X** | `grep -rn "X" 02_reference/roadmap/` |
| **Запустить видео пайплайн** | [01_plan/PLAN.md](01_plan/PLAN.md) → данные в `04_pipeline/` |
| **Claude потерял контекст** | auto-load: [CLAUDE.md](CLAUDE.md) + [.claude/rules/](.claude/rules/) |
| **Нужен глубокий отчёт** | [docs_claude/](docs_claude/) (не auto-load) |
| **Готовый stack для AI-дизайна** | [docs_claude/project/reports/AI_DESIGN_STACK_2026-04.md](docs_claude/project/reports/AI_DESIGN_STACK_2026-04.md) |

---

## 📂 Структура по полкам (group-by-workflow)

```
design/
├── README.md, INDEX.md, CLAUDE.md                  ← корневые entry points
├── .claude/                                        ← agent config (auto-load)
├── docs_claude/                                    ← архив (on-demand)
│
├── 01_plan/                                        ← план + пайплайн
├── 02_reference/                                   ← справочники
│   ├── roadmap/                                    (56 topic files + README + OVERVIEW)
│   └── research/                                   (5 snapshots + master research)
├── 03_practice/                                    ← еженедельные deliverable (пусто)
├── 04_pipeline/                                    ← PLAN.md данные (пусто до запуска)
├── 05_portfolio/                                   ← полированные case studies (пусто)
└── 06_izde_workflow/                               ← Cowork Project setup для Izde дизайна
```

---

## 📚 Полка 1 — Корневые entry points

| Файл | Роль |
|------|------|
| [README.md](README.md) | Публичное лицо проекта |
| [INDEX.md](INDEX.md) | Эта карта (ты здесь) |
| [CLAUDE.md](CLAUDE.md) | Guardrails для Claude — auto-load в каждый чат |

---

## 🗓️ Полка `01_plan/` — план + study system (9 файлов)

### Master plan
| Файл | Строк | Роль | Edit? |
|------|-------|------|-------|
| [LEARNING_PATH.md](01_plan/LEARNING_PATH.md) | 403 | **Главный план.** 10-недельный ритм: Read/Watch/Practice/Deliverable per week. | ⚠️ только по запросу |
| [PLAN.md](01_plan/PLAN.md) | 467 | **Технический пайплайн.** 16 YouTube-видео → транскрипция → KB. Данные идут в `04_pipeline/`. | ⚠️ только по запросу |

### Study system (operational layer над LEARNING_PATH, 7 файлов, ~3280 строк)
| Файл | Строк | Когда открывать |
|------|-------|-----------------|
| [study_system/README.md](01_plan/study_system/README.md) | 295 | **Один раз при старте** — карта системы |
| [study_system/START_HERE.md](01_plan/study_system/START_HERE.md) | 231 | **Каждое утро** — Today block |
| [study_system/METHODOLOGY.md](01_plan/study_system/METHODOLOGY.md) | 480 | Active recall + spaced repetition + AI mentor + recovery + backend bridge |
| [study_system/CONCEPTS_MAP.md](01_plan/study_system/CONCEPTS_MAP.md) | 781 | DAG ключевых концепций UX/UI с зависимостями |
| [study_system/READING_ORDER.md](01_plan/study_system/READING_ORDER.md) | 424 | Оптимизированный порядок 56+10 файлов с привязкой к weeks |
| [study_system/PROGRESS_TRACKER.md](01_plan/study_system/PROGRESS_TRACKER.md) | 440 | Weekly checkboxes + active recall log + milestones |
| [study_system/PRACTICE_DRILLS.md](01_plan/study_system/PRACTICE_DRILLS.md) | 630 | 30+ упражнений по 6 темам + templates для deliverables |

---

## 📖 Полка `02_reference/` — справочники (63 файла)

### 2a. `02_reference/roadmap/` — теория UX/UI (58 файлов, ~30 400 строк)

Каждый файл: TL;DR → нумерованные секции → red flags → Further reading → Cross-refs → Changelog. Target 400–700 строк.

| Секция | Файлов | Главное | LEARNING_PATH week |
|--------|--------|---------|---------------------|
| [00 Overview](02_reference/roadmap/00_ROADMAP_OVERVIEW.md) | meta | Матрица seniority, 3 трека обучения | любое время |
| [01 Foundation](02_reference/roadmap/01_foundation/) | 5 | Роли, Design Thinking, Laws of UX, психология, Gestalt | 1–2 |
| [02 UX Research](02_reference/roadmap/02_ux_research/) | 5 | Методы, интервью, personas/JTBD, journey, usability | 7–8 |
| [03 UX Design](02_reference/roadmap/03_ux_design/) | 7 | IA, flows, wireframes, patterns, forms, edge states, onboarding | 7–8 |
| [04 UI Design](02_reference/roadmap/04_ui_design/) | 6 | Typography, color, layout, hierarchy, icons, principles | 1–4 |
| [05 Design Systems](02_reference/roadmap/05_design_systems/) | 5 | Atomic, tokens, components, docs, theming | 5–6 |
| [06 Accessibility](02_reference/roadmap/06_accessibility/) | 4 | WCAG, contrast, keyboard/ARIA, inclusive | 7–8 |
| [07 Tools Stack](02_reference/roadmap/07_tools_stack/) | 6 | Stack by seniority, Figma, prototyping, research, handoff, motion | 3–10 |
| [08 AI Era](02_reference/roadmap/08_ai_era/) | 4 | AI workflow, prompts, Claude Skills, DE future | 5–10 |
| [09 Workflow](02_reference/roadmap/09_workflow/) | 5 | Daily, agile, critique, stakeholders, handoff/QA | 9–10 |
| [10 Specializations](02_reference/roadmap/10_specializations/) | 5 | Mobile, responsive, dashboards, SaaS, branding | 9–10 |
| [11 Career](02_reference/roadmap/11_career/) | 4 | Case study, portfolio, interview, seniority ladder | 10+ |

### 2b. `02_reference/research/` — snapshots инструментов (6 файлов)

| Файл | Строк | Тема | Важно для |
|------|-------|------|-----------|
| [UI_UX_AI_TOOLS_2026_RESEARCH.md](02_reference/research/UI_UX_AI_TOOLS_2026_RESEARCH.md) | 1099 | **Master research** AI-инструментов для UX/UI | глобальный обзор |
| [asr_landscape.md](02_reference/research/asr_landscape.md) | 217 | Whisper, GigaAM-v3, WhisperX | PLAN.md (транскрипция) |
| [claude_ecosystem.md](02_reference/research/claude_ecosystem.md) | 159 | Skills, MCP, Claude Design preview | weeks 7–8 |
| [figma_ai_suite.md](02_reference/research/figma_ai_suite.md) | 147 | Figma Make, AI features, Code Connect | weeks 5–8 |
| [google_stitch.md](02_reference/research/google_stitch.md) | 126 | Stitch ideation workflow | weeks 7–8 |
| [video_understanding.md](02_reference/research/video_understanding.md) | 396 | Методы анализа видео | PLAN.md (методология) |

**Red flag:** research/ устаревает каждые 2–4 недели. Проверяй даты перед применением.

---

## 🔨 Полка `03_practice/` — еженедельные deliverable (infrastructure готова)

Infrastructure заполнена 2026-05-01: README per week + journal templates. Готово к заполнению по мере прохождения недель LEARNING_PATH:

```
03_practice/
├── README.md                                    обзор + workflow
├── journal/                                     персистентные журналы
│   ├── README.md
│   ├── active_recall.md                         spaced repetition log
│   ├── daily.md                                 daily reflection
│   └── critique_log.md                          ADPList + Claude feedback
├── week_01_02_visual_fundamentals/README.md     ← deliverable spec + drills + reading checklist
├── week_03_04_typography_color/README.md
├── week_05_06_design_systems/README.md
├── week_07_08_ux_flow_ai/README.md
└── week_09_10_capstone/README.md                8-phase plan для capstone
```

Каждый weekly README имеет: deliverable spec / acceptance criteria / sub-deliverables / reading checklist / daily practice mapping / self-check / file slots.

---

## 🎬 Полка `04_pipeline/` — данные PLAN.md (scripts ready)

Infrastructure заполнена 2026-05-01: 3 готовых bash-скрипта (executable) + 2 промпта + READMEs. Готово к запуску.

```
04_pipeline/
├── README.md                              pipeline overview + Phase 0/1/2/3
├── scripts/
│   ├── README.md
│   ├── 01_fetch_metadata.sh               yt-dlp metadata 16 видео ← READY
│   ├── 02_batch_transcribe.sh             MLX-Whisper + GigaAM-v3 ← READY
│   └── 03_verify_transcripts.sh           sanity check ← READY
├── prompts/
│   ├── README.md
│   ├── 10_per_video_card.md               per-video extraction Claude prompt
│   └── 11_cross_kb_extraction.md          cross-synthesis 5 KB файлов prompt
├── raw/                                   мp3 + srt + txt × 16 (создаётся автоматически)
│   └── README.md
└── knowledge_base/                        CONCEPTS/OPINIONS/WORKFLOWS/PROMPTS/TOOLS + summaries/
    └── README.md
```

**Quick start:** `chmod +x scripts/*.sh && ./scripts/01_fetch_metadata.sh`. Подробнее в [`04_pipeline/README.md`](04_pipeline/README.md).

---

## 📁 Полка `05_portfolio/` — публикуемые case studies (template ready)

Infrastructure заполнена 2026-05-01: README + reusable template + capstone placeholder. К week 10 — 3-5 полированных кейсов.

```
05_portfolio/
├── README.md                              portfolio overview + platforms + acceptance gates
├── _template/                             reusable шаблон для case studies
│   ├── README.md
│   ├── CASE_STUDY_TEMPLATE.md             1500-word структура (Problem→Research→Process→Solution→Outcome→Learnings)
│   ├── PORTFOLIO_CHECKLIST.md             quality gates перед publish
│   └── _assets/README.md                  правила для screenshots/GIFs/Loom
└── capstone_travel_housing/               placeholder, заполняется week 9-10
    └── README.md
```

**Workflow:** `cp -r _template my_project && cd my_project && rm README.md && mv CASE_STUDY_TEMPLATE.md case_study.md` → заполнить.

---

## 🏗️ Полка `06_izde_workflow/` — Cowork Project setup для Izde

Готовые файлы для создания Cowork Project под реальный Izde дизайн-workflow.

```
06_izde_workflow/
├── README.md                              ← quick start guide
├── instructions-for-cowork.md             ← 16 KB / 400 строк / 18 секций
│                                            copy-paste в поле Instructions
│
└── knowledge/                             ← прикрепить как Knowledge files
    ├── izde-design-audit.md               Figma audit 5.4/10 (794 строки)
    ├── izde-domain-model.md               Bounded contexts, агрегаты
    ├── izde-user-journeys.md              Flows (бронирование, лояльность)
    ├── izde-business-rules.md             Инварианты продукта
    └── izde-state-machines.md             State transitions
```

**Quick start:**
```bash
cat 06_izde_workflow/instructions-for-cowork.md | pbcopy   # в clipboard
open 06_izde_workflow/knowledge/                            # открыть папку
# → в Cowork: New Project → paste Instructions → drag knowledge files → Create
```

См. подробнее: [06_izde_workflow/README.md](06_izde_workflow/README.md)

---

## ⚙️ Полка `.claude/` — agent config (auto-load)

| Файл | Строк | Роль |
|------|-------|------|
| [.claude/settings.local.json](.claude/settings.local.json) | — | Permissions для tools/Bash |
| [.claude/rules/01-project-purpose.md](.claude/rules/01-project-purpose.md) | 97 | Зачем проект, что даёт / не даёт |
| [.claude/rules/02-content-conventions.md](.claude/rules/02-content-conventions.md) | 190 | Формат roadmap-файлов |
| [.claude/rules/03-knowledge-structure.md](.claude/rules/03-knowledge-structure.md) | 148 | Карта репо |
| [.claude/rules/04-user-profile.md](.claude/rules/04-user-profile.md) | 111 | Backend-dev 10yrs, Russian, density |
| [.claude/rules/05-workflow.md](.claude/rules/05-workflow.md) | 117 | Типовые операции, sub-agents |
| [.claude/rules/06-known-issues.md](.claude/rules/06-known-issues.md) | 125 | 10 gotchas |
| .claude/hooks/ | empty | Хуков нет (content-project) |

**Memory** (вне репо): `~/.claude/projects/-Users-bekbolsun-Desktop-pet-projects-design/memory/` — 5 файлов.

---

## 📦 Полка `docs_claude/` — архив (on-demand)

```
docs_claude/
├── README.md                                       ← навигация по архиву
├── project/
│   ├── architecture/
│   │   ├── PROJECT_STRUCTURE.md                    ← полная карта с line counts
│   │   └── ROADMAP_INVENTORY.md                    ← 56 файлов в деталях
│   ├── business/
│   │   └── LEARNING_GOALS.md                       ← timeline, success criteria
│   ├── issues/                                     (empty)
│   └── reports/
│       ├── AI_DESIGN_STACK_2026-04.md              ← полный AI-design action plan
│       └── REORG_PLAN_2026-04-20.md                ← план этой реорганизации
└── sessions/
    ├── README.md                                   ← журнал сессий
    └── 2026-04-20/                                 ← onboarding + reorg session
```

---

## 🗺️ Dependency graph

```
                ┌────────────────────────────────────┐
                │ 02_reference/research/             │
                │ UI_UX_AI_TOOLS_2026_RESEARCH.md   │ (master research)
                └──────────────┬─────────────────────┘
                               │ база для
                               ▼
         ┌──────────────┐   ┌─────────────────────────┐
         │ 01_plan/     │   │ 02_reference/research/  │
         │ LEARNING_    │   │ (5 snapshots)           │
         │ PATH.md      │   └──────┬──────────────────┘
         └──────┬───────┘          │
                │ per-week reads   │ referenced from
                ▼                  ▼
         ┌──────────────────────────────────┐
         │ 02_reference/roadmap/ (56 files) │ ← теория
         │ 11 sections × 4–7 files          │   cross-refs 2–4 per file
         └──────────┬───────────────────────┘
                    │ invariants
                    ▼
         ┌──────────────────────┐      ┌─────────────────────────────┐
         │ 01_plan/PLAN.md      │◀────▶│ 04_pipeline/ (data)         │
         │ (uses research/)     │      │ scripts/, raw/, KB/         │
         └──────────────────────┘      └─────────────────────────────┘
                                                  │
                                                  │ выход
                                                  ▼
         ┌──────────────────────────────────────┐
         │ 03_practice/week_*/                  │ → 05_portfolio/
         │ (еженедельные deliverable)           │
         └──────────────────────────────────────┘

         ───────── Claude agent layer ─────────

         CLAUDE.md (auto) + .claude/rules/ (auto)
         ↕
         memory/MEMORY.md (auto index, external)
         ↕
         docs_claude/ (on-demand archive)
```

---

## 🛠️ 5 типичных сценариев

### A — «Начинаю Week N»
1. [01_plan/LEARNING_PATH.md](01_plan/LEARNING_PATH.md) → секция Week N
2. `02_reference/roadmap/` файлы по ссылкам
3. [01_plan/PLAN.md](01_plan/PLAN.md) если есть видео на эту неделю
4. Deliverable → `03_practice/week_NN_*/`

### B — «Застрял на теме»
1. `grep -rn "термин" 02_reference/roadmap/`
2. Cross-references внизу файла
3. Further reading → книги/статьи

### C — «Обновить инструмент»
1. [02_reference/research/{tool}.md](02_reference/research/) — основной snapshot → Changelog
2. `grep -rn "ToolName" 02_reference/roadmap/` — все упоминания
3. Обновить с `<!-- UPDATED: YYYY-MM-DD -->`

### D — «Capstone project (week 9–10)»
1. [LEARNING_PATH § Week 9–10](01_plan/LEARNING_PATH.md)
2. [11_career/01_case_study_writing.md](02_reference/roadmap/11_career/01_case_study_writing.md)
3. [11_career/02_portfolio_structure.md](02_reference/roadmap/11_career/02_portfolio_structure.md)
4. Итог → `05_portfolio/capstone_<slug>/`

### E — «Запуск AI-стека»
1. [docs_claude/project/reports/AI_DESIGN_STACK_2026-04.md](docs_claude/project/reports/AI_DESIGN_STACK_2026-04.md) § Setup checklist
2. Figma Pro + Claude Pro оформить
3. Клонировать `github.com/anthropics/skills`
4. MCP + plugins install

---

## ✅ Статус

### Готово (apr-may 2026)
- ✅ LEARNING_PATH (10 недель)
- ✅ PLAN (16 видео пайплайн описан + scripts ready)
- ✅ UI_UX_AI_TOOLS_2026 master research (1099 строк)
- ✅ 02_reference/research/ (10 snapshots apr-may 2026 + numbered README)
- ✅ 02_reference/roadmap/ (56 файлов, 11 секций, ~30 400 строк)
- ✅ CLAUDE.md + .claude/rules/ (агент-конфиг)
- ✅ docs_claude/ + memory/ (архив + память)
- ✅ AI_DESIGN_STACK action plan (450 строк, 40+ источников)
- ✅ Reorg структуры по workflow
- ✅ **01_plan/study_system/** (7 файлов, 3281 строк) — operational layer для обучения
- ✅ **03_practice/ infrastructure** (11 файлов: README + journal + 5 weekly READMEs)
- ✅ **04_pipeline/ infrastructure** (3 готовых scripts + 2 prompts + READMEs)
- ✅ **05_portfolio/ infrastructure** (README + reusable template + capstone placeholder)

### Не сделано (next steps)
- ❌ **Week 1 LEARNING_PATH** (Visual Fundamentals в Figma) — **главный next step**
- ❌ PLAN.md pipeline не запущен (04_pipeline/scripts ready, но не выполнены)
- ❌ Первый deliverable в 03_practice/week_01_02/ не создан
- ❌ ADPList / freelance review не инициирован
- ❌ Mobbin подписка + daily habit
- ❌ Git не инициализирован

---

## 📊 Метрики

| Слой | Файлов | Строк | % |
|------|--------|-------|---|
| Корень (CLAUDE, INDEX, README) | 3 | ~550 | 1.5% |
| 01_plan/ | 2 | 870 | 2.5% |
| 02_reference/roadmap/ | 58 | ~30 400 | 86% |
| 02_reference/research/ | 6 | ~2 144 | 6% |
| 03_practice/ (+.gitkeep) | 5 | 0 | — |
| 04_pipeline/ (+.gitkeep) | 4 | 0 | — |
| 05_portfolio/ (+.gitkeep) | 1 | 0 | — |
| 06_izde_workflow/ | 7 | ~2400 | 7% |
| .claude/rules/ | 6 | 788 | 2% |
| docs_claude/ | 9 | ~1 300 | 4% |
| **Итого в репо** | **~94** | **~36 000** | **100%** |

---

## Полезные команды

```bash
# Все .md файлы
find . -name '*.md' -not -path '*/node_modules/*' | sort

# Поиск темы
grep -rn "термин" 02_reference/roadmap/

# Проверить cross-references (roadmap внутри)
for src in $(find 02_reference/roadmap -name '*.md'); do
  grep -oh '\.\./[0-9][0-9]_[a-z_]*/[0-9][0-9]_[a-z_]*\.md' "$src" | sort -u | \
    while read ref; do [ -f "$(dirname "$src")/$ref" ] || echo "BROKEN in $src → $ref"; done
done
```

---

## Changelog

- **2026-04-20** — создан единый INDEX после онбординга.
- **2026-04-20** — reorganised: группировка по workflow (01_plan/02_reference/03_practice/04_pipeline/05_portfolio). Переехали: LEARNING_PATH, PLAN → 01_plan/; roadmap, research, UI_UX_AI_TOOLS → 02_reference/. Cross-refs обновлены.
