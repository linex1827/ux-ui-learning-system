# docs_claude — глубокий архив знаний

> Не auto-load. Читается on-demand. Место для длинных отчётов, session journals, research dumps.

## Три слоя знаний в проекте

| Слой | Где | Auto-load | Размер | Назначение |
|------|-----|-----------|--------|------------|
| **CLAUDE.md** | root | ✅ каждый чат | <100 строк | Guardrails, prohibitions, invariants |
| **.claude/rules/** | .claude/rules/ | ✅ каждый чат | <300 строк/файл | Домен, архитектура, паттерны |
| **docs_claude/** | здесь | ❌ on-demand | без ограничений | Глубокий архив, sessions, reports |
| **memory/** | ~/.claude/projects/.../memory/ | ✅ MEMORY.md index | <200 строк index | Cross-session state, feedback |

**Зачем docs_claude/ когда есть rules/?**
- rules/ = что Claude должен знать КАЖДЫЙ разговор (контекст стоит токенов)
- docs_claude/ = глубокий отчёт, который читается ТОЛЬКО когда нужен (zero cost до запроса)

## Структура

```
docs_claude/
├── README.md                         ← этот файл
├── project/
│   ├── architecture/
│   │   ├── PROJECT_STRUCTURE.md      Полная карта репо с line counts
│   │   └── ROADMAP_INVENTORY.md      Все 56 roadmap-файлов: тема, размер, cross-refs
│   ├── business/
│   │   └── LEARNING_GOALS.md         Цель пользователя, критерии middle/senior, timeline
│   ├── issues/                       Known issues, tech debt (пока пусто, см. rules/06)
│   └── reports/                      Deep analysis отчёты
├── sessions/
│   ├── README.md                     Журнал сессий, индекс по дням
│   └── 2026-04-20/
│       ├── session_001.md            Краткое summary онбординга
│       └── session_001_REPORT.md     Полный отчёт онбординга
└── knowledge/                        Research не связанный со спецификой проекта
```

## Навигация

**«Хочу быстрое понимание структуры»** → `project/architecture/PROJECT_STRUCTURE.md`

**«Что в какой roadmap-секции»** → `project/architecture/ROADMAP_INVENTORY.md`

**«Зачем этот проект существует»** → `project/business/LEARNING_GOALS.md`

**«Что было в предыдущих сессиях»** → `sessions/README.md`

**«Известные проблемы»** → `.claude/rules/06-known-issues.md` (быстрое), `project/issues/` (деталь)

## Правила для docs_claude/

- **Конкретика** — file paths, line numbers, counts. Без «etc.», без «похожее на».
- **Evidence-based** — каждое утверждение с источником.
- **Datestamped** — дата для detection stale data.
- **Cross-ref в rules/** — если факт краткий → он в rules/, тут длинная версия.

## Changelog
- 2026-04-20 — создан при онбординге (Session 001)
