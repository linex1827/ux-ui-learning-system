# PROJECT_STRUCTURE — полная карта репо

**As of:** 2026-04-20 (Session 002 — после reorg)

## 1. Top-level

```
/Users/bekbolsun/Desktop/pet-projects/design/
├── README.md                                   public face проекта
├── INDEX.md                                    master navigation
├── CLAUDE.md                                   guardrails для Claude (auto-load)
│
├── .claude/
│   ├── settings.local.json                     permissions
│   ├── rules/                                  6 rules-файлов (auto-load)
│   └── hooks/                                  (empty — content project)
│
├── docs_claude/                                архив (не auto-load)
│   ├── README.md
│   ├── project/architecture/ business/ issues/ reports/
│   └── sessions/2026-04-20/
│
├── 01_plan/                                    2 файла — master plan docs
│   ├── LEARNING_PATH.md                        403 lines
│   └── PLAN.md                                 467 lines (updated: paths to 04_pipeline/)
│
├── 02_reference/                               справочники
│   ├── roadmap/                                58 files (56 topic + README + OVERVIEW)
│   └── research/                               6 files (5 snapshots + UI_UX_AI_TOOLS master)
│
├── 03_practice/                                еженедельные deliverable (пусто)
│   └── week_01_02_visual_fundamentals/ ... week_09_10_capstone/ (5 папок)
│
├── 04_pipeline/                                PLAN.md data (пусто до запуска)
│   └── scripts/ prompts/ raw/ knowledge_base/
│
└── 05_portfolio/                               финальные case studies (пусто)
```

**Git:** НЕ инициализирован.
**Packages/deps:** none.
**Tests/CI:** n/a.

## 2. `02_reference/research/` — 6 файлов

| File | Lines | Topic |
|------|-------|-------|
| `UI_UX_AI_TOOLS_2026_RESEARCH.md` | 1099 | **Master research** AI-инструментов для UX/UI |
| `asr_landscape.md` | 217 | Whisper large-v3-turbo, GigaAM-v3, WhisperX |
| `claude_ecosystem.md` | 159 | Claude Skills, MCP, Claude Design preview |
| `figma_ai_suite.md` | 147 | Figma Make (Pro $16/mo), AI features, Code Connect |
| `google_stitch.md` | 126 | Stitch (free), ideation workflow |
| `video_understanding.md` | 396 | Методы анализа видео |

## 3. `02_reference/roadmap/` — полное содержание (56 + 2 meta)

### 01_foundation/ (5)
- 01_what_is_uxui_designer.md / 02_design_thinking_frameworks.md / 03_laws_of_ux.md / 04_user_psychology.md / 05_visual_perception_gestalt.md

### 02_ux_research/ (5)
- 01_methods_overview.md / 02_user_interviews.md / 03_personas_jtbd.md / 04_journey_mapping.md / 05_usability_testing.md

### 03_ux_design/ (7)
- 01_information_architecture.md / 02_user_flows.md / 03_wireframing_prototyping.md / 04_interaction_patterns.md / 05_forms_inputs.md / 06_empty_error_loading_states.md / 07_onboarding_user_success.md

### 04_ui_design/ (6)
- 01_typography.md / 02_color_theory.md / 03_layout_grids_spacing.md / 04_visual_hierarchy.md / 05_iconography_imagery.md / 06_design_principles.md

### 05_design_systems/ (5)
- 01_atomic_design.md / 02_design_tokens.md / 03_component_architecture.md / 04_documentation_governance.md / 05_theming_versioning.md

### 06_accessibility/ (4)
- 01_wcag_principles.md / 02_contrast_typography_a11y.md / 03_keyboard_screenreader_aria.md / 04_inclusive_design.md

### 07_tools_stack/ (6)
- 01_stack_by_seniority.md (reference для стиля) / 02_figma_mastery.md / 03_prototyping_tools.md / 04_research_tools.md / 05_handoff_devmode_storybook.md / 06_motion_rive_lottie.md

### 08_ai_era/ (4)
- 01_ai_augmented_workflow.md / 02_prompt_engineering_for_design.md / 03_claude_skills_ecosystem.md / 04_design_engineer_future.md

### 09_workflow/ (5)
- 01_daily_process.md / 02_agile_scrum_for_designers.md / 03_design_critique.md / 04_stakeholder_communication.md / 05_dev_handoff_qa.md

### 10_specializations/ (5)
- 01_mobile_ios_material.md / 02_responsive_web.md / 03_dashboards_data_viz.md / 04_saas_b2b.md / 05_branding_identity.md

### 11_career/ (4)
- 01_case_study_writing.md / 02_portfolio_structure.md / 03_interview_prep.md / 04_seniority_career_path.md

## 4. `03_practice/` — структура по неделям (пусто)

```
03_practice/
├── week_01_02_visual_fundamentals/       3 экрана before/after redesign
├── week_03_04_typography_color/          3 landing варианта
├── week_05_06_design_systems/            мини-DS + проект на ней
├── week_07_08_ux_flow_ai/                5–7 экранов + a11y + Figma Make версия
└── week_09_10_capstone/                  capstone: Figma + prototype + case study
```

Каждая папка имеет `.gitkeep` чтобы была видна в файловом листинге.

## 5. `04_pipeline/` — PLAN.md data (пусто до запуска)

```
04_pipeline/
├── scripts/                              01_fetch_metadata, 02_batch_transcribe, 03_verify
├── prompts/                              10_per_video_card, 11_cross_kb_extraction
├── raw/                                  mp3+srt+txt × 16 (gitignore при git init)
└── knowledge_base/                       CONCEPTS/OPINIONS/WORKFLOWS/PROMPTS/TOOLS + summaries
```

## 6. `05_portfolio/` — финальные case studies (пусто до week 10)

Заполняется с неделе 10 по capstone:
- 3–5 полированных case studies
- Каждый case: подпапка с README (1500-word case study), screenshots, links to Figma

## 7. Dependency graph (между документами)

```
01_plan/LEARNING_PATH.md ──────ссылается──→ 02_reference/roadmap/* (weekly reading)
01_plan/LEARNING_PATH.md ──────ссылается──→ 01_plan/PLAN.md (video IDs per week)
01_plan/LEARNING_PATH.md ──────ссылается──→ 02_reference/research/* (tools list)

01_plan/PLAN.md ──────────────ссылается──→ 02_reference/research/asr_landscape.md (stack B)
01_plan/PLAN.md ──────────────ссылается──→ 02_reference/research/video_understanding.md
01_plan/PLAN.md ──────────────output──────→ 04_pipeline/ (data)

02_reference/research/UI_UX_AI_TOOLS_2026_RESEARCH.md ─база для→ research/* (5 snapshots)

02_reference/roadmap/*/*.md ──cross-ref──→ 02_reference/roadmap/*/*.md (2–4 refs/file)
02_reference/roadmap/07_tools_stack/* ─ссылается──→ 02_reference/research/*
02_reference/roadmap/08_ai_era/* ──────ссылается──→ 02_reference/research/claude_ecosystem.md

CLAUDE.md ──distills──→ .claude/rules/*
.claude/rules/* ──distills──→ docs_claude/archive + 01_plan/ + 02_reference/
```

## 8. Entry points

**Новый разговор** начинает с:
1. `CLAUDE.md` (auto)
2. `.claude/rules/*` (auto)
3. `memory/MEMORY.md` → pointers на остальные memory (auto)

**Deep dive** по запросу:
- `docs_claude/sessions/README.md` → journal
- `INDEX.md` → master navigation
- `docs_claude/project/architecture/PROJECT_STRUCTURE.md` → этот файл
- `02_reference/roadmap/README.md` → структура reference
- `docs_claude/project/reports/AI_DESIGN_STACK_2026-04.md` → AI-design action plan

## 9. Conventions summary

- Russian only (кроме URL/кода/терминов в скобках)
- Markdown + ASCII diagrams
- 400–700 lines per roadmap file
- Changelog-секция обязательна
- Cross-references 2–4 per file
- Нумерованные top-level папки (01/02/03/04/05) = workflow order

## Changelog
- 2026-04-20 — создан при онбординге (Session 001)
- 2026-04-20 — **reorg** (Session 002): структура перегруппирована по workflow. LEARNING_PATH, PLAN → `01_plan/`. roadmap, research, UI_UX_AI_TOOLS → `02_reference/`. Добавлены `03_practice/`, `04_pipeline/`, `05_portfolio/`.
