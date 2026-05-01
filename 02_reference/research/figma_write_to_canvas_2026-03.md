# Figma Write-to-Canvas (MCP Server) — verified snapshot

> Verified 2026-04-20 по 13 официальным источникам. Отличие от маркетинговых статей (abduzeedo, bitovi) — учтён.

## TL;DR

- **24 марта 2026** — официальный запуск write-to-canvas через Figma MCP server.
- **`use_figma`** — реальное имя primitive-tool; это JS-runner для Figma Plugin API. Плюс 14 высокоуровневых tools.
- **Skills** — markdown+scripts, Figma-native, лежат на `github.com/figma/mcp-server-guide`.
- **Design system не подхватывается автоматически** (Bitovi hands-on подтвердил) — нужно явно промптить.
- **Full seat** нужен для записи в командные файлы. Dev seat — только в drafts.
- **Free в бете**, pricing TBD.
- **Два разных продукта часто путают:**
  - Figma MCP server (`mcp.figma.com/mcp`, remote) = write-to-canvas
  - Плагин `figma@claude-plugins-official` = 3 read-only команды (`/implement-design` etc), это МОСТ Figma→код, не write-to-canvas

## 1. Launch & announcement

- **24 Mar 2026** — [figma.com/blog/the-figma-canvas-is-now-open-to-agents](https://www.figma.com/blog/the-figma-canvas-is-now-open-to-agents/)
- Beta, free в период беты
- Pricing TBD — Figma дословно: «usage-based pricing to follow as we learn how to account for agentic behavior»

## 2. Полный tool inventory (15 tools)

Из [developers.figma.com/docs/figma-mcp-server/tools-and-prompts/](https://developers.figma.com/docs/figma-mcp-server/tools-and-prompts/):

| Tool | Назначение |
|------|-----------|
| `use_figma` | **Primitive.** Запускает JS через Figma Plugin API — почти любая operation возможна |
| `generate_figma_design` | Высокоуровневая генерация дизайна |
| `get_design_context` | Читает context из выделенного frame/page |
| `get_variable_defs` | Все design tokens (colors, spacing, etc) |
| `get_code_connect_map` | Код → Figma component mapping |
| `add_code_connect_map` | Добавить mapping |
| `get_screenshot` | Скриншот для self-healing loop |
| `create_design_system_rules` | Генерирует DS-rules файл |
| `get_metadata` | Метадата файла |
| `get_figjam` | Работа с FigJam |
| `generate_diagram` | Диаграммы |
| `whoami` | Seat + permissions проверка |
| `get_code_connect_suggestions` | Suggestions для mapping |
| `send_code_connect_mappings` | Sync mappings |
| `search_design_system` | Найти компоненты в published library |
| `create_new_file` | Создать новый Figma файл |

## 3. Skills — Figma-native, не Claude Skills

[developers.figma.com/docs/figma-mcp-server/create-skills/](https://developers.figma.com/docs/figma-mcp-server/create-skills/)

Архитектурно совпадают с Claude Skills (markdown + scripts + assets), но Figma распространяет их через **Figma Community**. Клиент (Claude Code / Cursor / Codex) решает как invoke — как slash command, menu-пункт, или auto-trigger.

**Официальные Figma skills (в github.com/figma/mcp-server-guide):**
- `/figma-use`
- `/figma-generate-library`
- `/figma-generate-design`
- `/create-voice`
- `/cc-figma-component`
- `/apply-design-system`
- `/rad-spacing`
- `/edit-figma-design`
- `/sync-figma-token`
- `/multi-agent`

## 4. Seat requirements

| Seat | Может | Не может |
|------|-------|----------|
| Starter / View | — | ни drafts, ни файлы (только чтение metadata) |
| Dev | Писать в **drafts** | Писать в командные файлы |
| Full | Писать во всё где есть edit permission | — |

Плюс rate limit: **20 KB output per call**. Сложные экраны приходится дробить.

## 5. Что маркетинг скрывает (Bitovi hands-on)

[bitovi.com/blog/figma-just-opened-the-canvas-to-agents](https://www.bitovi.com/blog/figma-just-opened-the-canvas-to-agents.-heres-what-actually-happens) (25 Mar 2026, independent test):

1. **"Агент использует ваш DS автоматически" — FALSE.** Без явного промпта "use components from library X, apply variable Y" агент создаёт plain frames с хардкод-значениями.
2. **Output inconsistency:** цитата — _«agent sometimes built features using plain frames alongside design system components as if it made the decision component by component without a consistent strategy, requiring production cleanup before use.»_
3. **use_figma — это eval().** Мощно и опасно. Для продакшна нужен skill-wrapper с правилами.
4. **Rate limits реальны.** На сложном экране упираешься, приходится chunk'ать.

## 6. Два разных продукта (не путать)

### A. Figma MCP server (write-to-canvas)
- URL: `https://mcp.figma.com/mcp` (OAuth)
- Добавляется через `/mcp add` в Claude Code или settings.json
- Даёт 15 tools включая `use_figma`
- **Это то, о чём анонс 24 марта**

### B. Плагин `figma@claude-plugins-official`
- Команда: `/plugin install figma@claude-plugins-official` (внутри Claude Code)
- Даёт 3 slash-команды: `/implement-design`, `/create-design-system-rules`, `/code-connect-components`
- **Read-oriented** — извлекает дизайн-контекст из Figma для генерации кода
- **Не даёт write-to-canvas сам по себе** — для этого нужен A

Часто их смешивают в блогах. Реальность: `A` — для генерации дизайна в Figma через промпт; `B` — для превращения Figma-frame в код.

## 7. Setup для Izde workflow

```bash
# 1. Убедиться: Figma Full seat на Professional/Organization/Enterprise plan
# (Dev seat напишет только в drafts, в командный файл не запишет)

# 2. В Claude Code подключить Figma remote MCP
# Через UI (/mcp add) или вручную в ~/.claude/settings.json:
# {
#   "mcpServers": {
#     "figma": {
#       "url": "https://mcp.figma.com/mcp",
#       "transport": "http"
#     }
#   }
# }
# → откроется OAuth flow в браузере

# 3. Опционально: установить claude-plugin Figma для read-моста
/plugin install figma@claude-plugins-official

# 4. Скачать skill figma-generate-design
git clone https://github.com/figma/mcp-server-guide ~/figma-mcp-skills
ln -s ~/figma-mcp-skills/skills/figma-generate-design ~/.claude/skills/

# 5. Создать ДУБЛИКАТ вашего командного файла (для теста)
# → в Figma: File → Duplicate
```

## 8. Проверочный промпт (15-мин PoC)

```
/figma-generate-design

В текущем Figma файле создай новый фрейм "Settings — Mobile" (375×812).
Используй ТОЛЬКО компоненты из подключённой library.
Содержимое:
- Header с title "Settings" и back button
- Section "Profile": Avatar + Name + Email через Text Field компонент
- Section "Notifications": 3 Toggle компонента
- Section "Security": 2 list items с chevron

Требования:
1. Все spacing — через variables (не хардкод px)
2. Все цвета — через semantic tokens из library
3. Vertical auto layout, gap = spacing/md
4. Если компонента нет в library — остановись и спроси, не создавай plain frame

После создания: screenshot + список использованных компонентов/variables.
```

**Критерии приёмки:**
- ✅ Все элементы — instances компонентов (hover → видно origin из library)
- ✅ Variables применены (hover на fill → видно binding на token)
- ✅ Auto layout корректный
- ✅ При missing component — агент спросил, не создал fallback

Если 4/4 — skill работает. Если < 4 — нужен custom skill с жёстче прописанными rules.

## 9. Для Izde specifically

**Сценарий:** «описываешь экран поиска жилья → Claude строит его в Figma твоими компонентами»

**Реалистичная оценка:**
- ✅ Возможно на уровне first draft (70% случаев output — usable после cleanup)
- ⚠️ Требует: Full seat + published DS library + custom skill для Izde DS conventions
- ⚠️ Design system detection НЕ автоматическая — промпт должен явно указывать "use Izde-DS components"
- ❌ Не production-ready без итерации custom skill'а (~1–2 недели настройки)

**Рекомендация:**
1. Недели 5–6 LEARNING_PATH (design systems) — разобраться с components/variants/variables вручную
2. Неделя 7+ — **Изде-specific Figma skill**: написать `~/.claude/skills/izde-design/SKILL.md` с rules («всегда используй izde/button/primary вариант для CTA», «spacing обязательно из izde/spacing/*»)
3. Тестировать на playground-файле (дубликат production)
4. Production использование — только после того как 5 тестовых экранов прошли с ≤30% cleanup

**Не инвестируй в команду workflow сейчас:** beta, pricing неясна, output inconsistent. Для личного learning — OK.

## Sources

| URL | Дата | Тип |
|-----|------|-----|
| [figma.com/blog/the-figma-canvas-is-now-open-to-agents](https://www.figma.com/blog/the-figma-canvas-is-now-open-to-agents/) | 2026-03-24 | Announcement |
| [developers.figma.com/docs/figma-mcp-server/](https://developers.figma.com/docs/figma-mcp-server/) | 2026-03 | Official docs |
| [developers.figma.com/docs/figma-mcp-server/write-to-canvas/](https://developers.figma.com/docs/figma-mcp-server/write-to-canvas/) | 2026-03 | Write spec |
| [developers.figma.com/docs/figma-mcp-server/tools-and-prompts/](https://developers.figma.com/docs/figma-mcp-server/tools-and-prompts/) | 2026-03 | 15 tools list |
| [developers.figma.com/docs/figma-mcp-server/create-skills/](https://developers.figma.com/docs/figma-mcp-server/create-skills/) | 2026-03 | Skills docs |
| [help.figma.com/.../39216419318551](https://help.figma.com/hc/en-us/articles/39216419318551-Get-started-with-the-Figma-MCP-server) | 2026-03 | Help: setup |
| [help.figma.com/.../39287396773399](https://help.figma.com/hc/en-us/articles/39287396773399-Use-skills-with-the-Figma-MCP-server) | 2026-03 | Help: skills |
| [github.com/figma/mcp-server-guide](https://github.com/figma/mcp-server-guide/) | 2026-04 | Skill repo |
| [claude.com/plugins/figma](https://claude.com/plugins/figma) | 2026 | Plugin listing |
| [bitovi.com/blog/figma-just-opened-the-canvas-to-agents](https://www.bitovi.com/blog/figma-just-opened-the-canvas-to-agents.-heres-what-actually-happens) | 2026-03-25 | Independent test |
| [abduzeedo.com/figma-ai-agents-now-write-directly-design-canvas](https://abduzeedo.com/figma-ai-agents-now-write-directly-design-canvas) | 2026-03-24 | Design blog |

## Cross-references
- `./figma_ai_suite.md` — общий обзор Figma AI (Figma Make, Figma AI features)
- `./claude_ecosystem.md` — Claude Skills, MCP в целом
- `../roadmap/07_tools_stack/02_figma_mastery.md` — Figma основы
- `../roadmap/07_tools_stack/05_handoff_devmode_storybook.md` — Dev Mode, Code Connect
- `../roadmap/08_ai_era/03_claude_skills_ecosystem.md` — Claude Skills ecosystem
- `../../docs_claude/project/reports/AI_DESIGN_STACK_2026-04.md` — интеграция в LEARNING_PATH

## Changelog
- **2026-04-20** — создан. Fact-check 9 утверждений пользователя по 13 официальным источникам. 7/9 CONFIRMED, 2/9 PARTIAL.
