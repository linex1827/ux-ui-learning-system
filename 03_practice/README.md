# 03_practice — твоя работа по неделям

> Здесь живёт **твой output**: deliverables, журналы, drill результаты. Не теория (она в `02_reference/`), не план (он в `01_plan/`). Здесь — реальные Figma файлы, скриншоты, Loom walkthroughs, case study drafts.

## TL;DR

5 weekly subdirs + 1 journal subdir. Каждая неделя — README с целями + slot для files. Journal — 3 markdown трекинга (active recall + daily reflection + critique log).

**Правило:** в эту папку клади **только твоё**. Reference материалы остаются в `02_reference/`. Финальные case studies переходят в `05_portfolio/` к week 10.

---

## Структура

```
03_practice/
├── README.md                              ← ты здесь
├── journal/                               ← персистентные журналы
│   ├── README.md
│   ├── active_recall.md                   ← spaced repetition log
│   ├── daily.md                           ← daily reflection
│   └── critique_log.md                    ← ADPList + Claude critique
│
├── week_01_02_visual_fundamentals/        ← weeks 1-2
│   ├── README.md                          ← week goals + deliverable spec
│   ├── (твои Figma files / screenshots / Loom links)
│   └── (template files автоматически тебя ведут)
│
├── week_03_04_typography_color/           ← weeks 3-4
│   └── README.md
│
├── week_05_06_design_systems/             ← weeks 5-6
│   └── README.md
│
├── week_07_08_ux_flow_ai/                 ← weeks 7-8
│   └── README.md
│
└── week_09_10_capstone/                   ← weeks 9-10
    └── README.md
```

---

## Workflow по неделям

### Понедельник (week kickoff)

1. Открыть `01_plan/study_system/PROGRESS_TRACKER.md` § текущая неделя
2. Открыть `03_practice/week_NN_*/README.md` (этот weekly README)
3. Создать subfolder для текущего deliverable (например, `week_01_02_visual_fundamentals/redesign_v1/`)
4. Update `journal/daily.md` — что планируется на неделю

### Daily

1. `journal/daily.md` — 1-2 строки про today
2. После каждого reading — 3 вопроса в `journal/active_recall.md`
3. Drill результаты — `week_NN_*/drills/<drill_name>/`

### Конец недели (Sunday)

1. Финализировать deliverable в `week_NN_*/deliverable_final/`
2. Loom walkthrough → save link в weekly README
3. Self-critique в `journal/critique_log.md`
4. Push к ADPList ментору если scheduled
5. Update `01_plan/study_system/PROGRESS_TRACKER.md` checkboxes

### Week 10 — переход в portfolio

Финальный capstone из `week_09_10_capstone/` копируется в `05_portfolio/capstone_<slug>/` с polishing.

---

## Что класть / не класть

### ✅ Класть в `03_practice/`

- `.fig` файлы / Figma file links (paste в README)
- Screenshots / GIFs
- Loom video links
- Markdown journal entries
- Drill results (отдельные small files / screenshots)
- Self-critique notes
- Pre-capstone iterations

### ❌ Не класть в `03_practice/`

- Reference материалы (это в `02_reference/`)
- Pipeline data (это в `04_pipeline/raw/`)
- Финальные portfolio-ready case studies (это в `05_portfolio/`)
- Master plans (это в `01_plan/`)
- Mobbin screenshots без аннотаций (это noise — храни только то, что использовал в дизайне)

---

## Storage capacity

Эта папка может вырасти до **2-5 ГБ** к week 10:
- Figma files обычно <100 МБ каждый
- Screenshots / GIFs / Loom local — основной объём
- При git init обязательно `.gitignore` для `*.fig`, `*.png`, `*.mp4`

---

## Frequency template

Per week ожидается:

- **README.md weekly** — обновляется в понедельник + воскресенье
- **3-7 design files** (.fig)
- **5-15 screenshots** (in PNG / before-after pairs)
- **1 Loom walkthrough** (3-5 мин)
- **5-10 journal entries**
- **1 ADPList session notes** (each 2 weeks)

Если у тебя меньше 50% этих artifacts на week — ты пользуешься `03_practice/` как пассивный storage. Re-read `01_plan/study_system/METHODOLOGY.md` §1.3 (deliverable-driven).

---

## Cross-references

- [`../01_plan/LEARNING_PATH.md`](../01_plan/LEARNING_PATH.md) — что делать каждую неделю
- [`../01_plan/study_system/PROGRESS_TRACKER.md`](../01_plan/study_system/PROGRESS_TRACKER.md) — где отмечать прогресс
- [`../01_plan/study_system/PRACTICE_DRILLS.md`](../01_plan/study_system/PRACTICE_DRILLS.md) — конкретные упражнения
- [`../05_portfolio/`](../05_portfolio/) — куда переезжают финальные case studies

## Changelog

- **2026-04-20** — папки созданы (.gitkeep), пустые до week 1.
- **2026-05-01** — добавлен README + 5 weekly READMEs + journal/ infrastructure. Готово к заполнению.
