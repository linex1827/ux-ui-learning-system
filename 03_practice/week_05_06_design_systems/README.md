# Week 5-6 — Design Systems + Components

> **Goal:** научиться масштабировать. Mini-DS + проект на ней + первое использование AI Skills.

## Deliverable specification

**2 Figma files:**

1. **Mini-DS** (Figma Community public)
2. **Applied project** (landing + 3 dashboard screens на основе DS)

### Mini-DS acceptance criteria

- [ ] Tokens layer:
  - [ ] Primitive: color (≥10 shades), typography scale (H1-caption), spacing (4-64), radius (0-full)
  - [ ] Semantic: action.primary/secondary, surface, text body/label/disabled, border default/focus, status success/warning/danger
- [ ] Components:
  - [ ] Button (4 variants × 3 sizes × 5 states = 60 instances)
  - [ ] Input + states + types
  - [ ] Select / Checkbox / Radio
  - [ ] Modal + 3 sizes
  - [ ] Card / Toast
  - [ ] Navigation top + side + bottom
- [ ] Все компоненты используют Auto Layout
- [ ] Variants + Properties выбраны логически
- [ ] Documentation tab в Figma — minimal usage notes на каждый

### Applied project acceptance criteria

- [ ] Landing page 1 (full)
- [ ] 3 dashboard экрана (overview / detail / settings)
- [ ] **Все компоненты** из mini-DS, без one-off
- [ ] Light + dark theme through semantic tokens (mode switch)
- [ ] WCAG AA pass

---

## Sub-deliverables

- [ ] `drills/tokens_authoring/` — primitive vs semantic exercise (Drill 3.1)
- [ ] `drills/component_variants_5x/` — Button/Input/Modal/Card/Nav builds (Drill 3.2)
- [ ] `drills/ds_documentation/` — usage docs (Drill 3.3)
- [ ] `mini_ds_v1/` — first iteration mini-DS
- [ ] `mini_ds_final/` — public Community link
- [ ] `applied_landing/` — landing using DS
- [ ] `applied_dashboard/` — 3 экрана dashboard
- [ ] `claude_skills_test/` — 3 экрана прогнаны через `frontend-design` skill, comparison
- [ ] `figma_make_test/` — 1 wireframe сгенерирован, comparison vs manual

---

## Reading checklist

- [ ] `02_reference/roadmap/05_design_systems/01_atomic_design.md`
- [ ] `02_reference/roadmap/05_design_systems/02_design_tokens.md`
- [ ] `02_reference/roadmap/05_design_systems/03_component_architecture.md`
- [ ] `02_reference/roadmap/07_tools_stack/02_figma_mastery.md`
- [ ] `02_reference/roadmap/07_tools_stack/01_stack_by_seniority.md`
- [ ] `02_reference/research/figma_ai_suite.md`
- [ ] `02_reference/research/ux_ui_tools_landscape_2026.md` (Слой L5)
- [ ] `02_reference/research/production_workflow_deep_dive_2026.md` (часть 4 DS case studies)
- [ ] `02_reference/roadmap/05_design_systems/04_documentation_governance.md` (REC)
- [ ] `02_reference/roadmap/05_design_systems/05_theming_versioning.md` (REC)
- [ ] **External:** Material Design 3 Foundations
- [ ] **External:** Atomic Design (Brad Frost) Ch 2

---

## Daily practice

- **Week 5 (foundations):**
  - Drill 3.1 Token authoring (Day 1-2)
  - Drill 3.2 Component variants (Day 3-7) — focus 1 component/day
- **Week 6 (application):**
  - Drill 3.4 Travel components (Day 8-10)
  - Drill 4.1 Auto Layout mastery (Day 11)
  - Drill 4.3 Figma Make first prompt (Day 12)
  - Apply DS to landing+dashboard (Day 13-14)

---

## Self-check (end of week 6)

- [ ] У меня живой design token layer (primitive + semantic)
- [ ] Компоненты имеют Auto Layout и variants
- [ ] Я понимаю primitive vs semantic token (могу объяснить через programming аналогию)
- [ ] Использую Figma Variables (не raw hex)
- [ ] Прогнал работу через Claude Skills и оценил результат (better/worse чем manual?)
- [ ] Self-confidence rating: ___

---

## File slots

```
Mini-DS (Figma Community):       [paste link]
Applied landing+dashboard:        [paste link]
Loom walkthrough DS:              [paste link]
Claude Skills test result:        [paste link / screenshots]
Figma Make test result:           [paste link / screenshots]
ADPList session 3 (DS focus):     [date + mentor]
```

---

## Cross-references

- [`../../01_plan/LEARNING_PATH.md`](../../01_plan/LEARNING_PATH.md) §Week 5-6
- [`../../01_plan/study_system/PROGRESS_TRACKER.md`](../../01_plan/study_system/PROGRESS_TRACKER.md) §3
- [`../../01_plan/study_system/PRACTICE_DRILLS.md`](../../01_plan/study_system/PRACTICE_DRILLS.md) — drills 3.1-3.4, 4.1, 4.3
- [`../../02_reference/research/production_workflow_deep_dive_2026.md`](../../02_reference/research/production_workflow_deep_dive_2026.md) §4.11 — recommended DS approach для small team
