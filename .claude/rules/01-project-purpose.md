# 01 — Назначение проекта

## TL;DR

Персональная knowledge base для перехода **backend-инженер (10 лет) → уверенный middle/senior UX/UI designer** за 10 недель. Три документа оркестрируют всё: LEARNING_PATH (план), PLAN (пайплайн 16 видео), roadmap/ (теория).

## 1. Цель проекта

Получить к концу недели 10:
- 3–5 проектов в портфолио
- Собственная мини design-system
- Уверенная работа в Figma + Claude Design + Figma Make
- Понимание UX-принципов и WCAG 2.1 AA

**Что этот проект НЕ даёт:** senior-уровень (для этого нужны продуктовые итерации с реальными пользователями), иллюстрация/моушн/брендинг глубоко, профессиональный UX research.

## 2. Архитектура знаний

```
Master layer (WHY)               Reference layer (WHAT)         Practice layer (HOW)
┌──────────────────────┐         ┌──────────────────────┐       ┌──────────────────────┐
│ 01_plan/LEARNING_PATH.md     │──uses──▶│ roadmap/ (56 files)  │       │ 01_plan/PLAN.md              │
│ (10-week plan)       │         │ (11 sections)        │       │ (16 videos pipeline) │
└──────────────────────┘         └──────────────────────┘       └──────────────────────┘
                                          ▲                              │
                                          │                              │
                                 ┌────────┴───────┐                     │
                                 │ research/      │◀────updates──────────┘
                                 │ (5 snapshots)  │
                                 └────────────────┘
```

- **01_plan/LEARNING_PATH.md** — по неделям. Каждая ссылается на конкретные roadmap-файлы.
- **01_plan/PLAN.md** — технический процесс (yt-dlp + MLX-Whisper + GigaAM + Claude Opus 1M ctx).
- **roadmap/** — справочник. Каждый файл 400–700 строк плотной теории + практики.
- **research/** — датированные snapshot'ы AI-инструментов (apr 2026).

## 3. Что в каждом слое

| Слой | Файл | Роль | Edit-friendly? |
|------|------|------|----------------|
| Master plan | `01_plan/LEARNING_PATH.md` | 10-недельный ритм с deliverable | ⚠️ только по запросу |
| Master pipeline | `01_plan/PLAN.md` | Транскрипция + KB extraction | ⚠️ только по запросу |
| Master research | `02_reference/research/UI_UX_AI_TOOLS_2026_RESEARCH.md` | Глобальный обзор AI-дизайн-инструментов | ⚠️ только по запросу |
| Reference | `02_reference/roadmap/*/*.md` | 56 файлов теории | ✅ можно дополнять |
| Snapshot | `02_reference/research/*.md` | AI-ландшафт на apr 2026 | ✅ обновлять при изменениях |
| Config | `CLAUDE.md`, `.claude/rules/` | Правила для агента | ✅ update по feedback |
| Archive | `docs_claude/` | Глубокие отчёты, sessions | ✅ append-only |

## 4. Кто пользователь

- Backend-dev, ~10 лет опыта (Go/Python/TS)
- Знает Claude Code, уже использовал для проектов
- Хочет не полу-дизайнера, а конкретно **middle→senior** уровень
- Готов 10–12 часов в неделю × 10 недель
- **НЕ** дизайнер с нуля — умеет разбираться в системах быстро
- Email: `izdeapps@gmail.com`

## 5. Что «готово» означает

**Готовые артефакты (apr 2026):**
- ✅ LEARNING_PATH (10 недель расписано)
- ✅ PLAN (пайплайн 16 видео описан, ещё не запущен)
- ✅ Research snapshot (5 файлов: ASR, Claude, Figma AI, Stitch, video understanding)
- ✅ Roadmap 56 файлов (все 11 секций заполнены)
- ✅ Master research UI_UX_AI_TOOLS_2026 (1099 строк обзор)

**НЕ готово:**
- ❌ Транскрипция 16 видео (PLAN описан, не выполнен)
- ❌ Knowledge base extraction (будет после транскрипции)
- ❌ Практика (недели 1–10 ещё не начались)

## 6. Взаимосвязи

- **LEARNING_PATH недели 3–10** → ссылаются на видео из PLAN по ID
- **LEARNING_PATH** → ссылается на `02_reference/roadmap/` секции per week
- **roadmap cross-references** → внутри roadmap/ через `../N_section/file.md`
- **research/** → используется в `roadmap/07_tools_stack/` и `roadmap/08_ai_era/`
- **02_reference/research/UI_UX_AI_TOOLS_2026_RESEARCH.md** → база для research/ snapshots

Если меняешь что-то в master docs — grep по проекту: скорее всего ссылается 2–5 мест.

## 7. Red flags при работе

- Редактирование master docs без запроса пользователя
- Добавление файлов в roadmap без обновления `roadmap/README.md` и `00_ROADMAP_OVERVIEW.md`
- Перевод на английский (проект русскоязычный)
- Уход от формата sibling-файлов ради «упрощения»
- Пропуск Changelog-секции в новых файлах

## Cross-references
- `.claude/rules/02-content-conventions.md` — формат roadmap-файлов
- `.claude/rules/03-knowledge-structure.md` — детальная карта репо
- `.claude/rules/04-user-profile.md` — бэкграунд пользователя

## Changelog
- 2026-04-20 — создан при онбординге (Session 001)
