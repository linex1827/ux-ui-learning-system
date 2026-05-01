# 06_izde_workflow — Izde Production Design Setup

> Всё для создания Cowork Project под реальный Izde дизайн-workflow. Instructions + Knowledge files для прикрепления в Cowork.

**Дата создания:** 2026-04-21
**Статус:** ready for Cowork Project creation

---

## Что здесь

```
06_izde_workflow/
├── README.md                         ← этот файл (навигация)
├── instructions-for-cowork.md        ← текст для поля Instructions в Cowork
│                                       16 KB / ~400 строк / 18 секций
│
└── knowledge/                        ← файлы для Add files (Knowledge) в Cowork
    ├── izde-design-audit.md          65 KB / 794 строки
    │                                 Полный Figma audit (оценка 5.4/10)
    │                                 Source: /Users/bekbolsun/Downloads/
    │
    ├── izde-domain-model.md          16 KB / 431 строка
    │                                 Bounded contexts, агрегаты, сущности
    │                                 Source: izde-backend docs_claude/
    │
    ├── izde-user-journeys.md         27 KB / 396 строк
    │                                 User flows (бронирование, лояльность)
    │                                 Source: izde-backend docs_claude/
    │
    ├── izde-business-rules.md        13 KB / 384 строки
    │                                 Инварианты продукта, правила
    │                                 Source: izde-backend docs_claude/
    │
    └── izde-state-machines.md        12 KB / 368 строк
                                      State transitions (Order, Offer, Payment)
                                      Source: izde-backend docs_claude/
```

**Total:** 1 Instructions + 5 Knowledge = ~133 KB (в пределах Cowork Knowledge 20 MB лимит).

---

## Quick start — как использовать

### Шаг 1 — скопировать Instructions (30 сек)

```bash
cat 06_izde_workflow/instructions-for-cowork.md | pbcopy
echo "Instructions скопированы в clipboard"
```

Или открой файл в редакторе → Cmd+A → Cmd+C.

### Шаг 2 — создать Project в Cowork (2 мин)

Форма **Start a new project**:

- **Name:** `izde-design`
- **Instructions:** Cmd+V (paste скопированное)
- **Add files:** drag&drop 5 файлов из `06_izde_workflow/knowledge/`
- **Memory:** переключить OFF → ON
- **Project location:** default (не менять)
- Click **Create**

### Шаг 3 — verify что Instructions применились

В новом chat Project:

```
Пересказь коротко:
1. Какая модель бронирования у Izde?
2. Какая главная Figma ссылка в Instructions?
3. Почему я прошу тебя НЕ использовать фиолетовые градиенты?
4. На какой странице Figma ты работаешь по умолчанию?
5. Какие 3 главных P0 проблемы Figma проекта?
6. Перечисли 8 bounded contexts Izde.
```

Ожидаемые ответы:
1. Обратный аукцион (User → Order → Vendors → Offers)
2. figma.com/design/AO3MMH08EGDMr59aVFyoIq/IZDE-actual--Copy-
3. Бренд не определён окончательно, AI-slop, нужно спрашивать
4. `new design`
5. Tokens не применяются, Component без имён, Inter/Roboto рассинхрон
6. Identity, Inventory, Booking, Payment, Loyalty, Promotion, Moderation, Notification

Если пересказал правильно → Project готов к работе.

---

## Обновление файлов

Когда появляются новые данные про Izde:

### Instructions обновить (Cowork Project → Settings → Instructions)
1. Редактируй `instructions-for-cowork.md` в этой папке
2. Copy обновлённый текст
3. Paste в Project Settings
4. Save

### Knowledge files обновить
1. Замени файл в `knowledge/` новой версией
2. В Cowork Project → Knowledge → remove старый файл → add обновлённый
3. Save Project

### Добавить новый Knowledge file
1. Создай .md файл в `knowledge/`
2. В Cowork Project → Add files → upload новый файл

---

## Что добавить позже (опционально)

Если появится информация — скопируй в `knowledge/`:

- `izde-main-screen-strategy.md` — из `izde-backend/docs_claude/project/business/main_screen/`
- `izde-hot-offers-business.md` — из `izde-backend/docs_claude/sessions/session_015/`
- `izde-loyalty-flow.md` — из `izde-backend/docs_claude/project/business/loyalty/`
- `izde-brand-guidelines.pdf` — когда будет официальный брендбук
- `izde-competitor-screenshots/` — папка со скриншотами конкурентов
- `izde-user-interviews/` — транскрипты интервью

---

## Cross-references

- `../INDEX.md` — master navigation проекта
- `../docs_claude/project/reports/COWORK_DESIGNER_SETUP.md` — детальный setup guide (для координатора)
- `../docs_claude/project/reports/DESIGNER_HANDBOOK.md` — handbook для дизайнера
- `../docs_claude/project/reports/AI_DESIGN_STACK_2026-04.md` — общий AI-стек обзор

## Changelog
- **2026-04-21** — создан. Скопированы из `~/Documents/Izde/` внутрь проекта. Instructions + 5 knowledge files готовы к прикреплению в Cowork Project.
