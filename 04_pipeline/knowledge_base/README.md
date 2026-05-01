# 04_pipeline/knowledge_base — финальная база знаний

> 5 cross-KB файлов + 16 per-video карточек + INDEX. Output Phase 2 (Claude Opus 4.7 extraction).

## Структура (после Phase 2)

```
knowledge_base/
├── README.md                       ← ты здесь
├── INDEX.md                        ← каталог 16 видео + топ концепции/инструменты
├── CONCEPTS_ALL.md                 ← ось 1: концепции / ментальные модели
├── EXPERT_OPINIONS_ALL.md          ← ось 2: цитаты экспертов с timestamps
├── WORKFLOWS_ALL.md                ← ось 3: пошаговые процессы
├── PROMPTS_ALL.md                  ← ось 4: дословные промпты
├── TOOLS_ALL.md                    ← ось 5: инструменты с pricing
└── summaries/
    ├── 00_priority_vibe_design.md  ← главное ru-видео (3mMPtWjlefM)
    ├── 01_<slug>.md                ← остальные 15 в порядке metadata
    └── ... × 15
```

**Total expected:** ~5,000-8,000 строк после полного Phase 2 run.

---

## Что в каждом файле

### `INDEX.md` (handcraft after Phase 2)

```markdown
# Каталог 16 видео

| # | ID | Название | Язык | Длит. | Ср. плотность | Саммари | Смотрел? |
|---|----|----------|------|-------|---------------|---------|----------|
| 00 | 3mMPtWjlefM | Vibe Design | ru | 19:54 | 7.5 | [link] | ☐ |
| 01 | JkuHKE_jfeI | Expert UX/UI Designer | en | 19:47 | 6.8 | [link] | ☐ |
| ... |

## Топ-10 кросс-концепций (из CONCEPTS_ALL)
1. AI-augmented workflow (упоминается в 14/16)
2. Figma Make + Code Connect (8/16)
3. Prompt engineering для дизайна (6/16)
4. ...

## Топ-10 инструментов (из TOOLS_ALL)
1. Claude Design (упоминается в 7/16)
2. Figma Make (12/16)
3. v0 by Vercel (5/16)
4. ...

## Recommended viewing order (priority by density × week)
- Week 5-6 (DS context): #2 GcNwDqqoafo, #6 wIAiRK5s1Wk, #12 Dei-1TQJLLo
- Week 7-8 (deep AI): #0★ 3mMPtWjlefM, #1 JkuHKE_jfeI, #4 JMQ0X_si144, #5 xYv4_cTOSNM
- ...
```

---

### `CONCEPTS_ALL.md`

Группировка по темам, sorted by mentions:

```markdown
## AI Workflow

### AI-augmented workflow (70/30 split)
Идея: AI делает 70% groundwork, последние 30% — designer manually polishes
для brand voice, edge cases, motion timing.

**Источники:**
- [3mMPtWjlefM, 02:30]
- [JkuHKE_jfeI, 05:15]
- [GcNwDqqoafo, 01:45]
- ...

### Vibe Design
...
```

---

### `EXPERT_OPINIONS_ALL.md`

Цитаты сгруппированы по темам:

```markdown
## AI как замена дизайнера

- «AI gives 70%, last 30% is craft» — [JkuHKE_jfeI, 12:34]
- «Без foundation AI выдаёт slop» — [Lk0FwLbkw5I, 03:21]
- «Claude Design challenges Figma» — [xYv4_cTOSNM, 08:15]

**Где сходятся:** все согласны, что AI не заменяет, ускоряет.
**Где расходятся:** % automation. Spectrum 50% (skeptics) → 90% (enthusiasts).
```

---

### `WORKFLOWS_ALL.md`

Step-by-step processes:

```markdown
## Figma → Claude Code → Production (DE workflow)

**Источник:** [JMQ0X_si144, 07:30]

**Шаги:**
1. Открыть Figma frame, copy URL
2. В Cursor с Figma MCP plugin: paste URL
3. Prompt: «Implement this design as React component using shadcn/ui»
4. Iterate 2-3 раза
5. Vercel preview deploy

**Инструменты:** Figma MCP, Cursor, Claude Code, shadcn/ui, Vercel
**Промпты:** см. PROMPTS_ALL § Implementation
```

---

### `PROMPTS_ALL.md`

Дословные промпты, категоризированы:

```markdown
## Discovery

### Generate user personas for X product
\`\`\`
Generate 3 detailed user personas for a [PRODUCT TYPE] application...
\`\`\`
- **Источник:** [3mMPtWjlefM, 04:20]
- **Инструмент:** Claude
- **Этап:** Research / Discovery

## Generation

### Convert Figma frame to React component
\`\`\`
Look at the attached Figma frame. Implement as React+Tailwind...
\`\`\`
- **Источник:** [JMQ0X_si144, 09:15]
- **Инструмент:** Cursor + Figma MCP
- **Этап:** Implementation

## Refinement

### Critique design for hierarchy and a11y
...

## Review

### Run accessibility audit
...
```

---

### `TOOLS_ALL.md`

Сводная таблица + per-tool карточки:

```markdown
## Сводная таблица

| Tool | URL | Упоминаний | Видео | Суть | Оценка |
|------|-----|------------|-------|------|--------|
| Figma Make | figma.com/make | 12 | [3mMPtWjlefM, ...] | prompt-to-code в Figma | ✓ |
| Claude Design | anthropic.com | 7 | [xYv4_cTOSNM, ...] | research preview, апр 2026 | ~ |
| ...

## Карточки

### Figma Make

- **URL:** https://www.figma.com/make/
- **Суть** (синтез): Prompt-to-code продукт внутри Figma. Берёт frame + prompt, выдаёт React+Tailwind app. GA с jul 2025.
- **Упоминания:** [3mMPtWjlefM, 02:30], [JMQ0X_si144, 05:15], ... × 12
- **Плюсы:** internal Figma context, Make Kits для DS
- **Минусы:** AI credits жгутся, "generic" output без custom skills
- **Цена:** $16/мес Pro + AI credits
- **Cross-ref:** `02_reference/research/figma_ai_suite.md`
```

---

### `summaries/NN_<slug>.md`

Per-video карточки (формат описан в `../prompts/10_per_video_card.md`).

---

## Использование KB

### Поиск по теме

```bash
cd knowledge_base

# Все упоминания "Figma Make"
grep -l "Figma Make" *.md summaries/*.md

# Все промпты для критики
grep -A 20 "Critique" PROMPTS_ALL.md

# Все цитаты от конкретного speaker
grep -A 2 "Karri Saarinen" EXPERT_OPINIONS_ALL.md

# Workflow для конкретного инструмента
grep -B 1 -A 10 "v0 by Vercel" WORKFLOWS_ALL.md
```

### Re-use в capstone (week 9-10)

KB — это твой knowledge bank для writing case study + designing capstone:
- Цитаты экспертов = supporting quotes для case study
- Workflows = inspiration для твоего process
- Tools = checklist что использовать
- Prompts = ready-to-use templates

---

## Status tracking

В INDEX.md колонка «Смотрел?» отмечается через checkbox по мере прохождения weeks LEARNING_PATH:

```markdown
| 00 | 3mMPtWjlefM | Vibe Design | ru | 19:54 | 7.5 | [link] | ☑ 2026-06-15 |
```

Цель: топ-5 plus priority `3mMPtWjlefM` смотрятся живьём в `1.25×` с saved card перед глазами.

---

## Quality gates

KB готов к use если:

- [ ] Все 16 cards в `summaries/` созданы
- [ ] 5 cross-KB файлов созданы
- [ ] INDEX.md handcrafted
- [ ] Verification §7 в `01_plan/PLAN.md` пройдена (≥4/5 цитаты, ≥4/5 промпты verify)
- [ ] Counter «нет данных» < 10 во всех файлах

Если что-то не выполнено — re-run Phase 2 с уточнениями.

---

## Cross-references

- [`../README.md`](../README.md) — pipeline overview
- [`../prompts/README.md`](../prompts/README.md) — как заполнить эту папку
- [`../scripts/README.md`](../scripts/README.md) — Phase 1 scripts
- [`../../01_plan/PLAN.md`](../../01_plan/PLAN.md) — master plan
- [`../../01_plan/LEARNING_PATH.md`](../../01_plan/LEARNING_PATH.md) — какое видео когда смотреть
