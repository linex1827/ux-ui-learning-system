# UX/UI Design Roadmap — полная база знаний

> Карта знаний backend-dev'а → уверенного middle/senior UI/UX дизайнера. Организована по секциям от фундамента к advanced.
> Используется вместе с [LEARNING_PATH.md](../../01_plan/LEARNING_PATH.md) (10-недельный план) и [PLAN.md](../../01_plan/PLAN.md) (обработка 16 видео).

---

## 0. Как пользоваться

Три сценария чтения:

**Сценарий 1 — последовательный (первое прохождение, 2–3 недели чтения).**
01 → 02 → 03 → 04 → 05 → 06 → 07 → 08 → 09 → 10 → 11.
Хорошо для тех, кто начинает с нуля и хочет картину целиком.

**Сценарий 2 — по LEARNING_PATH (по мере надобности).**
Каждая неделя LEARNING_PATH ссылается на конкретные файлы здесь.
Открываешь только нужное в нужный момент.

**Сценарий 3 — справочник (когда застрял на задаче).**
Через Grep по `design/roadmap/` — находишь нужный файл.

---

## 1. Структура

```
roadmap/
├── README.md                                (этот файл)
├── 00_ROADMAP_OVERVIEW.md                   (мета-карта по seniority)
│
├── 01_foundation/                           Что такое дизайн вообще
│   ├── 01_what_is_uxui_designer.md         Роли: UX/UI/Product/Design engineer
│   ├── 02_design_thinking_frameworks.md    Double Diamond, Stanford d.school
│   ├── 03_laws_of_ux.md                    Fitts, Hick, Jakob, Miller, Aesthetic-Usability
│   ├── 04_user_psychology.md               Cognitive load, mental models, heuristics
│   └── 05_visual_perception_gestalt.md     Gestalt, affordances, F-pattern, Z-pattern
│
├── 02_ux_research/                          Как понять пользователя
│   ├── 01_methods_overview.md              Quant vs qual, когда что
│   ├── 02_user_interviews.md               Структура, вопросы, анти-паттерны
│   ├── 03_personas_jtbd.md                 Personas, Jobs-to-be-Done, proto-personas
│   ├── 04_journey_mapping.md               CJM, service blueprints, touchpoints
│   └── 05_usability_testing.md             Moderated/unmoderated, guerrilla, Maze
│
├── 03_ux_design/                            Как спроектировать процесс
│   ├── 01_information_architecture.md     Sitemap, card sorting, tree testing
│   ├── 02_user_flows.md                    Flow diagrams, decision trees
│   ├── 03_wireframing_prototyping.md       Fidelity levels, wire→hi-fi
│   ├── 04_interaction_patterns.md          Common UI patterns, microinteractions
│   ├── 05_forms_inputs.md                  Form design, validation, inline help
│   ├── 06_empty_error_loading_states.md   Edge cases, skeleton, recovery
│   └── 07_onboarding_user_success.md       First-run, progressive disclosure
│
├── 04_ui_design/                            Как сделать красиво
│   ├── 01_typography.md                    Scales, pairings, vertical rhythm
│   ├── 02_color_theory.md                  Palettes, semantic, contrast
│   ├── 03_layout_grids_spacing.md          8px grid, baseline, responsive
│   ├── 04_visual_hierarchy.md              Emphasis, F/Z patterns, focal points
│   ├── 05_iconography_imagery.md           Icon systems, photography, illustrations
│   └── 06_design_principles.md             CRAP, proximity, whitespace
│
├── 05_design_systems/                       Как масштабировать
│   ├── 01_atomic_design.md                 Brad Frost, atoms→organisms
│   ├── 02_design_tokens.md                 Primitive/semantic/component, W3C spec
│   ├── 03_component_architecture.md        Props, variants, slots, composition
│   ├── 04_documentation_governance.md      zeroheight, contribution, ownership
│   └── 05_theming_versioning.md            Light/dark/brand, semver
│
├── 06_accessibility/                        Как сделать для всех
│   ├── 01_wcag_principles.md               POUR, 2.1 AA, 2.2 новое
│   ├── 02_contrast_typography_a11y.md      4.5:1, dyslexia-friendly, OpenDyslexic
│   ├── 03_keyboard_screenreader_aria.md    Tab order, ARIA landmarks, live regions
│   └── 04_inclusive_design.md              Microsoft toolkit, permanent/temp/situational
│
├── 07_tools_stack/                          Инструменты по уровням
│   ├── 01_stack_by_seniority.md           Junior/Middle/Senior/Lead стеки
│   ├── 02_figma_mastery.md                 Variables, Auto Layout, Components, Dev Mode
│   ├── 03_prototyping_tools.md             Framer, ProtoPie, Origami, Principle
│   ├── 04_research_tools.md                Dovetail, Maze, Notably, Hotjar
│   ├── 05_handoff_devmode_storybook.md     Dev Mode, Storybook, Chromatic, Zeplin
│   └── 06_motion_rive_lottie.md            Rive, Lottie, After Effects, Jitter
│
├── 08_ai_era/                               AI-инструменты 2026
│   ├── 01_ai_augmented_workflow.md         Где AI реально помогает
│   ├── 02_prompt_engineering_for_design.md Промпты для design tools
│   ├── 03_claude_skills_ecosystem.md       Skills, plugins, MCP
│   └── 04_design_engineer_future.md        Design + code convergence
│
├── 09_workflow/                             Процесс работы
│   ├── 01_daily_process.md                 Как проходит день дизайнера
│   ├── 02_agile_scrum_for_designers.md     Dual-track, design debt
│   ├── 03_design_critique.md               Как давать и получать
│   ├── 04_stakeholder_communication.md     PM, eng, leadership, client
│   └── 05_dev_handoff_qa.md                Specs, design review, QA
│
├── 10_specializations/                      Узкие специализации
│   ├── 01_mobile_ios_material.md           HIG, Material 3, адаптация
│   ├── 02_responsive_web.md                Breakpoints, mobile-first, fluid
│   ├── 03_dashboards_data_viz.md           Карты, графики, фильтры, density
│   ├── 04_saas_b2b.md                      Admin UI, settings, tables, perms
│   └── 05_branding_identity.md             Logos, brand systems, guidelines
│
└── 11_career/                               Карьера
    ├── 01_case_study_writing.md            Problem/research/decisions/outcome
    ├── 02_portfolio_structure.md           Read.cv, Notion, Bento, Figma
    ├── 03_interview_prep.md                Whiteboard, take-home, portfolio review
    └── 04_seniority_career_path.md         Junior→Principal, что меняется
```

---

## 2. Связанные документы в проекте

- [`LEARNING_PATH.md`](../../01_plan/LEARNING_PATH.md) — 10-недельный план с eжедневными deliverable. Связывает roadmap с практикой.
- [`PLAN.md`](../../01_plan/PLAN.md) — технический пайплайн обработки 16 видео.
- [`research/*.md`](../research/) — актуальные исследования инструментов на апрель 2026:
  - `figma_ai_suite.md`, `claude_ecosystem.md`, `google_stitch.md`
  - `video_understanding.md`, `asr_landscape.md`

---

## 3. Формат файлов

Каждый файл roadmap следует единому стандарту:
- **TL;DR** в начале (3–5 строк)
- **Теория** (что это, почему важно)
- **Практика** (как применять, примеры)
- **Инструменты** (что использовать)
- **Red flags / частые ошибки** — обязательно
- **Further reading** — книги, статьи, курсы с URL
- **Cross-references** — ссылки на другие файлы roadmap

Длина: 400–700 строк плотного текста. Без воды.

---

## 4. Как обновлять

Roadmap — живой документ. Если:
- AI-инструмент изменился → обновить `09_ai_design_tools/` и `07_design_tools/`
- Новый WCAG → `06_accessibility/wcag_principles.md`
- Найдена лучшая техника → добавить в соответствующий файл с `<!-- UPDATED: 2026-XX-XX -->`

---

## 5. Статус

| Секция | Файлов | Статус |
|--------|--------|--------|
| 01 Foundation | 5 | ✅ |
| 02 UX Research | 5 | ✅ |
| 03 UX Design | 7 | ✅ |
| 04 UI Design | 6 | ✅ |
| 05 Design Systems | 5 | ✅ |
| 06 Accessibility | 4 | ✅ |
| 07 Tools Stack | 6 | ✅ |
| 08 AI Era | 4 | ✅ |
| 09 Workflow | 5 | ✅ |
| 10 Specializations | 5 | ✅ |
| 11 Career | 4 | ✅ |
| **Итого** | **56** | ✅ **Готово 2026-04-20** |

Статусы обновляются по мере завершения разделов.
