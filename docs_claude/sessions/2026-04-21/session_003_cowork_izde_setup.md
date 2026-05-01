# Session 003 — Cowork Setup + Izde Production Workflow

**Dates:** 2026-04-21 → 2026-04-23 (3 рабочих дня)
**Duration:** ~8 часов суммарно
**Preceded by:** Session 002 (roadmap + reorg, 2026-04-20)

---

## Exec summary

Сессия посвящена **переходу от learning-focused проекта к production-ready workflow** для реального дизайн-проекта Izde.

**Три ключевых результата:**
1. ✅ **Cowork Desktop + Figma MCP настроены** — пользователь подключил, протестировал через whoami, создал первый landing "Pulse" в Figma draft
2. ✅ **Создано 2 comprehensive guide** — COWORK_DESIGNER_SETUP.md (1738 строк) + DESIGNER_HANDBOOK.md (755 строк)
3. ✅ **Собран production-ready Cowork Project template** — папка `06_izde_workflow/` с Instructions + 5 Knowledge files (audit, domain, journeys, rules, state machines)

**Статус проекта:** готов к созданию Cowork Project "izde-design" и начатию production работы над Izde дизайном через AI-workflow.

---

## Chronological flow работы

### Day 1 (2026-04-21): Cowork setup + Claude Design research

**Phase A — Cowork Desktop installation**

Пользователь скачал Cowork с `claude.com/product/cowork`, залогинился. Настроил Figma MCP connector:
- Settings → Connectors → Figma → OAuth
- Figma plan confirmed: **Starter tier + Full seat** (→ 6 MCP calls/month limit)
- Whoami test прошёл: bekbolsuntk@gmail.com, Figma 15 tools available

**Phase B — Первая production генерация через MCP**

Test: "создай landing page в Figma через MCP, яркая палитра, красочный стиль"
Result: создан файл **"Pulse" landing** с:
- Navigation + Hero + Features + Stats + Testimonial + CTA + Footer (8 секций)
- 1440×3420 canvas
- Красно-красочная палитра (F97316 оранжевый + deep red + coral + peach)
- Sophisticated elements: word rotator, floating testimonial cards, grain texture, giant outline typography

Верификация: **MCP write-to-canvas работает, даже на Starter tier можно создавать в drafts**.

**Phase C — Claude Design / Figma MCP дифференциация (5 исследований)**

Проведено несколько глубоких research iterations через sub-agents:

1. **Claude Skills ecosystem** (claude-skills.org, github.com/anthropics/skills) — выяснили что `claude-skills.org` это сторонний SEO-каталог; настоящий inventory в github repo (17 skills, 7 релевантны дизайну)

2. **Claude product surface** — полная инвентаризация claude.com/plugins, /solutions, /product/cowork

3. **Outside ecosystem** — verified что openclaw.ai НЕ Claude, Galileo AI→Google Stitch (acquisition 2025-05)

4. **Figma write-to-canvas** (launched 2026-03-24) — 9 claim-by-claim verified, фиксирован snapshot в `02_reference/research/figma_write_to_canvas_2026-03.md`

5. **Cowork vs Claude Code vs claude.ai** — честная оценка продуктивности: gap 20-30% для designer workflow (не 50% как я утверждал ранее), Cowork закрывает 95% capabilities Claude Code без терминала

### Day 2 (2026-04-22): Documentation build

**Phase D — COWORK_DESIGNER_SETUP.md создание**

Собран comprehensive guide на 1738 строк, 17 секций:
- Все плюсы Cowork (50+ фич)
- Все минусы (честные)
- Сравнительная матрица claude.ai / Cowork / Claude Code
- Step-by-step setup (30 мин)
- 5 плагинов install
- Parallel multi-agent research паттерны
- Scheduled tasks шаблоны
- Design workflow по фазам
- Claude Design — полный разбор 14 подсекций
- Best practices + FAQ + Troubleshooting

**Phase E — DESIGNER_HANDBOOK.md создание**

Отдельный handbook (755 строк) специально **для дизайнера**, не для координатора:
- Day 1 — first 30 min
- Daily workflow
- Готовые промпты (copy-paste)
- Design System правила
- Decision guide (когда что использовать)
- Anti-patterns
- MCP economy правила
- Troubleshooting
- Rituals (weekly/monthly/quarterly)

### Day 3 (2026-04-23): Izde production workflow

**Phase F — Instructions template + Knowledge collection**

Разработан окончательный Instructions template (~400 строк, 18 секций) для Cowork Project с:
- Izde product context (обратный аукцион модель)
- Главная Figma URL (https://www.figma.com/design/AO3MMH08EGDMr59aVFyoIq/IZDE-actual--Copy-)
- 8 bounded contexts (Identity, Inventory, Booking, Payment, Loyalty, Promotion, Moderation, Notification)
- 4 роли (Guest, Vendor, Moderator, Admin)
- 7 ключевых инвариантов (предоплата 15%, max 50% points, 8h TTL search, etc)
- Главный user journey бронирования
- Бренд-правила — **НЕ определены, Claude должен спрашивать** (важное решение)
- State текущего Figma проекта (5.4/10 из audit)
- A11y проблемы существующего файла
- Workflow preferences (parallel sub-agents, MCP economy, approval gates)

**Phase G — 06_izde_workflow/ folder структура**

Создана папка `06_izde_workflow/` внутри проекта с:
- `README.md` — quick start guide
- `instructions-for-cowork.md` — copy-paste text (16 KB)
- `knowledge/` — 5 файлов для attach:
  - `izde-design-audit.md` (794 строки, полный Figma audit 5.4/10)
  - `izde-domain-model.md` (431 строка, bounded contexts)
  - `izde-user-journeys.md` (396 строк, flows)
  - `izde-business-rules.md` (384 строки, инварианты)
  - `izde-state-machines.md` (368 строк, state transitions)

Files скопированы из двух source:
- `/Users/bekbolsun/Downloads/IZDE_Design_Audit.md` (свежий Figma audit от Claude)
- `/Users/bekbolsun/Desktop/works/izde/izde-backend/docs_claude/project/business/domain/` (бизнес-документация из backend проекта)

**Phase H — html.to.design discovery**

В финальном обсуждении уточнили **правильный метод transfer** Claude Design → Figma:

- Раньше я рекомендовал "screenshot → Claude MCP recreate" (дорого по MCP calls, 60-75% quality)
- **Правильный метод:** html.to.design plugin для Figma — автоматический parser HTML → Figma layers (75-90% quality, 0 MCP calls, free 10/мес)
- Claude MCP лучше использовать для polish после импорта (2-3 calls на refactor в izde tokens)

**Honest поправка** — добавлена в рекомендации: на Starter tier не жечь MCP calls на конвертацию, использовать специализированный parser.

---

## Ключевые решения

### 1. Cowork Desktop как primary инструмент (не Claude Code)

Для дизайнера без терминала Cowork даёт 95% возможностей Claude Code без learning curve (5-15 часов). Parallel sub-agents работают через промпт, не через CLI.

**Exception:** координатор (пользователь) может использовать Claude Code для pipeline работ (PLAN.md, batch research), но дизайнер — только Cowork.

### 2. Бренд-правила НЕ вшиваются в Instructions

Дизайнер сам определяет цвета/шрифты/вайб по задаче. В Instructions только:
- Фирменный синий #3071F1 (стабильный brand primary)
- Правило: всегда спрашивать про палитру/шрифт/вайб перед генерацией

Обоснование: дизайн Izde постоянно меняется, hardcoded бренд-правила устаревают быстрее чем обновляются.

### 3. html.to.design как default transfer method

Вместо Claude MCP для перевода Claude Design → Figma — использовать specialized parser plugin. 0 MCP calls, 75-90% quality automatic.

### 4. Instructions включают audit findings

Claude должен знать текущее состояние Figma проекта (5.4/10, 0.5% text-styles applied, Component 123/126/127 без имён, etc) чтобы **не повторять эти проблемы** в новых генерациях.

### 5. izde-ui-kit library пока в разработке

Instructions ссылаются на library, но дизайнер ещё не собрал её. Правило fallback: "если компонента нет — остановись, спроси, не создавай plain frame молча".

---

## Discoveries (non-obvious)

1. **Cowork Desktop + claude.ai MCP не sync автоматически.** Несмотря на один Pro account — Figma MCP connector надо reconnect в каждой surface отдельно при первой OAuth.

2. **Cowork Projects = cloud, не локальные.** Все Projects видны на любом устройстве с тем же account. Sharing account = sharing Projects (ToS violation). Для team sharing нужен Team plan ($20/seat).

3. **Figma MCP 13 tools available on-demand.** В Cowork сессии сначала загружаются 4 базовых (whoami, create_new_file, get_design_context, use_figma), остальные 12 подгружаются по запросу. Это нормальное поведение (progressive tool loading), не баг.

4. **Claude Design Figma export = нет.** Подтверждено прямой fetch claude.com/plugins/design + Anthropic news. Export: Canva, PDF, PPTX, HTML, handoff Claude Code. Figma — политически excluded (Krieger ушёл из совета Figma за 3 дня до launch).

5. **html.to.design активно поддерживает Claude Design workflow.** DivRIOTS добавили специальный гайд `html.to.design/docs/from-claude-ai-to-figma` + `.make` file support для Figma Make integration.

6. **Figma Starter 6 MCP calls/month — жёсткий лимит.** Для серьёзной работы нужен Professional ($16/мес = unlimited per-minute). Автоматическая конверсия через html.to.design обходит этот лимит (0 MCP calls).

7. **Audit существующего Izde Figma показал 5.4/10.** Покрытие flow — отличное, но системность слабая: 0.5% текстов в text-styles, все компоненты называются `Component N`, Inter де-факто vs Roboto/SF Pro де-юре, 7 подключённых библиотек. Это **критичный контекст** для любой AI работы в этом файле.

---

## Файлы созданы / изменены

### Новые файлы в проекте

| Путь | Строк | Назначение |
|------|-------|-----------|
| `docs_claude/project/reports/COWORK_DESIGNER_SETUP.md` | 1738 | Setup guide для координатора |
| `docs_claude/project/reports/DESIGNER_HANDBOOK.md` | 755 | Handbook для дизайнера |
| `docs_claude/project/reports/CLAUDE_BROWSER_SETUP.md` | 419 | Setup через браузер (без terminal) |
| `02_reference/research/figma_write_to_canvas_2026-03.md` | ~300 | Verified snapshot Figma MCP |
| `06_izde_workflow/README.md` | 134 | Quick start для папки |
| `06_izde_workflow/instructions-for-cowork.md` | 302 | Copy-paste Instructions для Project |
| `06_izde_workflow/knowledge/izde-design-audit.md` | 794 | Figma audit 5.4/10 |
| `06_izde_workflow/knowledge/izde-domain-model.md` | 431 | Bounded contexts, agregates |
| `06_izde_workflow/knowledge/izde-user-journeys.md` | 396 | User flows |
| `06_izde_workflow/knowledge/izde-business-rules.md` | 384 | Инварианты продукта |
| `06_izde_workflow/knowledge/izde-state-machines.md` | 368 | State transitions |

**Total новых:** 11 файлов, ~6021 строк плотной документации.

### Обновлено

- `INDEX.md` — добавлена секция про `06_izde_workflow/`, метрики обновлены
- `CLAUDE.md` — minor (через пользователя/линтер)
- Старая `docs_claude/project/reports/REORG_PLAN_2026-04-20.md` — без изменений

### Backup копии

- `~/Documents/Izde/instructions-for-cowork.md` — оригинал (до перемещения в проект)
- `~/Documents/Izde/knowledge/*` — 5 файлов backup

---

## Метрики проекта после session

| Слой | Файлов | Строк |
|------|--------|-------|
| Корень (CLAUDE, INDEX, README) | 3 | ~600 |
| 01_plan/ | 2 | 870 |
| 02_reference/roadmap/ | 58 | ~30 400 |
| 02_reference/research/ | 7 (+1 figma_write) | ~2 400 |
| 03_practice/ | placeholders | 0 |
| 04_pipeline/ | placeholders | 0 |
| 05_portfolio/ | placeholder | 0 |
| **06_izde_workflow/** ← новое | **7** | **~2 800** |
| .claude/rules/ | 6 | 788 |
| docs_claude/ | 12 (+3 reports) | ~5 000 |
| memory/ | 5 | ~350 |
| **Итого** | **~103** | **~42 200** |

**Рост с Session 002:** +18 файлов, +6700 строк production-ready документации.

---

## Open questions / next session targets

### Для пользователя (следующие шаги)

- [ ] **Создать Cowork Project "izde-design"** (10 мин): paste instructions, drag 5 knowledge files, Memory ON, Create
- [ ] Пройти 3 verification теста (бизнес-модель, Figma URL, bounded contexts)
- [ ] Первый реальный запрос: "создай экран X для Izde используя izde-ui-kit"
- [ ] Установить **html.to.design plugin** в Figma (3 мин)
- [ ] Оценить upgrade до Figma Professional (когда начнёт упираться в 6 MCP calls/мес)

### Для дизайнера (когда подключится)

- [ ] Прочитать `docs_claude/project/reports/DESIGNER_HANDBOOK.md` (40 мин)
- [ ] Получить access к Cowork Project "izde-design" (или свой Team seat)
- [ ] Первая задача через AI workflow в Izde

### Возможные будущие сессии

- Session 004: Первые продуктивные итерации через Cowork — фиксация реальных use cases, обновление Instructions по feedback
- Session 005: izde-ui-kit library build — когда дизайнер соберёт published library, обновить fallback правила в Instructions
- Session 006: Figma Professional upgrade + unlimited MCP workflow

---

## Stats

- **Research-агентов запущено:** 6 (3 на Day 1, 3 на последующих)
- **Размеры созданной документации:** ~6000 строк плотного Russian текста
- **Verified sources:** 40+ URL проверено через fetch
- **Broken cross-refs после всех изменений:** 0
- **Duration:** ~8 часов суммарно за 3 дня

---

## Cross-references
- `../../project/reports/COWORK_DESIGNER_SETUP.md` — подробный setup (координатор)
- `../../project/reports/DESIGNER_HANDBOOK.md` — handbook (дизайнер)
- `../../../06_izde_workflow/README.md` — quick start для папки
- `../../../02_reference/research/figma_write_to_canvas_2026-03.md` — Figma MCP verified
- `../2026-04-20/session_001.md` + `../2026-04-20/session_002_reorg.md` — предыдущие сессии

## Changelog
- **2026-04-23** — создан по итогам 3 дней интенсивной работы (21-23 апреля). Документирует переход проекта от learning-focused к production-ready для Izde. Все артефакты готовы, Cowork Project можно создавать.
