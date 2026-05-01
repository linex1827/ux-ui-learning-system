# ROADMAP_INVENTORY — детали 56 файлов

**As of:** 2026-04-20 (Session 001)

## Сводная статистика

| Metric | Value |
|--------|-------|
| Всего файлов | 56 |
| Секций | 11 |
| Общий объём | ~30400 строк |
| Средняя длина файла | ~540 строк |
| Диапазон длины | 332–735 строк |
| Target | 400–700 строк |
| Off-target (< 400) | ~5 файлов (в 01_foundation и 06_accessibility) |

**Off-target объяснение:** foundation-темы (роли, DT frameworks) компактны по природе; a11y 01/02 плотнее сжаты из-за обзорности. Ниже 400 не критично если тема раскрыта.

## Распределение по секциям

```
01 Foundation      █████                5 files / ~2100 lines
02 UX Research     █████                5 files / ~2600 lines
03 UX Design       ███████              7 files / ~4260 lines ← крупнейшая
04 UI Design       ██████               6 files / ~3200 lines
05 Design Systems  █████                5 files / ~2700 lines
06 Accessibility   ████                 4 files / ~1800 lines
07 Tools Stack     ██████               6 files / ~3000 lines
08 AI Era          ████                 4 files / ~2200 lines
09 Workflow        █████                5 files / ~2500 lines
10 Specializations █████                5 files / ~2300 lines
11 Career          ████                 4 files / ~1800 lines
```

## Cross-reference plexus

Каждый roadmap-файл имеет 2–4 cross-refs. Суммарно ~150+ связей. Типичные паттерны:

- `01_foundation/*` → базовый слой, reference из `03_ux_design/`, `04_ui_design/`, `06_accessibility/`
- `02_ux_research/*` → reference из `03_ux_design/` (IA, flows, onboarding)
- `05_design_systems/*` ↔ `04_ui_design/` + `06_accessibility/` + `07_tools_stack/` (tokens, Figma)
- `07_tools_stack/*` → reference из `08_ai_era/` + `09_workflow/`
- `08_ai_era/*` → самый cross-ref'нутый (AI прошивает всё)
- `11_career/*` → references into almost every section (portfolio показывает всё)

## Seniority coverage

Распределение файлов по целевой аудитории (по матрице в 00_ROADMAP_OVERVIEW.md):

| Level | Файлов критичных (✓) | Файлов желательных (~) |
|-------|---------------------|------------------------|
| Junior | ~15 | ~15 |
| Middle | ~40 | ~15 |
| Senior | ~55 | ~5 |
| Lead | ~56 | — |

Junior перекрывается первыми 30% (foundation + базовый UI/UX). Lead требует всё + governance (05/04, 08/04, 09/02).

## Видео из PLAN.md по roadmap-секциям

Соответствие видео → секция теории:

| Видео ID | Неделя | Фокус темы | Roadmap секция |
|----------|--------|-----------|----------------|
| 1ClbYm_mgpk | 3–4 | AI Tools workflow 2026 | 08_ai_era/01 |
| IICzWZjEZtQ | 3–4 | Workflow changed by AI | 08_ai_era/01 |
| GcNwDqqoafo | 5–6 | Ultimate AI workflow | 08_ai_era/01, 08_ai_era/02 |
| wIAiRK5s1Wk | 5–6 | UX Pilot demo | 07_tools_stack/04 |
| Dei-1TQJLLo | 5–6 | AI tricks | 08_ai_era/02 |
| 3mMPtWjlefM ★ | 7–8 | Vibe Design (Figma+Codex, RU) | 08_ai_era/04 |
| JkuHKE_jfeI | 7–8 | Full AI workflow | 08_ai_era/01 |
| JMQ0X_si144 | 7–8 | Claude Code for design | 08_ai_era/03 |
| xYv4_cTOSNM | 7–8 | Claude Design websites | 08_ai_era/03 |
| Lk0FwLbkw5I | 7–8 | Top 3 AI models | 08_ai_era/01 |
| aYjKZS9WD7w | 9–10 | Generate UI faster | 08_ai_era/02 |
| dBFOLQf4JsA | 9–10 | New AI UX tools | 07_tools_stack/04, 08_ai_era/01 |
| 19bVwESg7TU | 9–10 | Design UI in 6 min | 08_ai_era/02 |
| wb44fMU6SIM | 9–10 | AI design review | 08_ai_era/01 |
| FDPyLP6D-cs | 9–10 | UX Pilot + Figma | 07_tools_stack/04 |
| 11ixIV656X0 | 9–10 | New UX tools | 07_tools_stack/03, 07_tools_stack/04 |

**Вывод:** roadmap секции 07_tools_stack и 08_ai_era наиболее совпадают с видео-корпусом. KB extraction (PLAN phase 3) будет больше всего обновлять именно эти секции.

## Quality assessment

Оценка по критериям формата:

| Критерий | Файлов OK | Файлов under | Комментарий |
|----------|-----------|--------------|-------------|
| TL;DR присутствует | 56/56 | 0 | ✅ |
| Нумерованные секции | 56/56 | 0 | ✅ |
| Further reading с URL | 56/56 | 0 | ✅ |
| Cross-references (2+) | 56/56 | 0 | ✅ |
| Changelog 2026-04-20 | 56/56 | 0 | ✅ |
| Длина в 400–700 | ~51/56 | ~5 | Foundation/a11y короче |

## Known gaps в roadmap

Не сознательные решения, не баги:

1. **Нет файла про copywriting / microcopy** — покрывается частично в `03_ux_design/05_forms_inputs` (error messages) и `03_ux_design/07_onboarding`. Если критично — отдельный файл в 04 или 03.
2. **Нет отдельного про design ops** — распылено между `05_design_systems/04_documentation_governance` и `09_workflow/*`.
3. **Animation theory** — покрыто в `07_tools_stack/06_motion_rive_lottie`, но в теоретической части (04_ui_design) нет отдельного файла про motion principles.
4. **3D / Spline** — вскользь в `04_ui_design/05_iconography_imagery`. Отдельного файла нет (узкая специализация).

Решение пользователя — дополнять при необходимости.

## Maintenance triggers

Когда нужно пересматривать файл:

| Trigger | Affected files |
|---------|---------------|
| AI-инструмент изменился | 07_tools_stack/*, 08_ai_era/*, research/* |
| WCAG обновился | 06_accessibility/01 |
| Figma выпустил feature | 07_tools_stack/02, 07_tools_stack/05 |
| Claude выпустил новое | 08_ai_era/03, research/claude_ecosystem.md |
| Пользователь прошёл неделю | Соответствующие секции по LEARNING_PATH |

## Cross-references
- `PROJECT_STRUCTURE.md` — общая карта
- `../business/LEARNING_GOALS.md` — зачем roadmap в такой конфигурации
- `../../../02_reference/roadmap/README.md` — живая версия статусов

## Changelog
- 2026-04-20 — создан при онбординге (Session 001). Зафиксированы 56 файлов, матрица видео↔секция, known gaps.
