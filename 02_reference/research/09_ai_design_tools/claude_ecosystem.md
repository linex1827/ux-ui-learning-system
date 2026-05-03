# Claude Design + Claude Skills — глубокое исследование (апрель 2026)

> Источник: research-агент, 2026-04-20.

## 1. Claude Design plugin

### Что это
**Два разных продукта под одним брендом "Design":**

**(a) Claude Design** — experimental standalone-продукт Anthropic Labs, доступен как веб-интерфейс `claude.ai/design` И как плагин в Claude Cowork. Это **не Figma-plugin** — отдельная среда ([Anthropic announcement](https://www.anthropic.com/news/claude-design-anthropic-labs), [TechCrunch](https://techcrunch.com/2026/04/17/anthropic-launches-claude-design-a-new-product-for-creating-quick-visuals/)).

**(b) Design plugin** — одноимённый Anthropic Verified плагин в каталоге Cowork (`claude.com/plugins/design`) для critique, UX writing, a11y audit, research synthesis ([plugin page](https://claude.com/plugins/design)).

Пользователи путают их часто.

### Дата релиза
**17 апреля 2026, пятница, 08:00 PDT** ([TechCrunch](https://techcrunch.com/2026/04/17/anthropic-launches-claude-design-a-new-product-for-creating-quick-visuals/), [SiliconANGLE](https://siliconangle.com/2026/04/17/anthropic-launches-claude-design-speed-graphic-design-projects/)).

### Статус: research preview (не GA). Плагин — Anthropic Verified.

### Модель: Claude Opus 4.7 ([Anthropic announcement](https://www.anthropic.com/news/claude-design-anthropic-labs), [VentureBeat](https://venturebeat.com/technology/anthropic-just-launched-claude-design-an-ai-tool-that-turns-prompts-into-prototypes-and-challenges-figma)).

### Ключевые возможности

- **Генерация из брифа**: промпт → прототип / слайды / one-pager / лендинг / UI-mockup
- **Редактирование существующих файлов**: inline-комментарии, кастомные слайдеры (DESIGN_VARIANCE, MOTION_INTENSITY)
- **Загрузка источников**: изображения, DOCX, PPTX, XLSX, ссылка на codebase
- **Design-system onboarding**: автоматически строит дизайн-систему, читая codebase и design files
- **Interactive prototypes**: макет → кликабельный прототип
- **Handoff в Claude Code** ([Medium guide](https://medium.com/design-bootcamp/claude-design-complete-guide-figma-to-frontend-d94dcc06320c))
- **Design plugin (Cowork)**: critique, UX writing, a11y audit с sample prompts ("Audit this page for WCAG 2.1 AA")

### Интеграции
- Claude Code — прямой handoff ([Anthropic](https://www.anthropic.com/news/claude-design-anthropic-labs))
- Canva — экспорт с сохранением редактируемости
- Figma — **НЕТ нативной** — только через Figma MCP (`https://mcp.figma.com/mcp`) + плагин `figma@claude-plugins-official` в Claude Code ([Figma Blog](https://www.figma.com/blog/introducing-claude-code-to-figma/))
- Экспорт: PDF, PPTX, HTML, папка, internal URL, Canva
- API: напрямую инструмент не вызывается — UI-поверх Opus 4.7

### Цена
Входит в **Pro $20 / Max $100–$200 / Team $30/seat / Enterprise** без доплаты. Использует лимиты подписок. На Enterprise — выкл по умолчанию, админ включает ([pricing](https://claude.com/pricing)).

### Ограничения
- **Нет real-time multiplayer** (нет shared cursors, одновременного комментирования) ([Banani review](https://www.banani.co/blog/claude-design-review))
- **Высокое потребление токенов** — 2 сессии = 58% недельного лимита Pro по одному отзыву; 1 сессия с DS = 95% ([HN thread](https://news.ycombinator.com/item?id=47818700))
- **Гомогенизация** — похожие промпты дают похожий "Claude look"
- **Слабая работа с SVG/иллюстрациями/логотипами**
- **Нет прямой поддержки Figma Variables/Components** — только через MCP
- **Edge cases** (error/empty/loading) нужны явные запросы
- **Context window** — нет данных

### Цитаты
- mickdarling (HN): «This isn't a real tool. This is a plaything» ([HN](https://news.ycombinator.com/item?id=47818700))
- adriand (HN): успешно сделал footer, прогнал через Claude Code, задеплоил в prod
- Mejba Ahmed (4ч тестирования на 4 брендах): скепсис → позитив ([review](https://www.mejba.me/blog/claude-design-visual-workflow-claude-code))
- Banani: «going from text prompt to working prototype to production code, all in one conversation, is a genuinely different workflow» но «lack originality for teams needing unique design» ([Banani](https://www.banani.co/blog/claude-design-review))

### Влияние на рынок
На закрытии 17.04.2026 акции Figma упали на **7.28%** ($20.32 → $18.84), Adobe тоже вниз ([Sherwood News](https://sherwood.news/tech/anthropic-launches-claude-design-sending-shares-of-figma-down/)).

---

## 2. Claude Skills catalog (claude-skills.org)

### Важное: это community-каталог, НЕ Anthropic
В футере: «© 2025 Claude Skills. Built for the Claude AI community». Официальные ресурсы Anthropic — `claude.com/skills` и `github.com/anthropics/skills` ([claude-skills.org](https://claude-skills.org/), [Claude Skills official](https://claude.com/skills), [anthropics/skills](https://github.com/anthropics/skills)).

Другие community-каталоги:
- SkillsMP (~96 000+ скиллов) — [skillsmp.com](https://skillsmp.com)
- claudeskills.info
- claudeskills.com
- claudemarketplaces.com (4200+)
- awesome-claude-skills GitHub ([awesome-claude-skills](https://github.com/travisvn/awesome-claude-skills))

### Количество
На claude-skills.org: «150+ Claude Skills» и «50+ MCP Integrations». Точной единой цифры нет. Другие агрегаторы заявляют 4200+ / 96 000+.

### Категории на claude-skills.org
- Claude Code & Development — 45+
- MCP Tools & Integrations — 30+
- AI Creative Skills — 25+
- Data & Analytics — 20+
- Security & DevOps — 15+
- Web & API Skills — 35+
- Productivity Tools — 28+
- AI Assistant Extensions — 40+

### Модель распространения
Freemium. Скиллы бесплатны (open-source, MIT/Apache на GitHub), но нужен Claude Pro/Max/Team/Enterprise для исполнения.

### Топ-5 для дизайнера

1. **frontend-design (Anthropic official)** — [GitHub](https://github.com/anthropics/skills/blob/main/skills/frontend-design), плагин — [claude.com/plugins/frontend-design](https://claude.com/plugins/frontend-design). Заставляет Claude избегать «AI slop»: distinctive типографика, палитры, orchestrated motion, asymmetry, depth. **564 908 установок**.

2. **UI/UX Pro Max** — [GitHub](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill). 67 UI-стилей, 161 палитра, 57 font-pairs, авто-генерация DS. React/Next.js/Vue/Flutter/SwiftUI.

3. **Taste Skill** — [GitHub](https://github.com/Leonxlnx/taste-skill). Три слайдера (DESIGN_VARIANCE, MOTION_INTENSITY, VISUAL_DENSITY 1-10) — контроль «смелости».

4. **Designer Skills (Owl-Listener)** — [GitHub](https://github.com/Owl-Listener/designer-skills). 63 скилла + 27 команд в 8 плагинах, discovery → handoff.

5. **canvas-design (Anthropic)** — [GitHub](https://github.com/anthropics/skills/tree/main/skills/canvas-design). Музейного качества PNG/PDF через Python.

Bonus: **brand-guidelines**, **shadcn/ui** ([skills](https://ui.shadcn.com/docs/skills)), **web-asset-generator**, **frontend-slides**.

### Как устанавливаются
- Claude.ai UI → `claude.ai/settings/capabilities` → включить → упомянуть имя
- Claude Code → `claude plugin install <name>@<marketplace>` или локальная папка SKILL.md
- API → Agent Skills API ([docs](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/overview))

### Skills vs Plugins vs MCP

| Критерий | Skills | Plugins (Cowork) | MCP servers |
|---|---|---|---|
| Содержимое | SKILL.md + assets + код | Subagents / skills / slash-commands | Внешний сервер с tool-definitions |
| Загрузка | Progressive: метаданные ~100 токенов → полный SKILL.md при триггере | Установлен → всегда активен | Постоянное соединение |
| Назначение | Процедурное знание | Готовый продукт | Доступ к внешним данным |
| Где работает | Claude.ai, Code, API | Cowork / Claude.ai | Claude Code, Claude.ai, API |

---

## 3. Синтез

### Как это повышает эффективность

- **Discovery/research synthesis**: 5 user-interviews через Design plugin — часы → минуты
- **Ideation**: 10 концептов лендинга за ~30 мин (раньше 1-2 дня)
- **Wireframing**: «Most complex pages took 20 prompts in competing tools, 2 in Claude Design» — senior product designer Anthropic ([Medium](https://medium.com/design-bootcamp/claude-design-complete-guide-figma-to-frontend-d94dcc06320c))
- **Design (hi-fi)**: полный review-цикл «с недели до одного разговора» ([VentureBeat](https://venturebeat.com/technology/anthropic-just-launched-claude-design-an-ai-tool-that-turns-prompts-into-prototypes-and-challenges-figma))
- **Review/a11y**: WCAG 2.1 AA аудит по prompt'у
- **Handoff**: Claude Code + Figma MCP → production-code с реальными токенами за 2-4 ч (vs 1-2 дня)

Полный цикл «дизайн → deploy»: **~1 день vs 3-5 дней** традиционно.

### Где Claude сильнее

- Прямой handoff в production-код
- Автоматический build design-system из codebase
- Интерактивные прототипы + экспорт HTML/PPTX/Canva в одной сессии
- Open skills — кастомизация под бренд и stack

### Где слабее

- Real-time multiplayer — Figma выигрывает
- Редактирование векторов, Figma Variables/Auto-Layout — требует MCP-моста
- Иллюстрации, логотипы, SVG-детали
- Анимация ограничена (нет Lottie/Rive/timeline)
- Opus 4.7 на интенсивной итерации сжирает недельный Pro-лимит за 1-2 сессии

### Кастомный pipeline (пример)

1. **Onboarding**: codebase + скилл **brand-guidelines** → токены
2. **Ideation в Claude Design**: промпт + скиллы **UI/UX Pro Max** и **Taste**
3. **Precision в Claude Code**: **frontend-design** + **shadcn/ui** против AI-slop
4. **Figma-sync через MCP**: `claude mcp add --transport http figma https://mcp.figma.com/mcp` → реальные Variables/Components
5. **Audit через Design plugin**: «Audit localhost:5173 against Figma — a11y, spacing, token drift»
6. **Assets через web-asset-generator**: favicons, OG, app-icons
7. **Handoff-deck через frontend-slides**: анимированная HTML-презентация

Реальный гайд: [Claude Design — Figma MCP — Claude Code. The Full Loop](https://medium.com/design-bootcamp/claude-design-complete-guide-figma-to-frontend-d94dcc06320c).
