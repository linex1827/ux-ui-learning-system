# 06 — Known Issues & Gotchas

## TL;DR

Проект молодой (apr 2026). Knowngotchas: не git, `02_reference/research/` snapshot'ы устаревают, watchdog рушит sub-agents при 10+ больших файлов, сross-refs легко сломать при переименованиях.

## 1. Отсутствие git

**Статус:** проект НЕ инициализирован как git-репо.

**Следствие:**
- История изменений — только через Changelog-секции файлов
- `git` команды упадут
- Нет возможности `git diff` для review
- Нет pre-commit hooks

**Рекомендация (НЕ делать без запроса):**
- Инициализировать git — только по явному запросу пользователя.
- Если инициализируется: `git init`, `.gitignore` (node_modules, .DS_Store, raw/, knowledge_base/*.mp3), первый commit текущего состояния.

## 2. 02_reference/research/ snapshot'ы устаревают быстро

**Проблема:** 02_reference/research/ — датированные срезы apr 2026. AI-инструменты меняются каждые 2–4 недели.

**Сигналы устаревания:**
- Цена инструмента изменилась (Figma Pro, Claude)
- Feature вышел из beta / наоборот исчез
- Вышла новая версия модели (Whisper v4, GigaAM-v4)
- Публично объявлен deprecation

**Что делать:**
1. Обновить `02_reference/research/{tool}.md` (Changelog + `<!-- UPDATED -->` маркеры)
2. `grep -r "ToolName" 02_reference/roadmap/` — где упомянут
3. Обновить минимум:
   - `02_reference/roadmap/07_tools_stack/` (если инструмент)
   - `02_reference/roadmap/08_ai_era/` (если AI)
   - `UI_UX_AI_TOOLS_2026_RESEARCH.md` если в master docs упомянут

**Red flag:** если 02_reference/research/ не обновлялся > 2 месяцев — запросить у пользователя подтверждение актуальности.

## 3. Sub-agent watchdog (600s no-progress)

**Инцидент 2026-04-20 (Session 001):** агент, пишущий 11 roadmap-файлов по 400–700 строк, упал с `Agent stalled: no progress for 600s`.

**Диагноз:** слишком большой batch — вероятно, агент «застрял» на одном из файлов (долгое Write). Watchdog не получил сигнала 10 минут.

**Правило:** ≤7 файлов на агента для roadmap-размера (400–700 lines/file). Если больше — разбить.

**Проверенный паттерн:**
- 7 агентов × 5–9 файлов = OK (6 из 7 завершились успешно)
- 1 агент × 11 файлов = stall

**Recovery:** при stall'е — проверить что реально написано (`ls`), запустить меньший агент на остаток.

## 4. Cross-references ломаются молча

**Проблема:** Markdown `[text](path)` не валидируется. Переименование файла → старые ссылки битые без ошибки.

**Detection:**
```bash
# Все cross-refs
grep -rn "\.\./[0-9][0-9]_" 02_reference/roadmap/ | head -50

# Таргеты файлов (проверить что существуют)
grep -rho "\.\./[0-9][0-9]_[a-z_]*/[0-9][0-9]_[a-z_]*\.md" 02_reference/roadmap/ | sort -u
```

**Правило:** при переименовании/перемещении файла — `grep -r "old_name"` по всему репо перед commit'ом (mentally, так как git нет).

## 5. Changelog не обновляется по привычке

**Симптом:** все 56 roadmap-файлов имеют Changelog только `2026-04-20 — создан`. Через месяц часть будет обновлена, но запись не появится.

**Правило:** если меняешь файл — добавь строку в Changelog **до** выхода из файла. Не «потом».

## 6. 01_plan/LEARNING_PATH vs roadmap рассинхрон

**Риск:** 01_plan/LEARNING_PATH ссылается на «02_reference/roadmap/04/01_typography.md». Если файл переименуется/разделится — 01_plan/LEARNING_PATH укажет в никуда.

**Red flag:** при структурных изменениях в roadmap (новые секции, переименования) — обязательно `grep 01_plan/LEARNING_PATH.md` на упоминания.

## 7. 01_plan/PLAN.md не выполнен

**Статус apr 2026:** пайплайн описан, но не запущен. `raw/`, `knowledge_base/`, `scripts/` директории не существуют.

**Последствия:**
- Ссылки на «transcripts of video N» в 01_plan/LEARNING_PATH нет бэкинга
- Видео смотрятся живьём пока без knowledge base

**Что делать при запросе запустить:**
- Предупредить что ~30 мин фона + ~2 ГБ места
- GigaAM-v3 для русского требует отдельной установки
- Опробовать на 1 видео (priority `3mMPtWjlefM`) прежде чем все 16

## 8. Master docs = single source of truth

**Гатча:** если факт противоречит между master docs (01_plan/LEARNING_PATH/PLAN) и 02_reference/roadmap/ — master docs правы. Roadmap обновить.

**Пример:** 01_plan/LEARNING_PATH использует Claude Pro $20 → если в `02_reference/roadmap/07_tools_stack/01_stack_by_seniority.md` указано $30 — это ошибка roadmap, чинить там.

## 9. Permissions могут не подтягиваться без рестарта

**Инцидент Session 001:** обновление `.claude/settings.local.json` с новыми permissions — sub-agents всё равно упирались в пермишны до `/permissions` reload.

**Workaround:** после изменений в settings.local.json — `/permissions` → dismiss, или `/exit` → restart.

## 10. Russian cyrillic encoding quirks

**Потенциальная гатча:** некоторые утилиты (grep, awk) могут не корректно работать с Cyrillic при `LC_ALL=C`.

**Пока:** не встречалось. Если обнаружится — документировать тут.

## 11. Пустые папки выглядят как «abandoned project»

**Инцидент 2026-05-01 (Session 004):** пользователь спросил *«03_practice 04_pipeline 05_portfolio почему эти папки пустые??? проект не полный чтоле???»*. Папки имели только `.gitkeep`. По дизайну они для user-content (заполняются по weeks LEARNING_PATH), но visually выглядят abandoned.

**Решение:** даже если папка by design пустая для user-content — **infrastructure должна присутствовать**:
- README.md с описанием purpose + workflow
- Templates (для случаев когда user будет создавать contents)
- Executable scripts (если PLAN.md описывает их в markdown blocks — extract в реальные `.sh` файлы)

**Red flag:** любая папка в `01_plan/`, `03_practice/`, `04_pipeline/`, `05_portfolio/`, `06_izde_workflow/` без README — её при следующем session add.

**Применено в session 004:** 26 файлов infrastructure (READMEs, journal templates, weekly READMEs, executable scripts, portfolio templates) для 3 «пустых» папок.

## Red flags (systemic issues)

- Если 3+ файла roadmap без Changelog-обновлений после месяца работы → тренд игнорирования
- Если ≥5 cross-refs битые → перегруппировка структуры нужна
- Если 02_reference/research/ один файл сильно расходится с master doc → рассинхрон растёт
- **Если папка содержит только `.gitkeep` и не имеет README → infrastructure missing** (см. issue #11)

## Cross-references
- `.claude/rules/02-content-conventions.md` — формат, который легко сломать
- `.claude/rules/05-workflow.md` — рабочие паттерны
- `docs_claude/project/issues/` — сюда же append новые issues

## Changelog
- 2026-04-20 — создан при онбординге (Session 001). Задокументированы 10 known issues на момент завершения roadmap batch.
- 2026-05-01 — добавлен issue #11 «Пустые папки выглядят как abandoned project» (Session 004 trigger: пользователь воспринял пустые 03/04/05 как незавершённый проект, infrastructure фиксы).
