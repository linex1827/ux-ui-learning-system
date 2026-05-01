
# design — Rules for Claude

> Knowledge base (not code) для перехода backend-dev (10 yrs) → middle/senior UX/UI designer. 56-файловый roadmap + 3 master docs + 5 research. Русский, плотный, без AI-slop.

## BEFORE ANY CONTENT CHANGE
1. **READ** существующий файл перед редактированием. Roadmap связан крест-накрест через `../N_section/file.md` — ломая один, ломаешь ссылки.
2. **Сохраняй формат** siblings: TL;DR → нумерованные `##` → theory/practice/tools/red flags → Further reading (URLs) → Cross-references → Changelog.
3. Меняй **только** что попросили. Не правь соседние файлы «заодно».

## PROHIBITED

- **AI-slop intros.** Не «В современном мире…», «В эпоху AI…», «Дизайн — это искусство…».
  ```markdown
  # WRONG                                    # RIGHT
  ## 1. Введение                             ## TL;DR
  В современном мире дизайн...               3-5 строк сути. Потом нумерованные секции.
  ```

- **Смешивать языки.** Весь контент русский. Английский допустим только: термины в скобках (`affordance (подсказка)`), URL, цитаты книг, код.

- **Эмодзи** в roadmap/research/master-docs. Допустимы только в sessions/ и CLAUDE.md если явно просят.

- **Относительные даты.** Не «на прошлой неделе», «сегодня». Только ISO: `2026-04-20`.

- **Длина < 400 или > 800 строк** в roadmap-файле. Target: 400–700. Короче — мелко, длиннее — дробить.

- **Нарушать cross-references.** Переименовываешь файл → grep по 02_reference/, 01_plan/LEARNING_PATH.md, 01_plan/PLAN.md, обнови все ссылки.

- **Code blocks без языка.** Всегда ` ```bash `, ` ```python`, ` ```markdown`.

## REQUIRED

- **Changelog в конце** каждого roadmap-файла: `- 2026-04-20 — создан` (или `— обновлён: причина`).
- **Cross-references** в каждом roadmap-файле: 2–4 ссылки на sibling файлы по относительному пути.
- **URLs в Further reading.** Минимум 3–5 реальных: NN/g, Smashing, книги, docs инструментов.
- **Seniority markers** `✓/~/—` в матрицах (обязательно / желательно / не ожидается).
- **Confidence markers** на спорных утверждениях: `<!-- CONFIDENCE: MEDIUM — inferred -->`.

## PROJECT STRUCTURE

```
design/
├── CLAUDE.md, INDEX.md, README.md              ← root entry points
├── .claude/                                    ← rules/, hooks/, settings.local.json
├── docs_claude/                                ← архив: architecture/, business/, sessions/, reports/
│
├── 01_plan/                                    ← LEARNING_PATH.md, PLAN.md (master docs)
├── 02_reference/
│   ├── roadmap/                                ← 56 файлов UX/UI теории (11 секций)
│   └── research/                               ← 6 файлов: 5 snapshots + UI_UX_AI_TOOLS_2026
├── 03_practice/                                ← еженедельные deliverable (пусто до Week 1)
├── 04_pipeline/                                ← scripts/, prompts/, raw/, knowledge_base/ (PLAN.md data)
└── 05_portfolio/                               ← полированные case studies (пусто до week 10)
```

- **Master docs** (`01_plan/LEARNING_PATH.md`, `01_plan/PLAN.md`, `02_reference/research/UI_UX_AI_TOOLS_2026_RESEARCH.md`) — редактируются только по явному запросу. Они — «источник истины» для roadmap.
- **02_reference/roadmap/** — ок редактировать/дополнять; соблюдать формат и cross-refs.
- **02_reference/research/** — обновлять при изменении инструментов (Figma AI, Claude, Stitch). Датированный snapshot.
- **03_practice/** — сюда кладёшь свою работу по неделям (Figma файлы, скриншоты, заметки).
- **04_pipeline/** — данные пайплайна из PLAN.md (пусто до запуска).
- **05_portfolio/** — финальные case studies к неделе 10.

## INVARIANTS

1. **Master docs ≫ roadmap ≫ research.** Конфликт фактов → master docs побеждают.
2. **Roadmap self-contained.** Каждый файл читается без других; cross-refs для углубления, не для понимания базового.
3. **User target = middle/senior за 10 недель.** Не junior-дружелюбность, не senior-архитектурная глубина. Пишешь для backend-dev с 10 лет опыта.
4. **Apr 2026 as-of.** Все «сейчас», «currently», «actually» = апрель 2026. Более свежий факт → обновить с меткой `<!-- UPDATED: YYYY-MM-DD -->`.
5. **Changelog — единственная история.** Git не используется. Изменения фиксируются в Changelog-секции файла.

## DO NOT RATIONALIZE

| Excuse | Why it's wrong |
|--------|----------------|
| «Это небольшое изменение» | В roadmap-файле 400+ строк плотного текста. Правка одной цифры на strike-through в матрице ломает матрицу дальше. Читай весь файл. |
| «Добавлю cross-ref позже» | «Позже» не настанет. Добавь сейчас или не меняй структуру. |
| «Стандартный паттерн, Claude знает» | Всё равно цитируй file:line. Будущий Claude не помнит эту сессию. |
| «Я сократил — лучше читается» | Target 400–700 строк задан. Короче — пустота, потеря ценности. Не режь ради cosmeticности. |
| «AI-инструмент изменился, перепишу целиком» | Не целиком — обновляй `<!-- UPDATED -->` точечно, сохраняя структуру. |

## ОБЯЗАТЕЛЬНОЕ ОБНОВЛЕНИЕ ЗНАНИЙ

**Триггеры:**
- Найден устаревший факт (инструмент изменил цену/функции) → обновить в `02_reference/research/` + `02_reference/roadmap/07_tools_stack` + `02_reference/roadmap/08_ai_era` (если в 2+ местах).
- Добавлен новый файл в roadmap → обновить `02_reference/roadmap/README.md` (структура + статус) и `02_reference/roadmap/00_ROADMAP_OVERVIEW.md` (матрица если нужна).
- Пользователь прошёл неделю LEARNING_PATH и что-то узнал → `memory/feedback_*.md` (fresh insight) + обновить соответствующий roadmap-файл + deliverable в `03_practice/week_*/`.

**Decision tree:**
```
Факт изменился?               → обновить везде где упомянут (grep сначала)
Новая глава/секция?           → 02_reference/roadmap/README.md + 00_ROADMAP_OVERVIEW.md
Pitfall при практике?         → 02_reference/roadmap/{section}.md red flags + memory/feedback
Инструмент устарел?           → 02_reference/research/{tool}.md + <!-- UPDATED --> в roadmap
Week deliverable готов?       → 03_practice/week_NN_*/ + memory/project_current_state
```

**Сохранение сессии:** `/save-session` в конце значимой работы.

## SELF-CHECK

- [ ] Прочитал файл перед редактированием?
- [ ] Формат TL;DR → секции → Further reading → Cross-refs → Changelog сохранён?
- [ ] Cross-references не сломаны?
- [ ] Changelog обновлён с причиной?
- [ ] 400–700 строк соблюдены (для roadmap)?
- [ ] AI-slop отсутствует?
