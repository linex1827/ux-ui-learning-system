# design — UX/UI Learning Path для backend-dev

> Переход backend-engineer (10 yrs) → middle/senior UX/UI designer за 10 недель через AI-augmented workflow.

**Язык:** русский · **Размер:** ~36 000 строк плотной теории + план + AI-стек · **Статус:** фундамент собран, практика не начата

---

## Быстрый старт

1. **Читай первым:** [INDEX.md](INDEX.md) — полная карта проекта
2. **Главный план:** [01_plan/LEARNING_PATH.md](01_plan/LEARNING_PATH.md) — 10-недельный курс
3. **AI-стек action plan:** [docs_claude/project/reports/AI_DESIGN_STACK_2026-04.md](docs_claude/project/reports/AI_DESIGN_STACK_2026-04.md) — что покупать, что устанавливать, что делать сегодня
4. **Первое действие (90 мин):**
   - Figma Pro ($16/мес) + Claude Pro annual ($17/мес) — оформить подписки
   - Setup Claude Skills + MCP + plugins (команды в AI_DESIGN_STACK §8)
   - **Перерисовать 3 кнопки в Figma с Mobbin** — Week 1 стартовал

---

## Структура

```
design/
├── INDEX.md                     master navigation
├── CLAUDE.md                    agent guardrails (auto-load)
├── .claude/                     rules/, hooks/, settings
├── docs_claude/                 архив: architecture, business, reports, sessions
│
├── 01_plan/                     план
│   ├── LEARNING_PATH.md         10-недельный курс
│   └── PLAN.md                  пайплайн транскрипции 16 видео
│
├── 02_reference/                справочники
│   ├── roadmap/                 56 файлов UX/UI теории (11 секций)
│   └── research/                6 snapshots AI-инструментов + master research
│
├── 03_practice/                 еженедельные deliverable (пусто)
├── 04_pipeline/                 данные PLAN.md (пусто до запуска)
└── 05_portfolio/                финальные case studies (пусто)
```

---

## Что это

Knowledge base организована как `01_plan` → `02_reference` → `03_practice` → `04_pipeline` → `05_portfolio` — нумерованные папки отражают workflow.

- **Roadmap** из 56 файлов покрывает foundation, UX research, UX/UI design, design systems, accessibility, tools, AI era, workflow, specializations, career.
- **Research** документирует инструменты 2026 (Whisper ASR, Claude ecosystem, Figma AI, Google Stitch, video understanding).
- **LEARNING_PATH** задаёт ритм: каждая неделя = Goal → Read → Watch → Practice → Deliverable.
- **AI_DESIGN_STACK** action plan — конкретные инструменты по неделям + setup checklist.

---

## Target

- **Роль:** Design Engineer (backend + Figma + code + Claude Code)
- **Срок:** 10 недель (apr 2026 → late jun 2026)
- **Результат:** 3–5 case studies в портфолио + мини design-system + уверенная работа в Figma + AI-стеке

## Что этот проект **не** даёт

- Senior-уровень с нуля (нужны 1–2 года продуктовых итераций с пользователями)
- Иллюстрация / моушн / брендинг глубоко
- Профессиональный UX research (интервью, usability testing как ремесло)

---

## Stack (~$78/мес)

| Tool | Price | Role |
|------|-------|------|
| Figma Pro | $16 | Canvas + Figma Make |
| Claude Pro annual | $17 | Code + Cowork + Design preview + Skills |
| v0 Premium (с недели 7) | $20 | Production React/Next.js код |
| Google Stitch | free | Ideation 5-экранных flow |
| Mobbin | $25 | Реальные UI паттерны для копирования |

Plus: Refactoring UI книга $129 one-time, ADPList review бесплатно.

---

## Почему это структурировано так

- **Нумерованные папки (01–05)** — визуально отражают порядок работы
- **01_plan/** — что делать (план не смешивается с материалом)
- **02_reference/** — справочники (читаются по надобности, не заучиваются)
- **03_practice/** — место для твоей реальной работы (не теория)
- **04_pipeline/** — пайплайн изолирован (тяжёлые аудио файлы не засоряют репо)
- **05_portfolio/** — финал чётко отделён от промежуточного

---

## Conventions

- Русский язык везде (English только в URL, коде, терминах в скобках)
- Markdown + ASCII diagrams
- Каждый roadmap-файл: 400–700 строк, TL;DR → нумерованные секции → red flags → Further reading → Cross-references → Changelog
- Никакого AI-slop (без «В современном мире…»)

---

## Статус

- ✅ Roadmap 56 файлов, 30 400 строк
- ✅ Master docs (LEARNING_PATH, PLAN, UI_UX_AI_TOOLS)
- ✅ Research 6 snapshots (apr 2026)
- ✅ Claude config (CLAUDE.md + 6 rules + memory)
- ✅ AI-design action plan
- ❌ **Week 1 не начат** ← главный next step
- ❌ PLAN.md pipeline не запущен
- ❌ Portfolio пуст

---

## License

Персональный learning project. Содержимое — личная справочная база.
