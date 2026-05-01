# Critique Log

> После каждой external critique (ADPList, Claude, freelancer, Reddit, design buddy). Цель — pattern recognition + accountability.

## Format

```markdown
## YYYY-MM-DD — [Type]

**Reviewer:** [name / "Claude Opus 4.7" / "ADPList: <mentor>"]
**Topic:** [что показывал]
**Duration:** [мин]
**My deliverable shown:** [link / file]

### Strong (что хорошо)
- ...

### Weak (что плохо)
- Severity 1-4: ...
- Severity 1-4: ...

### Action items
- [ ] ...
- [ ] ...

### Reviewer's reading list / referrals
- ...
```

---

## Example template (удали после первой реальной записи)

## 2026-MM-DD — Claude weekly critique

**Reviewer:** Claude Opus 4.7
**Topic:** 3 экрана редизайна dashboard (week 1-2 deliverable)
**Duration:** 30 мин
**My deliverable shown:** [Figma link]

### Strong
- Hierarchy в первом экране корректная (squint test пройден)
- Typography scale выбран consistent
- 8px grid соблюдён

### Weak
- Severity 3: Контраст price label 3.2:1 vs body 7:1 → недостаточно для eye-tracking важной информации
- Severity 2: 5 разных type sizes на одном экране (max 3-4 рекомендуется)
- Severity 4: Кнопка "Save" disabled state неотличима от enabled (только opacity 0.5, нет text greying)

### Action items
- [ ] Поднять контраст price label до 4.5:1 (text-on-bg)
- [ ] Реструктурировать typography → max 3 sizes
- [ ] Disabled state: opacity + text color change + cursor not-allowed
- [ ] Re-show на ADPList session next week

### Referrals
- [Stripe accessible color systems](https://stripe.com/blog/accessible-color-systems)
- Re-read `04_ui_design/04_visual_hierarchy.md`

---

## (Удали этот example после первой реальной записи)

---

## Pattern tracking

После 5+ критиков сделай retrospective:

```markdown
## Pattern review — после critique #5

### Repeated weak (3+ раза)
- Контраст недостаточный (3 раза): нужен Stark plugin daily check
- Forms без validation feedback (2 раза): re-read 03_ux_design/05_forms_inputs.md
- ...

### Improvements
- Typography scale больше не upset reviewers ✓ (week 5)
- Hierarchy improvements (week 6) ✓
- ...

### Open issues (unresolved)
- ...
```

---

## Critique frequency target

- ADPList session: каждые 2 недели (5 sessions × 30-60 мин = 2.5-5 ч за 10 недель)
- Claude weekly critique: каждую субботу (10 sessions × 30 мин = 5 ч)
- Freelancer ($50-100/час): раз в месяц (3 sessions × 1 ч = 3 ч)
- **Total external feedback time:** ~10-15 ч за 10 недель

Если меньше — ты в эхо-камере self-bias. Pause practice, prioritize critique.

---

## Cross-references

- [`README.md`](README.md) — journal overview
- [`../../01_plan/study_system/METHODOLOGY.md`](../../01_plan/study_system/METHODOLOGY.md) §3 — Claude prompt templates
- [`../../01_plan/LEARNING_PATH.md`](../../01_plan/LEARNING_PATH.md) §4 — критика каналы
