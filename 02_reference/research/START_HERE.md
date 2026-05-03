# START_HERE — entry point for new readers

## TL;DR

3 reading modes для 152-файла knowledge base. **Mode 1:** linear (первый проход, 8 weeks). **Mode 2:** by week (привязка к [`LEARNING_PATH.md`](../../01_plan/LEARNING_PATH.md)). **Mode 3:** by question (decision tree). Quick wins — 5 файлов на первые 30 мин. Setup checklist для backend-dev.

---

## 1. Что это

Knowledge base для трансформации **backend-инженер (10 yrs Go/Python/TS) → middle/senior UX/UI designer** за 10 недель. 152 файла + 3 entry points. Snapshot apr-may 2026.

**Ты сейчас здесь:** `02_reference/research/START_HERE.md`. Это первая дверь.

**Master doc** (если нужен 10-недельный план): [`../../01_plan/LEARNING_PATH.md`](../../01_plan/LEARNING_PATH.md).
**Master overview** (если нужна structure всех файлов): [`README.md`](README.md).
**Master per-week map** (если знаешь свой week): [`INDEX_BY_WEEK.md`](INDEX_BY_WEEK.md).

---

## 2. Mode 1 — Linear learning order

Если **первый проход** и нет time pressure — читай в этом порядке. ~25-30 hours total reading + practice 4× больше.

### Phase A — Foundation (week 1, ~6 hrs reading)

1. [`01_foundation/what_is_uxui_designer.md`](01_foundation/what_is_uxui_designer.md) — кто такой designer (роли, levels, salaries)
2. [`01_foundation/design_engineer_mental_model.md`](01_foundation/design_engineer_mental_model.md) — **must-read для backend-dev**
3. [`01_foundation/laws_of_ux.md`](01_foundation/laws_of_ux.md) — Fitts, Hick, Jakob (15 laws)
4. [`01_foundation/user_psychology.md`](01_foundation/user_psychology.md) — cognitive load, biases
5. [`01_foundation/visual_perception_gestalt.md`](01_foundation/visual_perception_gestalt.md) — Gestalt + affordances + F-pattern
6. [`04_ui_design/design_principles.md`](04_ui_design/design_principles.md) — CRAP принципы

### Phase B — Visual craft (week 2-4, ~8 hrs)

7. [`04_ui_design/typography.md`](04_ui_design/typography.md)
8. [`04_ui_design/color_theory.md`](04_ui_design/color_theory.md)
9. [`04_ui_design/layout_grids_spacing.md`](04_ui_design/layout_grids_spacing.md)
10. [`04_ui_design/visual_hierarchy.md`](04_ui_design/visual_hierarchy.md)
11. [`06_accessibility/wcag_principles.md`](06_accessibility/wcag_principles.md) — POUR + 2.1 AA
12. [`06_accessibility/contrast_typography_a11y.md`](06_accessibility/contrast_typography_a11y.md) — practical contrast

### Phase C — UX (week 5-6, ~6 hrs)

13. [`03_ux_design/information_architecture.md`](03_ux_design/information_architecture.md)
14. [`03_ux_design/user_flows.md`](03_ux_design/user_flows.md)
15. [`03_ux_design/wireframing_prototyping.md`](03_ux_design/wireframing_prototyping.md)
16. [`03_ux_design/forms_inputs.md`](03_ux_design/forms_inputs.md)
17. [`03_ux_design/empty_error_loading_states.md`](03_ux_design/empty_error_loading_states.md) — backend-mindset edge

### Phase D — Systems (week 6-7, ~6 hrs)

18. [`05_design_systems/atomic_design.md`](05_design_systems/atomic_design.md)
19. [`05_design_systems/design_tokens.md`](05_design_systems/design_tokens.md)
20. [`05_design_systems/component_architecture.md`](05_design_systems/component_architecture.md)
21. [`07_design_tools/figma_mastery.md`](07_design_tools/figma_mastery.md)

### Phase E — AI integration (week 7-9, ~5 hrs)

22. [`09_ai_design_tools/ai_augmented_workflow.md`](09_ai_design_tools/ai_augmented_workflow.md)
23. [`09_ai_design_tools/ai_tools_comparison_2026.md`](09_ai_design_tools/ai_tools_comparison_2026.md)
24. [`09_ai_design_tools/claude_design_skills_extended.md`](09_ai_design_tools/claude_design_skills_extended.md)
25. [`01_foundation/UI_UX_AI_TOOLS_2026_RESEARCH.md`](01_foundation/UI_UX_AI_TOOLS_2026_RESEARCH.md) — master AI research

### Phase F — Capstone + career (week 9-10+)

26. [`12_specializations_and_components/travel_housing_app_playbook.md`](12_specializations_and_components/travel_housing_app_playbook.md) — capstone playbook
27. [`13_career/case_study_writing.md`](13_career/case_study_writing.md)
28. [`13_career/portfolio_for_design_engineer.md`](13_career/portfolio_for_design_engineer.md)
29. [`13_career/design_engineer_career_path.md`](13_career/design_engineer_career_path.md)

**Это 29 MUST-READ файлов.** Остальные 123 — reference (открываешь когда нужно).

---

## 3. Mode 2 — По week LEARNING_PATH

Если уже на конкретной week — открой [`INDEX_BY_WEEK.md`](INDEX_BY_WEEK.md) для table week → files.

Quick reference:

| Week | Theme | Primary section |
|---|---|---|
| 1-2 | Visual fundamentals | 04_ui_design/ + 01_foundation/ |
| 3-4 | Typography, color, layout | 04_ui_design/ + 06_accessibility/ |
| 5-6 | Design systems + components | 05_design_systems/ + 07_design_tools/ |
| 7-8 | UX flow + a11y + AI | 02_ux_research/ + 03_ux_design/ + 06_accessibility/ + 09_ai_design_tools/ |
| 9-10 | Capstone | 12_specializations_and_components/ + 10_analytics_experimentation/ + 13_career/ |
| Post-10 | Job hunt + DE | 11_practice_workflow/ + 13_career/ + 09_ai_design_tools/ |

---

## 4. Mode 3 — По вопросу (decision tree)

См. [`README.md` § 3](README.md). Quick:

- **«С чего начать?»** → этот файл, Mode 1
- **«Что хороший UI vs плохой?»** → 04_ui_design/design_principles.md
- **«Какой инструмент использовать?»** → 09_ai_design_tools/ai_tools_comparison_2026.md
- **«Где найти UX patterns?»** → 08_reference_libraries/mobbin_deep_dive.md
- **«Как делать accessibility?»** → 06_accessibility/wcag_principles.md
- **«Делаю capstone (travel/housing)»** → 12_specializations_and_components/travel_housing_app_playbook.md
- **«Готовлюсь к interview»** → 13_career/interview_for_backend_to_designer.md

---

## 5. Quick wins — first 30 minutes

Если у тебя 30 мин и хочешь **immediate impact** — читай эти 5 файлов:

1. **[`01_foundation/what_is_uxui_designer.md`](01_foundation/what_is_uxui_designer.md)** (5 мин) — terms, roles. Skip если уже знаешь UX/UI/Product/DE distinctions.
2. **[`01_foundation/laws_of_ux.md`](01_foundation/laws_of_ux.md)** (10 мин) — 15 фундаментальных законов. Применимы immediately.
3. **[`04_ui_design/design_principles.md`](04_ui_design/design_principles.md)** (5 мин) — CRAP. Это 80% «почему мой UI выглядит страшно».
4. **[`08_reference_libraries/mobbin_deep_dive.md`](08_reference_libraries/mobbin_deep_dive.md)** (5 мин) — primary inspiration source. Подпишись на $25/мес trial.
5. **[`13_career/design_engineer_career_path.md`](13_career/design_engineer_career_path.md)** (5 мин) — твой target role. Видеть finish line с day 1.

После этого ты знаешь что есть и куда идти.

---

## 6. Setup checklist для backend-dev'а

### Software (free + paid mix)

**Mandatory (free):**

- [ ] **Figma** account (free tier — хватает на week 1-4)
- [ ] **Claude Pro** $20/mo — для Claude Design + Skills (week 5+)
- [ ] **Mobbin** account (free 3-day trial → Pro $25/mo на месяц research)
- [ ] **Stark plugin** в Figma (a11y check, free 14-day Pro trial)
- [ ] **VS Code** + GitHub (если не уже)

**Recommended (week 5+):**

- [ ] **Figma Pro** $16/mo — Variables, Make, Dev Mode
- [ ] **ProtoPie** $13/mo (1 month) — для booking calendar capstone
- [ ] **v0.dev** account (free, code prototyping)
- [ ] **PostHog** account (free, analytics)
- [ ] **ADPList** profile (free 1:1 mentors)

**Optional (advanced):**

- [ ] **Baymard Premium** $129/mo (1 month — checkout research для capstone)
- [ ] **Maze** account (free tier — usability testing)
- [ ] **Read.cv** profile (portfolio hosting, free)

### Reading habits

- [ ] **Daily Mobbin** — 20 мин выбранной категории, 6 days/week
- [ ] **Daily journal** — 5 мин «что узнал сегодня»
- [ ] **Weekly ADPList** — 30 мин mentor 1:1 (book Sunday night for next week)
- [ ] **Weekly critique** — submit 1 work для feedback (Reddit, Slack, ADPList)

### Mental setup

- [ ] **Block time:** 10-12 hrs/week минимум. Меньше = растянется на 15+ weeks.
- [ ] **Public commitment:** напиши в Twitter/X / LinkedIn «I'm transitioning backend → design в 10 weeks». Public accountability.
- [ ] **Buy [Refactoring UI](https://www.refactoringui.com/) book** ($129) — единственная необходимая покупка для week 1-4.

---

## 7. Что НЕ делать

- **Don't read everything before practicing.** Читаешь week N material → immediately practice. Не «I'll read all 152 files first».
- **Don't skip Visual Fundamentals.** Backend-dev typical mistake: «UX мне понятно, я developer». UI craft — критическая 50% работы. Skipping = страшный portfolio.
- **Don't start с AI tools в week 1-2.** Чистый фундамент сначала. AI без foundations = generic AI-slop.
- **Don't compare себя с senior portfolios.** Ты middle-target. Топ Behance — 5-10 yrs designers.
- **Don't полагайся только на этот knowledge base.** Mobbin daily + ADPList weekly + Refactoring UI book — together. Knowledge base = systematic context, не replacement для practice + feedback.

---

## 8. Когда возвращаться к этому файлу

- При **stuck** на week N — re-read Mode 2 для re-orientation
- При **switching context** между topics — Mode 3 decision tree
- При **handoff** другим людям — share START_HERE как первый файл
- При **major reorg** этого knowledge base — обновить sections

---

## Cross-references

- [`README.md`](README.md) — master index с structure + decision tree
- [`INDEX_BY_WEEK.md`](INDEX_BY_WEEK.md) — per-week reading map
- [`../../01_plan/LEARNING_PATH.md`](../../01_plan/LEARNING_PATH.md) — 10-недельный план
- [`../../01_plan/study_system/START_HERE.md`](../../01_plan/study_system/START_HERE.md) — operational layer (active recall, spaced repetition)
- [`../../INDEX.md`](../../INDEX.md) — project-level master navigation

## Changelog

- 2026-05-03 — создан в Phase 1 reorg. Entry point для нового пользователя — 3 reading modes (linear / by week / by question), quick wins, setup checklist.
