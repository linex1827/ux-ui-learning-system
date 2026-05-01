# 05 — Workflow: как работать с этим репо

## TL;DR

Параллельные sub-agents для больших задач (roadmap-file batch). `ScheduleWakeup`/CronCreate НЕ использовать. `/save-session` в конце значимой работы. Master docs — read-first, edit только по запросу.

## 1. Типовые операции

### Писать новый roadmap-файл
1. Read sibling-файл из той же секции — брать структуру за референс
2. Target: 400–700 строк (см. `02-content-conventions.md`)
3. Обязательные секции: TL;DR, numbered, Further reading (3–5 URL), Cross-references (2–4), Changelog
4. Обновить `02_reference/roadmap/README.md` + `00_ROADMAP_OVERVIEW.md` если добавляется новый файл

### Обновить существующий roadmap-файл
1. Read полностью (Edit без Read упадёт)
2. Changelog — новая строка с датой и причиной
3. `grep -r "pattern" 02_reference/roadmap/` — если меняешь факт, проверь где ещё упомянут
4. Cross-references — не ломать

### Обновить 02_reference/research/
1. 02_reference/research/*.md — снепшоты на apr 2026. При изменении:
   - Дата в заголовке / Changelog
   - Cross-check: `02_reference/roadmap/07_tools_stack/`, `02_reference/roadmap/08_ai_era/` — обновить там тоже
   - `<!-- UPDATED: YYYY-MM-DD -->` маркер на изменённых абзацах

### Запуск параллельных агентов
Проверенный паттерн для batch-работы (создание roadmap был выполнен так):
- 6–7 агентов параллельно OK, 1 стальнул при 11 файлах → разбил на 2×5
- Ориентир: **≤7 файлов на агента** чтобы не упираться в watchdog
- Каждый агент: self-contained prompt с reference-файлами для style, полным списком задач, form требований
- `run_in_background: true` для длинных (15+ мин) задач

### Запуск 01_plan/PLAN.md пайплайна
**Не автоматизировано из Claude Code** (нужен yt-dlp + MLX локально).
Пользователь запускает сам: `./scripts/02_batch_transcribe.sh`.
Claude помогает: написать скрипты, разобрать metadata.json, извлечь KB через Opus 1M ctx.

## 2. Что делать, если пользователь просит «X»

| Запрос | Действие |
|--------|----------|
| «Добавь секцию про Y» в roadmap | Agent 1 sub-file (один). Обновить README + OVERVIEW. |
| «Обнови research про Figma» | Read 02_reference/research/figma_ai_suite.md → grep roadmap → обновить везде. Changelog. |
| «Сделай полный roadmap по теме Z» | Splits: 1 agent per 5–7 файлов, background. Проверка после. |
| «Переведи X на английский» | **Уточнить.** Проект русский. |
| «Давай начнём неделю 3» | Read 01_plan/LEARNING_PATH.md неделя 3 → подготовить deliverable template, ссылки на roadmap-файлы. |
| «Транскрибируй видео Y» | Проверить 01_plan/PLAN.md стек. Написать команду для пользователя (интерактивный запуск `! yt-dlp...`). |
| «Сохрани прогресс» | `/save-session` (создаёт sessions/YYYY-MM-DD/session_NNN.md + обновляет index). |

## 3. Паттерны НЕ использовать

- **CronCreate / ScheduleWakeup для автопоследовательности** — это knowledge project, не live system.
- **TodoWrite для мелких задач** — используется для многошаговых (3+ step) задач.
- **Изменения master docs без запроса** — LEARNING_PATH, PLAN, UI_UX_AI_TOOLS_2026 редактируются только по явному запросу.
- **Git commits** — репо не инициализирован, git-команды не использовать.

## 4. Коммуникация

### Обновления во время долгой работы
- Одно предложение перед tool call
- Финальное summary ≤100 слов
- Прогресс через TaskCreate/TaskUpdate (если работа 3+ шагов)

### Когда молчать
- Серия параллельных reads
- Подряд простые edits
- Ожидание background-агентов

### Когда подробно
- Trade-off при архитектурном решении
- Что-то сломалось / нужно решение
- Завершение крупной работы — краткий отчёт

## 5. Сохранение сессии

Триггеры для `/save-session`:
- Крупная работа завершена (roadmap batch, research update, пайплайн запущен)
- Обнаружено что-то non-trivial (конфликт источников, изменение инструмента)
- Пользователь просит «сохрани»
- Конец разговора если был значимый прогресс

**НЕ сохранять:**
- После каждого мелкого edit
- После одного вопроса/ответа
- Ad-hoc без изменений в репо

## 6. Memory

Когда обновлять memory:
- Новый feedback / предпочтение → `memory/feedback_*.md`
- Изменилось состояние (branch, деплой) → `memory/project_current_state.md`
- Вскрылась гатча → `memory/project_undocumented.md`
- Пользователь раскрыл новое о себе → `memory/user_*.md`

Memory **НЕ для:**
- Кода и паттернов, выводимых из файлов проекта
- Git history (её нет, но даже если бы была)
- Секретов (никогда)
- Сессионных деталей (идут в docs_claude/sessions/)

## 7. Что проверить перед завершением сессии

- [ ] Все touched файлы соблюдают формат (см. `02-content-conventions.md`)?
- [ ] Cross-references не сломаны? (`grep -r '\.\./\\d\\d_' 02_reference/roadmap/`)
- [ ] Changelog обновлён на touched файлах?
- [ ] README roadmap соответствует реальному количеству файлов?
- [ ] Master docs не тронуты без разрешения?
- [ ] Значимая работа → sessions/ создана?

## Cross-references
- `.claude/rules/02-content-conventions.md` — что значит «соблюдать формат»
- `.claude/rules/06-known-issues.md` — известные гатчи
- `docs_claude/sessions/README.md` — журнал сессий

## Changelog
- 2026-04-20 — создан при онбординге (Session 001)
