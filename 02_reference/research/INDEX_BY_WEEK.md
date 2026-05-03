# INDEX_BY_WEEK — per-week reading map

## TL;DR

Per-week mapping `LEARNING_PATH.md` → конкретные файлы. 3 категории per week: **MUST-READ** (без них week невозможна), **REFERENCE** (открываешь при специфической задаче), **SKIP** (не относится к этой неделе — не отвлекаться). Weeks 1-10 + post-10 (job hunt, DE transition).

---

## 1. Reading philosophy

**Не читай всё подряд.** 152 файла = 35,000+ строк. Если читать all front-to-back — 100+ часов на reading, ноль на practice. Это **fail mode**.

**Read по мере необходимости для week deliverable.** Каждая неделя в [`../../01_plan/LEARNING_PATH.md`](../../01_plan/LEARNING_PATH.md) имеет цель и practice. Reading подбирается под это.

**Time budget per week (reading only):**

| Phase | Min | Max | Notes |
|---|---|---|---|
| MUST-READ | 60 | 120 | Core concepts |
| REFERENCE | 0 | 60 | Lookup при ступоре |
| Daily Mobbin | 120 | 180 | 20 min × 6 days |

**Total: 3-6 hrs/week reading + 6-9 hrs practice = 10-12 hrs total LEARNING_PATH budget.**

---

## 2. Week 1-2 — Visual Fundamentals

**Goal:** перестать делать страшные интерфейсы. Hierarchy, spacing, contrast.

| Category | Files |
|---|---|
| **MUST-READ** | [`04_ui_design/design_principles.md`](04_ui_design/design_principles.md) — CRAP principles<br>[`04_ui_design/typography.md`](04_ui_design/typography.md) — type scale, families<br>[`04_ui_design/visual_hierarchy.md`](04_ui_design/visual_hierarchy.md) — 3-layer hierarchy<br>[`04_ui_design/layout_grids_spacing.md`](04_ui_design/layout_grids_spacing.md) — 8pt grid, breakpoints<br>[`01_foundation/what_is_uxui_designer.md`](01_foundation/what_is_uxui_designer.md) — terms / roles<br>[`01_foundation/design_engineer_mental_model.md`](01_foundation/design_engineer_mental_model.md) — mental model для backend-dev |
| **REFERENCE** | [`01_foundation/laws_of_ux.md`](01_foundation/laws_of_ux.md) — 15 законов UX<br>[`01_foundation/visual_perception_gestalt.md`](01_foundation/visual_perception_gestalt.md) — Gestalt grouping<br>[`08_reference_libraries/mobbin_deep_dive.md`](08_reference_libraries/mobbin_deep_dive.md) — daily inspiration<br>[`08_reference_libraries/dribbble_behance_caveats.md`](08_reference_libraries/dribbble_behance_caveats.md) — что НЕ копировать |
| **SKIP** | 02 (research), 05 (DS — too early), 09 (AI — too early), 10 (analytics), 13 (career) |

**Deliverable:** Figma file с 3 «before/after» редизайнов.

---

## 3. Week 3-4 — Typography, Color, Layout

**Goal:** перестать делать банальный дизайн. Осознанная типографика и цвет.

| Category | Files |
|---|---|
| **MUST-READ** | [`04_ui_design/typography.md`](04_ui_design/typography.md) — re-read deeper<br>[`04_ui_design/color_theory.md`](04_ui_design/color_theory.md) — OKLCH, palette construction<br>[`04_ui_design/iconography_imagery.md`](04_ui_design/iconography_imagery.md) — icon systems<br>[`06_accessibility/wcag_principles.md`](06_accessibility/wcag_principles.md) — POUR + 2.1 AA<br>[`06_accessibility/contrast_typography_a11y.md`](06_accessibility/contrast_typography_a11y.md) — 4.5:1 practical |
| **REFERENCE** | [`04_ui_design/icon_libraries_2026.md`](04_ui_design/icon_libraries_2026.md) — Lucide, Phosphor, etc.<br>[`07_design_tools/figma_mastery.md`](07_design_tools/figma_mastery.md) — Auto Layout, Variables intro<br>[`14_learning_resources/platform_guidelines_apple_material.md`](14_learning_resources/platform_guidelines_apple_material.md) — Apple HIG, Material 3<br>[`08_reference_libraries/awwwards_design_curation.md`](08_reference_libraries/awwwards_design_curation.md) — visual inspiration |
| **SKIP** | 02, 03, 05, 09 (AI tools — early intro OK), 10, 12, 13 |

**Deliverable:** 3 landing page variants на одну идею (только typography + color).

---

## 4. Week 5-6 — Design Systems + Components

**Goal:** scale. Перестать каждый раз изобретать кнопку.

| Category | Files |
|---|---|
| **MUST-READ** | [`05_design_systems/atomic_design.md`](05_design_systems/atomic_design.md) — atoms/molecules/organisms<br>[`05_design_systems/design_tokens.md`](05_design_systems/design_tokens.md) — primitive vs semantic<br>[`05_design_systems/dtcg_design_tokens_2026_state.md`](05_design_systems/dtcg_design_tokens_2026_state.md) — DTCG standard<br>[`05_design_systems/component_architecture.md`](05_design_systems/component_architecture.md) — variants, props, slots<br>[`05_design_systems/theming_versioning.md`](05_design_systems/theming_versioning.md) — light/dark, modes<br>[`07_design_tools/figma_mastery.md`](07_design_tools/figma_mastery.md) — Variables deep |
| **REFERENCE** | [`05_design_systems/airbnb_dls_dna_evolution.md`](05_design_systems/airbnb_dls_dna_evolution.md) — vendor case<br>[`05_design_systems/spotify_encore_mcp_first_ds.md`](05_design_systems/spotify_encore_mcp_first_ds.md) — modern DS<br>[`05_design_systems/ibm_carbon_design_system.md`](05_design_systems/ibm_carbon_design_system.md) — enterprise DS<br>[`05_design_systems/shopify_polaris_evolution.md`](05_design_systems/shopify_polaris_evolution.md) — e-commerce<br>[`05_design_systems/microsoft_fluent_2.md`](05_design_systems/microsoft_fluent_2.md) — fluid DS<br>[`05_design_systems/documentation_governance.md`](05_design_systems/documentation_governance.md) — RFC, contributions<br>[`09_ai_design_tools/claude_design_skills_extended.md`](09_ai_design_tools/claude_design_skills_extended.md) — first AI exposure (Claude Skills) |
| **SKIP** | 02 (research), 06 (a11y deep — week 7-8), 10 (analytics), 12 (specializations), 13 (career) |

**Deliverable:** mini design system в Figma + проект на её основе.

---

## 5. Week 7-8 — UX Flow + Accessibility + AI Integration

**Goal:** проектировать процесс, не экраны. Полная интеграция AI в daily flow.

| Category | Files |
|---|---|
| **MUST-READ** | [`03_ux_design/information_architecture.md`](03_ux_design/information_architecture.md) — IA fundamentals<br>[`03_ux_design/user_flows.md`](03_ux_design/user_flows.md) — flow diagrams<br>[`03_ux_design/wireframing_prototyping.md`](03_ux_design/wireframing_prototyping.md) — fidelity ladder<br>[`03_ux_design/forms_inputs.md`](03_ux_design/forms_inputs.md) — form UX<br>[`03_ux_design/empty_error_loading_states.md`](03_ux_design/empty_error_loading_states.md) — edge states<br>[`03_ux_design/microinteractions_principles.md`](03_ux_design/microinteractions_principles.md) — animations basics<br>[`03_ux_design/onboarding_user_success.md`](03_ux_design/onboarding_user_success.md) — activation metric<br>[`02_ux_research/methods_overview.md`](02_ux_research/methods_overview.md) — Rohrer landscape<br>[`02_ux_research/usability_testing.md`](02_ux_research/usability_testing.md) — 5-user test<br>[`06_accessibility/keyboard_screenreader_aria.md`](06_accessibility/keyboard_screenreader_aria.md) — ARIA basics<br>[`06_accessibility/eaa_2025_compliance.md`](06_accessibility/eaa_2025_compliance.md) — EAA mandate<br>[`09_ai_design_tools/ai_augmented_workflow.md`](09_ai_design_tools/ai_augmented_workflow.md) — где AI works/fails<br>[`09_ai_design_tools/figma_ai_suite.md`](09_ai_design_tools/figma_ai_suite.md) — Figma Make, First Draft<br>[`01_foundation/UI_UX_AI_TOOLS_2026_RESEARCH.md`](01_foundation/UI_UX_AI_TOOLS_2026_RESEARCH.md) — 4-layer AI model |
| **REFERENCE** | [`02_ux_research/user_interviews.md`](02_ux_research/user_interviews.md) — interview guide<br>[`02_ux_research/personas_jtbd.md`](02_ux_research/personas_jtbd.md) — JTBD framework<br>[`02_ux_research/journey_mapping.md`](02_ux_research/journey_mapping.md) — journey maps<br>[`02_ux_research/baymard_institute_2026.md`](02_ux_research/baymard_institute_2026.md) — для transactional<br>[`03_ux_design/interaction_patterns.md`](03_ux_design/interaction_patterns.md) — modal/drawer/tabs<br>[`06_accessibility/inclusive_design.md`](06_accessibility/inclusive_design.md) — wider lens<br>[`06_accessibility/screen_readers_voiceover_talkback_nvda.md`](06_accessibility/screen_readers_voiceover_talkback_nvda.md) — SR tooling<br>[`06_accessibility/accessibility_testing_tools.md`](06_accessibility/accessibility_testing_tools.md) — Stark/axe/WAVE<br>[`07_design_tools/protopie_advanced_prototypes.md`](07_design_tools/protopie_advanced_prototypes.md) — advanced prototyping<br>[`07_design_tools/research_tools.md`](07_design_tools/research_tools.md) — Maze, Lookback<br>[`08_reference_libraries/page_flows_user_journeys.md`](08_reference_libraries/page_flows_user_journeys.md) — flow analysis<br>[`09_ai_design_tools/google_stitch.md`](09_ai_design_tools/google_stitch.md) — Stitch ideation<br>[`09_ai_design_tools/uizard_ai_wireframes.md`](09_ai_design_tools/uizard_ai_wireframes.md) — Uizard<br>[`09_ai_design_tools/visily_ux_pilot.md`](09_ai_design_tools/visily_ux_pilot.md) — Visily/UX Pilot<br>[`09_ai_design_tools/relume_sitemap_ai.md`](09_ai_design_tools/relume_sitemap_ai.md) — Relume<br>[`09_ai_design_tools/prompt_engineering_for_design.md`](09_ai_design_tools/prompt_engineering_for_design.md) — prompts<br>[`09_ai_design_tools/design_prompts_library_2026.md`](09_ai_design_tools/design_prompts_library_2026.md) — copy-paste prompts |
| **SKIP** | 04 (UI — already done), 05 (DS — already done), 10 (analytics — week 9+), 12 (specializations — capstone), 13 (career) |

**Deliverable:** 5-7 экранов end-to-end flow + a11y checklist + AI-generated alternative.

---

## 6. Week 9-10 — Capstone Project (travel/housing app)

**Goal:** реальный middle-уровня portfolio piece.

| Category | Files |
|---|---|
| **MUST-READ** | [`12_specializations_and_components/travel_housing_app_playbook.md`](12_specializations_and_components/travel_housing_app_playbook.md) — **PRIMARY playbook**<br>[`12_specializations_and_components/airbnb_app_breakdown_2026.md`](12_specializations_and_components/airbnb_app_breakdown_2026.md) — Airbnb pattern reference<br>[`12_specializations_and_components/booking_com_app_breakdown_2026.md`](12_specializations_and_components/booking_com_app_breakdown_2026.md) — Booking.com<br>[`12_specializations_and_components/travel_app_components_part1.md`](12_specializations_and_components/travel_app_components_part1.md) — 7 critical components<br>[`12_specializations_and_components/travel_app_components_part2.md`](12_specializations_and_components/travel_app_components_part2.md) — 7 more components<br>[`02_ux_research/baymard_institute_2026.md`](02_ux_research/baymard_institute_2026.md) — checkout guidelines<br>[`03_ux_design/forms_inputs.md`](03_ux_design/forms_inputs.md) — re-read for booking forms<br>[`13_career/case_study_writing.md`](13_career/case_study_writing.md) — case study structure<br>[`13_career/portfolio_for_design_engineer.md`](13_career/portfolio_for_design_engineer.md) — DE-specific portfolio |
| **REFERENCE** | [`12_specializations_and_components/agoda_expedia_vrbo_breakdown.md`](12_specializations_and_components/agoda_expedia_vrbo_breakdown.md) — comparative<br>[`12_specializations_and_components/tripadvisor_hopper_breakdown.md`](12_specializations_and_components/tripadvisor_hopper_breakdown.md) — non-traditional UX<br>[`12_specializations_and_components/mobile_ios_material.md`](12_specializations_and_components/mobile_ios_material.md) — platform conventions<br>[`12_specializations_and_components/responsive_web.md`](12_specializations_and_components/responsive_web.md) — desktop/tablet variants<br>[`10_analytics_experimentation/funnel_design_for_booking_apps.md`](10_analytics_experimentation/funnel_design_for_booking_apps.md) — funnel events<br>[`10_analytics_experimentation/posthog_all_in_one.md`](10_analytics_experimentation/posthog_all_in_one.md) — analytics setup<br>[`10_analytics_experimentation/ab_testing_methodology_2026.md`](10_analytics_experimentation/ab_testing_methodology_2026.md) — for case study mention<br>[`09_ai_design_tools/v0_vercel_react_ui.md`](09_ai_design_tools/v0_vercel_react_ui.md) — code prototype<br>[`09_ai_design_tools/bolt_new_lovable.md`](09_ai_design_tools/bolt_new_lovable.md) — alternatives<br>[`09_ai_design_tools/ai_tools_comparison_2026.md`](09_ai_design_tools/ai_tools_comparison_2026.md) — AI choices<br>[`07_design_tools/protopie_advanced_prototypes.md`](07_design_tools/protopie_advanced_prototypes.md) — booking calendar<br>[`07_design_tools/storybook_chromatic_workflow.md`](07_design_tools/storybook_chromatic_workflow.md) — DS in code<br>[`13_career/portfolio_structure.md`](13_career/portfolio_structure.md) — general portfolio<br>[`02_ux_research/usability_testing.md`](02_ux_research/usability_testing.md) — Maze setup |
| **SKIP** | 01 (foundation — done), 04 (UI — done), 14 (resources — done) |

**Deliverable:** capstone project — Figma + code prototype + case study + analytics dashboard.

---

## 7. Post-week 10 — Job hunt + Design Engineer transition

**Goal:** конвертировать knowledge в employment / freelance / better positioning.

| Category | Files |
|---|---|
| **MUST-READ** | [`13_career/design_engineer_career_path.md`](13_career/design_engineer_career_path.md) — DE specific path<br>[`13_career/portfolio_for_design_engineer.md`](13_career/portfolio_for_design_engineer.md) — DE portfolio<br>[`13_career/interview_for_backend_to_designer.md`](13_career/interview_for_backend_to_designer.md) — interview prep<br>[`13_career/seniority_career_path.md`](13_career/seniority_career_path.md) — middle vs senior expectations<br>[`13_career/interview_prep.md`](13_career/interview_prep.md) — general prep<br>[`11_practice_workflow/senior_workflow_patterns.md`](11_practice_workflow/senior_workflow_patterns.md) — senior expectations<br>[`11_practice_workflow/dev_handoff_qa.md`](11_practice_workflow/dev_handoff_qa.md) — handoff (DE territory)<br>[`11_practice_workflow/stripe_design_engineering.md`](11_practice_workflow/stripe_design_engineering.md) — Stripe DE example<br>[`11_practice_workflow/linear_design_culture.md`](11_practice_workflow/linear_design_culture.md) — Linear culture |
| **REFERENCE** | [`11_practice_workflow/daily_process.md`](11_practice_workflow/daily_process.md) — habits<br>[`11_practice_workflow/agile_scrum_for_designers.md`](11_practice_workflow/agile_scrum_for_designers.md) — agile for designers<br>[`11_practice_workflow/design_critique_methodology.md`](11_practice_workflow/design_critique_methodology.md) — give/receive critique<br>[`11_practice_workflow/stakeholder_communication.md`](11_practice_workflow/stakeholder_communication.md) — PM, eng comms<br>[`11_practice_workflow/production_workflow_deep_dive_2026.md`](11_practice_workflow/production_workflow_deep_dive_2026.md) — production methodologies<br>[`14_learning_resources/communities_and_mentorship.md`](14_learning_resources/communities_and_mentorship.md) — ADPList, Slack groups<br>[`14_learning_resources/key_authors_thought_leaders.md`](14_learning_resources/key_authors_thought_leaders.md) — who to follow<br>[`14_learning_resources/conferences_2026.md`](14_learning_resources/conferences_2026.md) — events to attend<br>[`14_learning_resources/podcasts_and_video.md`](14_learning_resources/podcasts_and_video.md) — ongoing learning<br>[`14_learning_resources/newsletters_subscriptions.md`](14_learning_resources/newsletters_subscriptions.md) — weekly digest<br>[`09_ai_design_tools/mcp_for_design_2026.md`](09_ai_design_tools/mcp_for_design_2026.md) — MCP infrastructure (DE territory)<br>[`09_ai_design_tools/design_engineer_future.md`](09_ai_design_tools/design_engineer_future.md) — DE future trajectory<br>[`05_design_systems/code_connect_practical_workflow.md`](05_design_systems/code_connect_practical_workflow.md) — Code Connect (DE territory) |
| **SKIP** | 01 (foundation), 04 (UI), 05 (DS — done unless deepening), 12 (capstone done) |

**Deliverable:** updated portfolio + LinkedIn + 3-5 job applications/week + 1 ADPList session weekly.

---

## 8. Daily habits (parallel all weeks)

Это НЕ read-once. Daily reading habits идут параллельно weekly material:

| Habit | File reference | Time | Frequency |
|---|---|---|---|
| Mobbin browse | [`08_reference_libraries/mobbin_deep_dive.md`](08_reference_libraries/mobbin_deep_dive.md) | 20 min | 6 days/week |
| Page Flows watch | [`08_reference_libraries/page_flows_user_journeys.md`](08_reference_libraries/page_flows_user_journeys.md) | 15 min | 2-3/week |
| Dribbble curated scroll | [`08_reference_libraries/dribbble_behance_caveats.md`](08_reference_libraries/dribbble_behance_caveats.md) | 10 min | 5/week |
| NN/g article | [`14_learning_resources/nngroup_top_50_articles.md`](14_learning_resources/nngroup_top_50_articles.md) | 10 min | 1-2/week |
| Smashing article | [`14_learning_resources/smashing_articles_curated.md`](14_learning_resources/smashing_articles_curated.md) | 15 min | 1/week |
| Design newsletter | [`14_learning_resources/newsletters_subscriptions.md`](14_learning_resources/newsletters_subscriptions.md) | 10 min | weekly |

**Total daily habit overhead:** ~45 min/day × 6 = 4.5 hrs/week (входит в 10-12 hrs LEARNING_PATH budget).

---

## 9. Lookup files (open when stuck)

Не привязаны к weeks. Открываешь когда **specific problem**:

| Problem | File |
|---|---|
| «Как назвать color tokens?» | [`05_design_systems/design_tokens.md`](05_design_systems/design_tokens.md) |
| «Какой тип шрифта взять?» | [`04_ui_design/typography.md`](04_ui_design/typography.md) |
| «Какой grid system?» | [`04_ui_design/layout_grids_spacing.md`](04_ui_design/layout_grids_spacing.md) |
| «Как делать modal?» | [`03_ux_design/interaction_patterns.md`](03_ux_design/interaction_patterns.md) |
| «Как делать onboarding?» | [`03_ux_design/onboarding_user_success.md`](03_ux_design/onboarding_user_success.md) |
| «Как делать форму с validation?» | [`03_ux_design/forms_inputs.md`](03_ux_design/forms_inputs.md) |
| «Какие иконки?» | [`04_ui_design/icon_libraries_2026.md`](04_ui_design/icon_libraries_2026.md) |
| «Какие книги читать?» | [`14_learning_resources/books_canonical_top_20.md`](14_learning_resources/books_canonical_top_20.md) |
| «Как назвать spacing tokens?» | [`05_design_systems/dtcg_design_tokens_2026_state.md`](05_design_systems/dtcg_design_tokens_2026_state.md) |
| «Какие dashboards patterns?» | [`12_specializations_and_components/dashboards_data_viz.md`](12_specializations_and_components/dashboards_data_viz.md) |
| «Как тестировать на a11y?» | [`06_accessibility/accessibility_testing_tools.md`](06_accessibility/accessibility_testing_tools.md) |
| «Какой prompts library?» | [`09_ai_design_tools/design_prompts_library_2026.md`](09_ai_design_tools/design_prompts_library_2026.md) |

---

## 10. Common mistakes per week

| Week | Common mistake | Fix |
|---|---|---|
| 1-2 | Reading вместо drawing | 60% time на Figma, 40% на reading |
| 3-4 | Перфекционизм по color palette | Use [oklch.com](https://oklch.com) generator, don't agonize |
| 5-6 | Building DS «as production team» | Mini DS = 8 components, не 80. Stop scope creep |
| 7-8 | A11y только в конце | Contrast в Figma Variables с day 1, focus states в components |
| 9-10 | Capstone scope creep | Lock scope day 1. No new features after week 9 day 3 |
| Post-10 | Ждать «perfect» portfolio перед apply | Ship at 70%, iterate from feedback |

---

## Cross-references

- [`README.md`](README.md) — master index
- [`START_HERE.md`](START_HERE.md) — entry point с 3 reading modes
- [`../../01_plan/LEARNING_PATH.md`](../../01_plan/LEARNING_PATH.md) — 10-недельный план (source of truth)
- [`../../01_plan/study_system/READING_ORDER.md`](../../01_plan/study_system/READING_ORDER.md) — alternative DAG-based ordering (operational layer)
- [`../../01_plan/study_system/PROGRESS_TRACKER.md`](../../01_plan/study_system/PROGRESS_TRACKER.md) — week-by-week tracker

## Changelog

- 2026-05-03 — создан в Phase 1 reorg. Per-week reading map (1-10 + post-10) с MUST-READ/REFERENCE/SKIP categorization.
