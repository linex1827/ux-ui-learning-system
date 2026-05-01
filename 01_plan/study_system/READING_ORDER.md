# READING_ORDER — оптимизированный порядок 66 файлов (roadmap + research)

> Не «01 → 02 → 03». Порядок построен на **DAG зависимостей** между концепциями + привязке к weekly deliverables LEARNING_PATH. Каждый файл: location, lines, время, что добавляет, prerequisites.

## TL;DR

- **56 roadmap файлов** + **10 research snapshot'ов** = 66 файлов, ~35,500 строк, **~7 часов чистого чтения** (3 строки/мин для русского плотного текста).
- Реальное время с конспектами Cornell + active recall = **~14 часов**, плюс practice 80% времени.
- Порядок: **week-driven**, не sequence-driven. Ты не читаешь roadmap отдельно — ты читаешь его **по мере необходимости для week N deliverable**.
- **3 категории файлов:** MUST-READ (must для week N) / RECOMMENDED (углубление) / REFERENCE (открываешь при специфической задаче).

---

## 1. Total статистика

| Источник | Файлы | Строки | Reading min |
|---|---|---|---|
| Roadmap | 56 | 30,700 | 394 |
| Research (master + 9) | 10 | 4,881 | 60 |
| Master plan (LEARNING_PATH + PLAN) | 2 | 870 | 12 |
| **Всего** | **68** | **36,451** | **466 мин = 7.8 ч** |

С Cornell конспектами (×2 time): **~14 часов чистого reading**.
С active recall + spaced repetition: **~20 часов** на 10 недель = **2 ч/нед reading** (остальное — practice).

---

## 2. Категории по приоритету для backend-dev'а

### MUST-READ (29 файлов, без них middle невозможен)

8 корневых концепций (Tier 1) + Visual craft (Tier 2) + UX базовый (Tier 3) + Tokens (Tier 4) + WCAG (Tier 5) + Figma mastery + AI workflow.

| # | File | Tier | Why MUST | Lines |
|---|------|------|----------|-------|
| 1 | `00_ROADMAP_OVERVIEW.md` | 0 | Orientation | 208 |
| 2 | `01_foundation/01_what_is_uxui_designer.md` | 1 | Roles + carrer path | 333 |
| 3 | `01_foundation/03_laws_of_ux.md` | 1 | Fitts/Jakob/Hick — основы | 399 |
| 4 | `01_foundation/04_user_psychology.md` | 1 | Cognitive load / Nielsen 10 / biases | 489 |
| 5 | `01_foundation/05_visual_perception_gestalt.md` | 1 | Gestalt + affordances + F-pattern | 454 |
| 6 | `04_ui_design/06_design_principles.md` | 2 | CRAP — must для week 1 | 318 |
| 7 | `04_ui_design/01_typography.md` | 2 | Foundation для visual | 396 |
| 8 | `04_ui_design/02_color_theory.md` | 2 | OKLCH + WCAG contrast | 338 |
| 9 | `04_ui_design/03_layout_grids_spacing.md` | 2 | 8px grid, breakpoints | 342 |
| 10 | `04_ui_design/04_visual_hierarchy.md` | 2 | Прямо корневой concept | 312 |
| 11 | `06_accessibility/01_wcag_principles.md` | 5 | POUR + 2.1 AA | 361 |
| 12 | `06_accessibility/02_contrast_typography_a11y.md` | 5 | 4.5:1 contrast practical | 317 |
| 13 | `03_ux_design/01_information_architecture.md` | 3 | До любого flow | 268 |
| 14 | `03_ux_design/02_user_flows.md` | 3 | State machine для UX | 302 |
| 15 | `03_ux_design/03_wireframing_prototyping.md` | 3 | Fidelity ladder | 361 |
| 16 | `03_ux_design/05_forms_inputs.md` | 3 | Booking flow = forms | 307 |
| 17 | `03_ux_design/06_empty_error_loading_states.md` | 3 | Backend mindset = твой edge | 318 |
| 18 | `05_design_systems/01_atomic_design.md` | 4 | Mental model для DS | 311 |
| 19 | `05_design_systems/02_design_tokens.md` | 4 | DTCG 2025.10 standard | 334 |
| 20 | `05_design_systems/03_component_architecture.md` | 4 | React-like thinking | 341 |
| 21 | `07_tools_stack/01_stack_by_seniority.md` | 7 | Карта инструментов | 261 |
| 22 | `07_tools_stack/02_figma_mastery.md` | 7 | Auto Layout + Variables + Components | 356 |
| 23 | `07_tools_stack/05_handoff_devmode_storybook.md` | 7 | Code Connect + MCP | 342 |
| 24 | `08_ai_era/01_ai_augmented_workflow.md` | 8 | Где AI работает / не работает | 382 |
| 25 | `08_ai_era/04_design_engineer_future.md` | 8 | **Crucial для backend-dev career** | 355 |
| 26 | `09_workflow/03_design_critique.md` | 9 | Receive critique без обиды | 339 |
| 27 | `09_workflow/05_dev_handoff_qa.md` | 9 | API contract = твой territory | 318 |
| 28 | `11_career/01_case_study_writing.md` | 11 | Capstone deliverable | 318 |
| 29 | `11_career/02_portfolio_structure.md` | 11 | Final week | 299 |

**Subtotal MUST-READ:** 29 файлов, ~9,810 строк, ~196 мин.

### RECOMMENDED (20 файлов, углубление middle-уровня)

| # | File | Tier | Why RECOMMENDED | Lines |
|---|------|------|-----------------|-------|
| 30 | `01_foundation/02_design_thinking_frameworks.md` | 1 | Double Diamond — applied | 357 |
| 31 | `02_ux_research/01_methods_overview.md` | 6 | Rohrer landscape | 444 |
| 32 | `02_ux_research/02_user_interviews.md` | 6 | Recruitment + guide | 624 |
| 33 | `02_ux_research/03_personas_jtbd.md` | 6 | JTBD framework | 482 |
| 34 | `02_ux_research/05_usability_testing.md` | 6 | Maze workflow | 281 |
| 35 | `03_ux_design/04_interaction_patterns.md` | 3 | Modal/drawer/tabs | 317 |
| 36 | `03_ux_design/07_onboarding_user_success.md` | 3 | Activation metric | 276 |
| 37 | `04_ui_design/05_iconography_imagery.md` | 2 | Icon systems | 280 |
| 38 | `05_design_systems/04_documentation_governance.md` | 4 | RFC для middle+ | 293 |
| 39 | `05_design_systems/05_theming_versioning.md` | 4 | Dark mode + SemVer | 342 |
| 40 | `06_accessibility/03_keyboard_screenreader_aria.md` | 5 | ARIA для middle+ | 333 |
| 41 | `07_tools_stack/03_prototyping_tools.md` | 7 | Framer/ProtoPie | 310 |
| 42 | `07_tools_stack/06_motion_rive_lottie.md` | 7 | Lottie от Airbnb | 315 |
| 43 | `08_ai_era/02_prompt_engineering_for_design.md` | 8 | CRTCEF prompts | 345 |
| 44 | `08_ai_era/03_claude_skills_ecosystem.md` | 8 | Skills + MCP | 337 |
| 45 | `09_workflow/01_daily_process.md` | 9 | Daily structure | 323 |
| 46 | `09_workflow/04_stakeholder_communication.md` | 9 | Defending decisions | 342 |
| 47 | `10_specializations/01_mobile_ios_material.md` | 10 | iOS HIG (если делаешь mobile) | 343 |
| 48 | `11_career/03_interview_prep.md` | 11 | Если ищешь работу | 357 |
| 49 | `11_career/04_seniority_career_path.md` | 11 | IC vs management fork | 325 |

**Subtotal RECOMMENDED:** 20 файлов, ~7,026 строк, ~140 мин.

### REFERENCE (17 файлов, открываешь при специфической задаче)

| # | File | Tier | When to read | Lines |
|---|------|------|--------------|-------|
| 50 | `02_ux_research/04_journey_mapping.md` | 6 | CJM workshop | 531 |
| 51 | `06_accessibility/04_inclusive_design.md` | 5 | Senior+ inclusive thinking | 281 |
| 52 | `07_tools_stack/04_research_tools.md` | 7 | Setup Dovetail/Maze | 358 |
| 53 | `09_workflow/02_agile_scrum_for_designers.md` | 9 | Если в agile-команде | 356 |
| 54 | `10_specializations/02_responsive_web.md` | 10 | Если делаешь web (не mobile) | 341 |
| 55 | `10_specializations/03_dashboards_data_viz.md` | 10 | Dashboards (не travel) | 322 |
| 56 | `10_specializations/04_saas_b2b.md` | 10 | B2B (не travel) | 363 |
| 57 | `10_specializations/05_branding_identity.md` | 10 | Branding deep | 308 |

**Subtotal REFERENCE:** 8 файлов roadmap, ~2,860 строк, ~57 мин.

---

## 3. Research files reading priority

Из 10 research-файлов 7 — must для AI workflow:

| # | File | Priority | Lines | When |
|---|------|----------|-------|------|
| 1 | `UI_UX_AI_TOOLS_2026_RESEARCH.md` | MUST | 1099 | Week 1 — общий обзор |
| 2 | `ux_ui_tools_landscape_2026.md` | MUST | 947 | Week 5+ — карта 11 слоёв инструментов |
| 3 | `production_workflow_deep_dive_2026.md` | MUST | 965 | Week 7-8 — методологии + кейсы |
| 4 | `figma_ai_suite.md` | MUST | 147 | Week 5 — Figma Make setup |
| 5 | `claude_ecosystem.md` | MUST | 159 | Week 7 — Claude Design + Skills |
| 6 | `mcp_for_design_2026.md` | RECOMMENDED | 624 | Week 8-9 — если интересно DE track |
| 7 | `figma_write_to_canvas_2026-03.md` | RECOMMENDED | 201 | Week 8 — Figma MCP детально |
| 8 | `google_stitch.md` | RECOMMENDED | 126 | Week 7 — Stitch ideation |
| 9 | `asr_landscape.md` | REFERENCE | 217 | Только если запускаешь PLAN.md |
| 10 | `video_understanding.md` | REFERENCE | 396 | Только если запускаешь PLAN.md |

---

## 4. Reading order по неделям LEARNING_PATH

### WEEK 0 (Onboarding, before week 1)

**Goal:** ориентация в проекте и системе.

```
Day 1-2: orientation
1. INDEX.md (root)                                          ~10 мин
2. 01_plan/LEARNING_PATH.md                                 ~25 мин
3. 02_reference/roadmap/README.md                            ~5 мин
4. 02_reference/roadmap/00_ROADMAP_OVERVIEW.md              ~10 мин
5. 02_reference/research/README.md                           ~5 мин
6. 01_plan/study_system/README.md (этот manifest)            ~5 мин
7. 01_plan/study_system/METHODOLOGY.md                      ~30 мин
8. 01_plan/study_system/CONCEPTS_MAP.md (overview)          ~15 мин
```

**Total Week 0:** ~105 мин = ~2 часа.

**Deliverable:** заполнен `START_HERE.md` (current week / day), создан журнал в `03_practice/journal/`.

---

### WEEK 1-2 — Visual Fundamentals

**Goal LEARNING_PATH:** перестать делать страшные интерфейсы.

**Reading priority order:**

```
WEEK 1:
1. 01_foundation/01_what_is_uxui_designer.md                 ~7 мин   [MUST]
   → понять, какую роль hunt'ишь (DE!)
2. 01_foundation/05_visual_perception_gestalt.md             ~9 мин   [MUST]
   → Gestalt + affordances + F-pattern
3. 04_ui_design/06_design_principles.md                      ~6 мин   [MUST]
   → CRAP (Robin Williams) — ключ к week 1
4. 04_ui_design/04_visual_hierarchy.md                       ~6 мин   [MUST]
   → 5 инструментов hierarchy

WEEK 2:
5. 01_foundation/03_laws_of_ux.md                            ~8 мин   [MUST]
   → Fitts/Jakob/Hick/Aesthetic-Usability
6. 01_foundation/04_user_psychology.md                       ~10 мин  [MUST]
   → Cognitive load + Nielsen 10 + biases
7. 04_ui_design/01_typography.md                             ~8 мин   [MUST]
   → modular scale + line-height
8. 04_ui_design/03_layout_grids_spacing.md                   ~7 мин   [MUST]
   → 8px grid + breakpoints
9. 06_accessibility/01_wcag_principles.md                    ~7 мин   [MUST]
   → POUR с week 1, не в конце

Параллельно: Refactoring UI ch 1-5 (~4 часа external book)
```

**Total reading week 1-2:** ~68 мин roadmap = **~2 ч**, plus Refactoring UI ~4 ч.
**Practice:** **8 часов** (ежедневный 60-мин drill + Mobbin daily).

---

### WEEK 3-4 — Typography, Color, Layout

**Goal LEARNING_PATH:** перестать делать банальный дизайн.

```
WEEK 3:
10. 04_ui_design/02_color_theory.md                          ~7 мин   [MUST]
    → OKLCH + palette structure
11. 06_accessibility/02_contrast_typography_a11y.md          ~6 мин   [MUST]
    → 4.5:1 practical
12. 04_ui_design/05_iconography_imagery.md                   ~6 мин   [REC]
    → icon systems (Lucide / Phosphor)

WEEK 4:
13. UI_UX_AI_TOOLS_2026_RESEARCH.md (selective)              ~25 мин  [MUST]
    → master research — 4-layer AI model
14. ux_ui_tools_landscape_2026.md (sections L0-L4)            ~15 мин  [MUST]
    → L0 inspiration + L2 canvas + L4 motion
15. 02_ux_research/01_methods_overview.md                    ~9 мин   [REC]
    → понять research как category — пока без deep

Параллельно: Refactoring UI ch 6-9 + Butterick's Practical Typography
```

**Total reading week 3-4:** ~68 мин = ~2 ч.

---

### WEEK 5-6 — Design Systems + Components

**Goal LEARNING_PATH:** перестать каждый раз изобретать кнопку.

```
WEEK 5:
16. 05_design_systems/01_atomic_design.md                    ~6 мин   [MUST]
    → Brad Frost methodology
17. 05_design_systems/02_design_tokens.md                    ~7 мин   [MUST]
    → primitive vs semantic vs component (DTCG 2025.10)
18. 07_tools_stack/02_figma_mastery.md                       ~7 мин   [MUST]
    → Auto Layout + Variables + Components + Slots
19. figma_ai_suite.md (research)                              ~10 мин  [MUST]
    → Figma Make setup
20. ux_ui_tools_landscape_2026.md (Слой L5 DS Infra)         ~10 мин  [MUST]

WEEK 6:
21. 05_design_systems/03_component_architecture.md           ~7 мин   [MUST]
    → props vs variants vs slots
22. 07_tools_stack/01_stack_by_seniority.md                  ~5 мин   [MUST]
    → твой текущий уровень + что добавлять
23. 05_design_systems/04_documentation_governance.md         ~6 мин   [REC]
    → RFC, для middle+
24. 05_design_systems/05_theming_versioning.md               ~7 мин   [REC]
    → dark mode preparation
25. production_workflow_deep_dive_2026.md (часть 4 DS)       ~20 мин  [MUST]
    → Spotify Encore + Polaris case studies
```

**Total week 5-6:** ~85 мин = ~2.5 ч.

---

### WEEK 7-8 — UX Flow + A11y + AI

**Goal LEARNING_PATH:** проектировать процесс, не экраны.

```
WEEK 7:
26. 03_ux_design/01_information_architecture.md              ~5 мин   [MUST]
    → IA before flows
27. 03_ux_design/02_user_flows.md                            ~6 мин   [MUST]
    → state machine для UX
28. 03_ux_design/03_wireframing_prototyping.md               ~7 мин   [MUST]
    → fidelity ladder
29. 03_ux_design/05_forms_inputs.md                          ~6 мин   [MUST]
    → booking flow = forms
30. 03_ux_design/06_empty_error_loading_states.md            ~6 мин   [MUST]
    → твой backend edge — используй
31. 02_ux_research/05_usability_testing.md                   ~6 мин   [REC]
    → Maze workflow для prototype testing
32. claude_ecosystem.md (research)                           ~10 мин  [MUST]
    → Claude Design preview
33. production_workflow_deep_dive_2026.md (часть 2 testing)  ~20 мин  [MUST]
    → 17 методов с math

WEEK 8:
34. 06_accessibility/03_keyboard_screenreader_aria.md        ~7 мин   [REC]
    → ARIA roles + focus management
35. 03_ux_design/04_interaction_patterns.md                  ~6 мин   [REC]
    → modal/drawer/tabs conventions
36. 03_ux_design/07_onboarding_user_success.md               ~5 мин   [REC]
    → onboarding для capstone
37. 08_ai_era/01_ai_augmented_workflow.md                    ~8 мин   [MUST]
    → 70/30 split, где AI работает
38. 08_ai_era/02_prompt_engineering_for_design.md            ~7 мин   [REC]
    → CRTCEF structure
39. 02_ux_research/02_user_interviews.md                     ~13 мин  [REC]
    → если будешь делать real research
40. mcp_for_design_2026.md (research, часть 1-3)             ~30 мин  [REC]
    → MCP context для design engineering
```

**Total week 7-8:** ~135 мин = ~4 ч.

---

### WEEK 9-10 — Capstone + Career

**Goal LEARNING_PATH:** ship middle-уровневый продукт.

```
WEEK 9:
41. 07_tools_stack/05_handoff_devmode_storybook.md           ~7 мин   [MUST]
    → Dev Mode + Code Connect + MCP
42. 09_workflow/03_design_critique.md                        ~7 мин   [MUST]
    → как принять feedback
43. 09_workflow/05_dev_handoff_qa.md                         ~6 мин   [MUST]
    → spec doc structure
44. 09_workflow/01_daily_process.md                          ~6 мин   [REC]
    → daily structure middle-designer
45. 09_workflow/04_stakeholder_communication.md              ~7 мин   [REC]
    → defending decisions
46. 08_ai_era/04_design_engineer_future.md                   ~7 мин   [MUST]
    → DE positioning для твоего CV
47. 07_tools_stack/03_prototyping_tools.md                   ~6 мин   [REC]
    → если planned ProtoPie/Framer
48. 07_tools_stack/06_motion_rive_lottie.md                  ~6 мин   [REC]
    → motion для capstone (Lottie от Airbnb)

WEEK 10:
49. 11_career/01_case_study_writing.md                       ~6 мин   [MUST]
    → ключевой artifact капстона
50. 11_career/02_portfolio_structure.md                      ~6 мин   [MUST]
    → платформы (read.cv, Notion, Framer)
51. 11_career/03_interview_prep.md                           ~7 мин   [REC]
    → если применяешься
52. 11_career/04_seniority_career_path.md                    ~6 мин   [REC]
    → IC vs management
53. 10_specializations/01_mobile_ios_material.md             ~7 мин   [REC]
    → если travel mobile-first (вероятно да)
54. 08_ai_era/03_claude_skills_ecosystem.md                  ~7 мин   [REC]
    → Skills + MCP для DE
55. 01_foundation/02_design_thinking_frameworks.md           ~7 мин   [REC]
    → Double Diamond — для case study language
```

**Total week 9-10:** ~91 мин = ~2.5 ч.

---

## 5. Cumulative reading time check

| Week | Roadmap mins | Research mins | Total mins | Hours |
|------|-------------|---------------|------------|-------|
| 0 (onboarding) | 25 | 10 | 80 | 1.3 |
| 1-2 | 68 | 0 | 68 | 1.1 |
| 3-4 | 28 | 40 | 68 | 1.1 |
| 5-6 | 38 | 30 | 68 | 1.1 |
| 7-8 | 60 | 75 | 135 | 2.3 |
| 9-10 | 91 | 0 | 91 | 1.5 |
| **Total** | **310** | **155** | **510 мин** | **~8.5 ч** |

С Cornell конспектами (×2): ~17 ч.
С active recall + spaced repetition: ~25 ч за 10 недель = **2.5 ч/нед reading**.

**Это укладывается в 10-12 ч/нед бюджет LEARNING_PATH** (остальное — practice + Mobbin + критика).

---

## 6. После 10 недель — что читать дальше

**Не прочитано (REFERENCE/optional):**
- `02_ux_research/04_journey_mapping.md` (CJM workshop — когда делаешь real research)
- `06_accessibility/04_inclusive_design.md` (senior+ thinking)
- `07_tools_stack/04_research_tools.md` (Dovetail setup)
- `09_workflow/02_agile_scrum_for_designers.md` (если в agile команде)
- `10_specializations/02-05` (responsive web / dashboards / B2B / branding — выбираешь по domain)
- `asr_landscape.md`, `video_understanding.md` (только если запускаешь PLAN.md pipeline)

**Continuing education (после week 10):**
- Перечитать Tier 1 файлы (foundation) с senior optic
- Углубиться в `05_design_systems/04-05` если будешь строить DS
- `08_ai_era/04` re-read для full DE positioning

---

## 7. Reading-day session protocol

Когда садишься читать roadmap-файл:

```
1. (1 мин) Open START_HERE.md → подтвердить, что этот файл планировался сегодня
2. (1 мин) Open CONCEPTS_MAP.md → найти концепцию + проверить prerequisites
3. (1 мин) Quick scan TL;DR файла + headers (overview before detail)
4. (15-25 мин) Read с Cornell notes (cue + notes columns)
5. (5 мин) Закрыть файл → написать summary 1-2 строки в Cornell
6. (5 мин) Записать 3 active recall questions в журнал
7. (1 мин) Update PROGRESS_TRACKER.md — отметить файл прочитанным
```

**Total: ~30 мин на файл (для 5-6 минутного чтения).**

Это медленно, но это и есть active learning. Pure passive reading в 5 мин = 0 retention.

---

## 8. Когда «нарушать» порядок

Этот порядок — рекомендованный, не священный. Можно отойти если:

- **Specific task** (e.g. редизайн dashboard) → открой `10_specializations/03_dashboards_data_viz.md` сейчас, даже если week 4
- **Stuck on concept** → открой prerequisite файл из CONCEPTS_MAP, даже если он позже по плану
- **Inspiration** → быстро прочитай `08_ai_era/04_design_engineer_future.md` для motivation, даже на week 1
- **Dive deep into AI tool** → research-файлы в `02_reference/research/` — open anytime по необходимости

**Не нарушай:**
- Tier 1 (foundation) до week 3 — без них всё мимо
- WCAG basics до week 3 — accessibility должна быть в DNA дизайна сразу
- Visual craft (Tier 2) до week 5 design systems

---

## Cross-references

- [`README.md`](README.md) — карта study system
- [`METHODOLOGY.md`](METHODOLOGY.md) — как читать (active recall, Cornell notes)
- [`CONCEPTS_MAP.md`](CONCEPTS_MAP.md) — DAG зависимостей
- [`PROGRESS_TRACKER.md`](PROGRESS_TRACKER.md) — где отмечать прогресс
- [`START_HERE.md`](START_HERE.md) — daily entry с current week
- [`../LEARNING_PATH.md`](../LEARNING_PATH.md) — master 10-week план

## Changelog

- **2026-05-01** — создан как оптимизированный reading order. 56 roadmap + 10 research файлов разбиты на MUST/RECOMMENDED/REFERENCE и привязаны к weeks LEARNING_PATH. Total reading ~8.5 ч чистого, ~25 ч с active recall = 2.5 ч/нед.
