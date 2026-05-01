# 01_plan/study_system — Карта системы обучения

> Высокоэффективная система для backend-dev → middle/senior UX/UI за 10 недель. **7 файлов, 4 механики** (active recall + spaced repetition + deliverable-driven + AI mentor) + полная навигация.

## TL;DR

Эта папка — **operational layer** над [`LEARNING_PATH.md`](../LEARNING_PATH.md). LEARNING_PATH говорит **что делать** (10-week plan). Study system говорит **как делать эффективно** (методология + tracking + drills + daily routine).

**Главное правило:** START_HERE.md открываешь каждое утро. PROGRESS_TRACKER.md обновляешь каждый вечер. Остальное — reference, открываешь по необходимости.

---

## 1. Что в этой папке (7 файлов)

| # | Файл | Когда открывать | Lines |
|---|------|-----------------|-------|
| 1 | [`README.md`](README.md) | **Один раз при старте** — понять систему | 250 |
| 2 | [`START_HERE.md`](START_HERE.md) | **Каждое утро** — заполнить Today block | 200 |
| 3 | [`METHODOLOGY.md`](METHODOLOGY.md) | **При старте + при затыках** — техники обучения | 530 |
| 4 | [`CONCEPTS_MAP.md`](CONCEPTS_MAP.md) | **Перед чтением roadmap** — find concept + prerequisites | 600 |
| 5 | [`READING_ORDER.md`](READING_ORDER.md) | **В понедельник новой недели** — что читать | 400 |
| 6 | [`PROGRESS_TRACKER.md`](PROGRESS_TRACKER.md) | **Каждый вечер** — отметить прогресс | 470 |
| 7 | [`PRACTICE_DRILLS.md`](PRACTICE_DRILLS.md) | **Каждый день для practice block** — выбрать drill | 530 |

**Итого:** ~2980 строк operational guidance над master LEARNING_PATH (404 строки).

---

## 2. Архитектура системы (как взаимодействуют файлы)

```
┌────────────────────────────────────────────────────────────┐
│  LEARNING_PATH.md (master, 404 строк)                      │
│  WHAT to do per week (Read/Watch/Practice/Deliverable)    │
└──────────────────────────────┬─────────────────────────────┘
                               │
                               │ operational layer
                               ▼
┌────────────────────────────────────────────────────────────┐
│  study_system/  — HOW to do effectively                    │
│                                                             │
│  Daily:                                                     │
│    START_HERE.md  ─── Today block ────┐                   │
│         │                              │                   │
│         ├── Active recall ────▶ PROGRESS_TRACKER §6       │
│         ├── Reading ───────────▶ READING_ORDER §4          │
│         │                       └─▶ CONCEPTS_MAP (find)    │
│         ├── Practice ──────────▶ PRACTICE_DRILLS §7        │
│         └── Evening ───────────▶ PROGRESS_TRACKER (update) │
│                                                             │
│  Weekly:                                                    │
│    Monday:                                                  │
│      Open READING_ORDER §4 + PROGRESS_TRACKER §weekN       │
│    Sunday:                                                  │
│      Self-assessment (PROGRESS §8) + Claude retro (METH §3.3)│
│                                                             │
│  Reference (open by need):                                  │
│    METHODOLOGY ── recovery / Feynman / mentor prompts      │
│    CONCEPTS_MAP ── prerequisite check / "stuck" protocol   │
│                                                             │
│  Reminder mantras:                                          │
│    "Reading 20%, doing 80%"                                │
│    "Design is reference, never deliverable" (Linear)       │
│    "AI gives 70%, last 30% manually"                       │
└────────────────────────────────────────────────────────────┘
```

---

## 3. Что эта система решает (vs LEARNING_PATH alone)

| Проблема | LEARNING_PATH alone | Эта system |
|----------|---------------------|------------|
| «Что делать **сегодня**» (не на неделе) | ❌ Нет | ✅ START_HERE Today block |
| «Какие концепции **зависят** от каких» | ❌ Нет DAG | ✅ CONCEPTS_MAP с prerequisites |
| «В каком порядке читать **56 файлов**» | ⚠️ По неделям generic | ✅ READING_ORDER MUST/REC/REF + DAG-ordered |
| «Как **запоминать** прочитанное» | ❌ Нет техник | ✅ METHODOLOGY: active recall + spaced repetition |
| «Где **отметить** прогресс» | ❌ Self-checks без tracking | ✅ PROGRESS_TRACKER weekly checkboxes |
| «Что **тренировать** ежедневно» | ⚠️ «Practice» abstract | ✅ PRACTICE_DRILLS 30+ упражнений |
| «Как использовать **AI как ментора**» | ❌ Нет prompts | ✅ METHODOLOGY §3 — concrete prompts |
| «Что делать когда **отстал**» | ❌ Нет recovery | ✅ METHODOLOGY §4 — protocols |
| «Backend-dev как **bridge**» | ⚠️ Mention general | ✅ METHODOLOGY §5 — 40+ analogies table |

---

## 4. 4 главные механики

### 4.1 Active Recall + Spaced Repetition (METHODOLOGY §1.1-1.2)

После каждого roadmap-файла:
- 3 вопроса в журнал
- Повтор через **1 / 3 / 7 / 21 день**
- 5 повторений = **70%+ retention** через 6 мес (vs 5-10% при пассивном чтении)

### 4.2 Deliverable-driven (METHODOLOGY §1.3)

- **Каждая неделя = 1 ship-able артефакт**
- Без deliverable нет fixation
- Показывать ментору каждые 2 недели (ADPList free)

### 4.3 AI Mentor через Claude Opus 4.7 (METHODOLOGY §3)

- **Weekly critique session** (subscription Claude Pro $20/мес)
- 3 prompt templates: design critique / concept explanation / weekly retrospective
- Заменяет ~70% mentor function. Не заменяет: human empathy + industry network

### 4.4 Daily Routine 90/60/15 (METHODOLOGY §2.1)

- **90 мин** deep work (reading + Cornell notes)
- **60 мин** practice (Figma drilling)
- **15 мин** evening review (журнал + active recall + plan tomorrow)
- 6 дней/нед = ~15 ч/нед (внутри 10-12 ч LEARNING_PATH бюджета с buffer)

---

## 5. Как использовать (operational guide)

### При старте (один раз, ~2 ч)

```
1. (10 мин)  Read README.md (этот файл)
2. (30 мин)  Read METHODOLOGY.md (обязательно)
3. (15 мин)  Scan CONCEPTS_MAP.md (overview)
4. (10 мин)  Scan READING_ORDER.md (overview)
5. (10 мин)  Skim PRACTICE_DRILLS.md (overview)
6. (5 мин)   Open START_HERE.md → run "First-time setup" checklist
7. (40 мин)  Setup external: Mobbin, Claude Pro, ADPList, Loom, journal
```

### Ежедневно (~2.5 ч в учебный день)

```
Утром (15 мин):
  • Open START_HERE.md → fill Today block
  • Mobbin 20 мин
  • Active recall: 3 questions yesterday's file
  • Quick verify: какой roadmap file сегодня + какой drill

Deep work (90 мин):
  • Pomodoro 3×25-5
  • Read roadmap file с Cornell notes
  • Записать 3 active recall questions

Practice (60 мин):
  • Open PRACTICE_DRILLS.md → выбрать drill по rotation
  • Execute в Figma
  • Self-rate (1-5)

Evening (15 мин):
  • Журнал: 1-2 строки про today
  • Active recall: ответить на morning questions
  • Update PROGRESS_TRACKER.md
  • Update START_HERE.md (tomorrow plan)
```

### Понедельник (week kickoff, +30 мин)

```
• Open PROGRESS_TRACKER.md §[current week]
• Open READING_ORDER.md §4 → list files for this week
• Open LEARNING_PATH.md → confirm goal + deliverable
• Update START_HERE.md Week block
• Book ADPList session if 2 weeks since last
```

### Воскресенье (retrospective, +30 мин)

```
• Self-assessment в PROGRESS_TRACKER §[current week, self-check]
• Cumulative milestones check (PROGRESS §8)
• Claude weekly retro prompt (METHODOLOGY §3.3)
• Plan deliverable focus для next week
```

### При проблемах

| Симптом | Открыть |
|---------|---------|
| Не понимаю концепцию | METHODOLOGY §1.4 (Feynman) + §3.2 (Claude prompt) |
| Burnout (2+ symptoms) | METHODOLOGY §4.4 — recovery |
| Plateau (3+ недели) | METHODOLOGY §4.5 |
| Пропустил неделю | METHODOLOGY §4.3 |
| Drill не работает | PRACTICE_DRILLS §10 |

---

## 6. Что эта система НЕ делает (limits)

- **Не заменяет practice.** Если меньше 60 мин/день в Figma — система не поможет. Никакой metology не лечит lack of practice.
- **Не заменяет внешний feedback.** ADPList sessions обязательны. Self-mentor = self-bias.
- **Не даёт career outcomes сама по себе.** Capstone shipping и application — на тебе.
- **Не «гарантия» middle к week 10.** Зависит от твоей baseline + consistency. Часть людей возьмёт 12-15 недель.
- **Не «one size fits all».** Adapt to your context. Если 2 ч/день вместо 3 — пропорционально расширь timeline.

---

## 7. Эволюция системы

После 4 weeks — сделай свою версию:
- Что работало → удвой (например, если daily Mobbin habit стабильный — увеличь до 30 мин)
- Что не работало → убери (если spaced repetition через Anki не получается — переходи на простой markdown table)
- Что не пробовал → добавь

Эта system — **starting point, не догма**.

---

## 8. Где живут data

```
01_plan/
├── LEARNING_PATH.md (master)
├── PLAN.md (master)
└── study_system/                    ← ЭТА ПАПКА
    ├── README.md
    ├── START_HERE.md                ← обновляется ежедневно
    ├── METHODOLOGY.md
    ├── CONCEPTS_MAP.md
    ├── READING_ORDER.md
    ├── PROGRESS_TRACKER.md          ← обновляется ежедневно/еженедельно
    └── PRACTICE_DRILLS.md

03_practice/                          ← здесь твои deliverables
├── journal/
│   ├── daily.md                     ← daily reflections
│   └── active_recall.md             ← spaced repetition log
├── week_01_02_visual_fundamentals/
├── week_03_04_typography_color/
├── week_05_06_design_systems/
├── week_07_08_ux_flow_ai/
└── week_09_10_capstone/

05_portfolio/                         ← к концу week 10
├── capstone_travel_housing/
└── case_studies/
```

---

## 9. Mental model для backend-dev

Думай об этой системе как о **DevOps pipeline для самообразования**:

- **LEARNING_PATH** = roadmap (high-level architecture)
- **METHODOLOGY** = best practices (CI/CD principles)
- **CONCEPTS_MAP** = dependency graph (npm/cargo dependencies)
- **READING_ORDER** = build order (topological sort)
- **PROGRESS_TRACKER** = build status / coverage report
- **PRACTICE_DRILLS** = unit tests (regular practice runs)
- **START_HERE** = `make start` / `npm run dev`

Active recall = test coverage. Spaced repetition = regression testing. Capstone = production deploy.

---

## 10. Critical reminders

1. **«Reading 20%, doing 80%»** — теория без practice = 0 retention
2. **«5 users find 85%»** (NN/g) — не нужны perfect tests
3. **«Design is reference, never deliverable»** (Karri Saarinen / Linear) — finalize в коде когда возможно
4. **«AI gives 70%, last 30% manually»** — не ждать magic
5. **«Done 70% > perfect never»** — ship, потом polish
6. **«Backend dev = твой edge»** — система thinking, edge cases, RFC processes
7. **«Critique раз в 2 недели — обязательно»** — без feedback нет prgress

---

## Cross-references

### Within study_system/
- [`START_HERE.md`](START_HERE.md) — daily entry
- [`METHODOLOGY.md`](METHODOLOGY.md) — обучение techniques
- [`CONCEPTS_MAP.md`](CONCEPTS_MAP.md) — DAG концепций
- [`READING_ORDER.md`](READING_ORDER.md) — порядок чтения
- [`PROGRESS_TRACKER.md`](PROGRESS_TRACKER.md) — operational tracker
- [`PRACTICE_DRILLS.md`](PRACTICE_DRILLS.md) — упражнения

### Master plan
- [`../LEARNING_PATH.md`](../LEARNING_PATH.md) — 10-week plan (master)
- [`../PLAN.md`](../PLAN.md) — video pipeline (supporting)

### Reference (read by need)
- [`../../02_reference/roadmap/`](../../02_reference/roadmap/) — 56 теории файлов
- [`../../02_reference/research/`](../../02_reference/research/) — 10 research snapshots
- [`../../02_reference/research/README.md`](../../02_reference/research/README.md) — нумерованный research index
- [`../../INDEX.md`](../../INDEX.md) — master navigation проекта
- [`../../CLAUDE.md`](../../CLAUDE.md) — правила работы с Claude

### Practice
- [`../../03_practice/`](../../03_practice/) — deliverables
- [`../../05_portfolio/`](../../05_portfolio/) — final case studies

## Changelog

- **2026-05-01** — создан как manifest study system. 7 файлов (~2980 строк) operational layer над master LEARNING_PATH. 4 механики: active recall + spaced repetition + deliverable-driven + AI mentor. Decision tree «когда какой файл», setup checklist, mental model для backend-dev (DevOps pipeline аналогия).
