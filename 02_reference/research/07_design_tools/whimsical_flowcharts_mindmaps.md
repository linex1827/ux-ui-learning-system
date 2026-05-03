# Whimsical — flowcharts, mind maps, wireframes за 30 секунд

## TL;DR

Whimsical — single-purpose тул для **быстрого мышления на холсте**: flowcharts, mind maps, wireframes (low-fi), sticky notes, sequence diagrams, docs. Не FigJam (нет «бесконечного фестиваля стикеров»), не Miro (нет 200 шаблонов и интеграций). **Главное преимущество** — speed-to-result: «открыл → нарисовал flowchart за 5 минут». AI-сабгенерация (powered by Claude) — text → diagram за секунды. Pricing 2026: Free (3 boards), Pro $10/editor/mo, Business $15, Enterprise $20. Для одного дизайнера/PM, который хочет «накидать flow и пойти», Whimsical обходит FigJam/Miro по скорости — за счёт *меньшей* функциональности.

---

## 1. Что это

Whimsical — visual collaboration tool, основанный в 2017 (Stephen Kasperowicz, ex-Booking.com). Позиционируется как «antidote to feature bloat»: не пытается быть всем (whiteboard + DAM + project mgmt + presentations), а делает **5 типов канваса** в одном чистом UI:

1. **Flowchart** — нодовые диаграммы с auto-snap connectors
2. **Mind Map** — иерархичная expandable tree
3. **Wireframe** — low-fi UI sketches с готовой библиотекой UI-элементов
4. **Sticky Notes** — для brainstorm / retro
5. **Sequence Diagram** — для technical communication (свежий, добавлен 2024)
6. **Docs** — markdown-style страницы (с возможностью embed диаграмм)

Все типы живут на одном **infinite canvas (board)** или в **doc**. Можно миксовать (например, mindmap → flowchart → notes на одной доске).

**Apr 2026:** Whimsical растёт steady (~135K monthly searches Q1 2026, vs 74K в 2022). Конкурирует за «лёгкий слой» против FigJam (Figma) и Miro Lite. Не претендует на enterprise-whiteboarding — там Miro доминирует.

URL: [whimsical.com](https://whimsical.com/)

---

## 2. Ключевые features

### 2.1 Flowchart — auto-snap геометрия

В отличие от Miro/FigJam, где ты вручную растаскиваешь shapes и стрелки болтаются:

- Shapes **auto-snap** к pixel grid
- Connectors **auto-route** — никаких overlap'ов и пересечений (как Lucidchart)
- Стиль фиксированный, но **polished by default** — не нужно выбирать font/color/border каждый раз
- Press `T` → text node, `R` → rectangle, `D` → diamond (decision), Tab/Enter добавляет sibling/child

Результат — flowchart за 2–3 минуты, который выглядит как design system, а не как Visio из 2005.

### 2.2 Mind Map — keyboard-first

Mind map работает как outline editor:
- Tab — child node
- Enter — sibling node
- Cmd+→/← — переход между branches
- Drag для перестановки иерархии

Похоже на Workflowy/Roam Research, но визуально. Полезно для **information architecture (IA)** — накидать sitemap до Figma. Senior-дизайнеры часто используют для **research synthesis** (raw notes → categorized themes).

### 2.3 Wireframe — Library с готовыми UI-элементами

В режиме wireframe появляется sidebar с **низкочастотными UI components**:
- Phone/Tablet/Desktop рамки
- Buttons, inputs, dropdowns, navigation
- Charts, tables, cards
- Web-style и iOS/Android-style

**Ограничение:** это для **low-fi** — нет precision pixel control, как в Figma. Цель — «показать flow экранов и расположение элементов», не финальный UI. Идеально для **wireframe-этапа discovery**, до Figma high-fidelity.

### 2.4 Whimsical AI — text-to-diagram

Доступно с 2023, **powered by Claude (Anthropic)** — апрель 2026. Открываешь modal (Cmd+J), выбираешь тип:
- Auto (Whimsical сам решает что подходит)
- Flowchart
- Mind map
- Sticky notes
- Sequence diagram

Вводишь промпт. Пример из документации:

```
Act like a product designer and create a flowchart for buying
a t-shirt in an e-commerce store. Include decision points
like "Is the color in stock?" and "Does promo code work?"
```

Результат — готовый flowchart за 5–10 секунд. Можно отредактировать вручную.

**AI Action limits 2026:**
- Free: 100 actions total (lifetime)
- Pro: 500/month
- Business: 1000/month
- Enterprise: 2000/month

Один action = один AI-prompt. Хватает для регулярного использования на Pro.

### 2.5 Docs — embed диаграмм inline

С 2023 Whimsical Docs — markdown-страницы с возможностью встраивать любую диаграмму (созданную в том же workspace). Уровень Notion-lite: bullets, headers, callouts, tables, code blocks.

Use case: **PRD (product requirements doc)** с inline user flow и screen wireframes на одной странице. Альтернатива Notion + Miro в комбинации.

### 2.6 Real-time collaboration + Presentation mode

- Real-time multi-user (как Figma/Miro)
- Comments (с mentions @)
- **Presentation mode** — превращает board в slides (zoom-and-pan между секциями) для standup/review
- Version history (7 days Free, 90 Pro, 365 Business, unlimited Enterprise)

### 2.7 Integrations

- **Notion** — embed Whimsical board как live preview
- **Slack** — preview ссылок, notifications
- **Linear, Jira, GitHub, Asana** — как embed source
- **EmbedKit** для других platforms
- **Beta API** — programmatic access (не GA на apr 2026)
- **Mermaid code support** — paste mermaid → конвертится в Whimsical диаграмму

---

## 3. Pricing 2026

| План | Цена/editor/mo | Boards | AI actions | History | Storage |
|------|---|---|---|---|---|
| **Free** | $0 | 3 max | 100 total | 7 дней | 1 GB total |
| **Pro** | $10 ($8.30 yearly) | unlimited | 500/mo | 90 дней | 100 GB total |
| **Business** | $15 | unlimited | 1000/mo | 1 год | 500 GB total |
| **Enterprise** | $20 | unlimited | 2000/mo | unlimited | 2+ TB |

**Annual billing — 17% off.**

**Что добавляется снизу вверх:**
- Pro: unlimited boards, +6 teams, 50 guests
- Business: SAML SSO, priority support, +unlimited teams, 100 guests
- Enterprise: SCIM, custom security review, dedicated CSM, 200+ guests

**Скрытые лимиты:**
- Free: 5 MB на файл, 1 GB total — упрётесь быстро если embed images
- Pro: 1 GB на файл — норма для рабочего use

**Viewers (read-only) — бесплатно во всех планах.** Editor — кто кликает «Edit». Удобно для команды где 2 designer'а + 5 PM/dev смотрят.

URL: [whimsical.com/pricing](https://whimsical.com/pricing)

---

## 4. Сравнение с альтернативами

| Критерий | Whimsical | FigJam | Miro | Lucidchart |
|---|---|---|---|---|
| **Цена начала** | Free 3 boards | Free unlimited (с лимитами) | Free 3 boards | Free 3 docs |
| **Pro price** | $10/ed/mo | $5/ed/mo (Figma seat) | $10/ed/mo | $9/ed/mo |
| **Speed-to-flowchart** | ~30 сек | ~2 мин | ~3 мин | ~1 мин |
| **AI integration** | Claude | Figma AI (Anthropic+OAI mix) | Miro AI | Lucid AI |
| **Wireframe library** | Built-in low-fi | через Figma plugin | через template | нет |
| **Free-form whiteboard** | средне | сильно | сильно | слабо |
| **Polish out-of-box** | сильно | средне | средне | сильно |
| **Templates count** | ~50 | ~500+ | ~1000+ | ~500 |
| **Best for** | один-три человека, scoped работа | brainstorm в Figma-команде | enterprise workshop | technical diagramming |

### 4.1 Когда Whimsical > FigJam

- Ты один (или 2 designer'а) — не нужна Figma-семья
- Хочешь **clean polished output** для шеринга — FigJam выглядит «whiteboardy»
- AI-генерация диаграмм нужна часто — Whimsical AI стабильнее (single-purpose)
- Нет Figma seat → не платить за весь Figma
- Низкий learning curve — научил PM за 5 минут

### 4.2 Когда FigJam > Whimsical

- Ты уже в Figma экосистеме — FigJam free для Figma editors
- Команда workshop'ит вместе (4+ человека) — FigJam social-friendly, стикеры/таймер/voting
- Нужны Figma plugins (Mermaid, Confluence import etc)
- Дизайн-система embed'ится в FigJam через components

### 4.3 Когда Miro > Whimsical

- Enterprise с 50+ участниками одного board
- Нужны **template marketplace** (1000+) — retro/discovery/strategy frameworks
- Workshop facilitation (timer, voting, vote heat-maps)
- Integration с Salesforce/Asana/Monday в production scale

### 4.4 Когда Lucidchart > Whimsical

- **Technical diagrams** (AWS architecture, database schemas, BPMN, UML) — Lucidchart родился для этого
- **Site crawler** — генерация diagrams из live URLs/code/database
- Compliance-heavy enterprise (HIPAA, SOC2 deeper)

---

## 5. Workflow practical: travel app — sitemap + user flow за 20 минут

**Контекст:** дизайнишь travel/housing app. Pre-Figma этап — нужно показать stakeholder'у IA + 2 главных user flow.

**Шаг 1 (3 мин): Mind Map для IA**
- Создаёшь Mind Map board
- Root: «Travel App»
- Tab → branches: Discover, Trip Planning, Booking, My Trips, Profile, Settings
- Tab внутри branch: child pages (Discover → Search, Filters, Results, Map View, Listing Detail)
- Drag-перестановка по приоритету. Получаешь иерархию ~30 nodes.

**Шаг 2 (5 мин): Sitemap → Flowchart conversion**
- Cmd+J → AI: «Convert this mind map into a sitemap flowchart with arrows showing primary navigation paths»
- AI рендерит flowchart с rectangles + arrows
- Manual edit: добавляешь decision diamonds («User logged in?» → Browse / Sign in)

**Шаг 3 (8 мин): Critical user flow «Book a stay»**
- Новый Flowchart board
- Press R → start node «Open app»
- Tab → next: «Search destination (text input)»
- D (diamond) → decision: «Has saved searches?» → Yes/No branches
- Continue: «View results» → «Filter» → «Select listing» → «Pick dates» → «Review booking» → diamond «Logged in?» → Yes → «Confirm payment» / No → «Sign in» → loop back
- End nodes: «Booking confirmed (success)» / «Payment failed (error)»

**Шаг 4 (4 мин): Polish + share**
- Меняешь color decision diamonds в желтый (visual hierarchy)
- Группируешь nodes в sections («Discovery», «Booking», «Confirmation»)
- Добавляешь sticky notes с открытыми вопросами для PM
- Cmd+/ → Share → Copy link → Slack PM/eng-lead

**Result:** stakeholder'у понятно, что именно нужно дизайнить в Figma следующим этапом. Без Whimsical это занимает 1+ час в Figma Frame'ах.

---

## 6. Limitations

### 6.1 Не умеет
- **Высокоточный design** — никаких pixel-perfect, custom typography, brand styles
- **Production-ready prototyping** — не click-through между screens с real interactions (это Figma)
- **Custom shapes/templates marketplace** — фиксированный набор
- **Plug-ins/extensions** ecosystem (как Figma) — закрытая платформа
- **Offline mode** — только web (есть desktop app, но требует internet)
- **Branching/Git-style versioning** — линейная история only

### 6.2 Risk-факторы для команды
- **Vendor lock-in lite**: export только PDF/PNG (не SVG/Sketch/Figma). Перенести готовое — копипастить
- **Pricing для крупной команды**: 30 editors на Pro = $300/mo, на Business = $450/mo. Сравнимо с Miro, но дороже FigJam ($150/mo для тех же 30 в Figma Pro)
- **Зависимость от Claude (AI)**: если Anthropic меняет API/лимиты — feature ломается. Был случай в 2024, когда AI Actions временно упёрлись в quota

### 6.3 Когда плохо подходит
- Команда **>10 designer'ов** — нет advanced governance (component library, role permissions per board)
- **Heavy diagramming** (DFD, BPMN, ERD на 100+ nodes) — auto-routing ломается на больших canvas
- **Strategic workshops** — нет timer/voting/dot-voting/sticky reactions, как в Miro

---

## 7. Travel/housing app use cases

### 7.1 Information Architecture (Week 1 discovery)
**Mind map** для всего app: разделы, sub-pages, modals. Ребуш с PM/eng при первом alignment. Альтернатива FigJam/Miro когда хочешь быстрее.

### 7.2 User flow для критических scenarios
**Flowchart** для:
- «Search → Book a stay»
- «Cancel booking + refund»
- «Host adds new listing»
- «Search with filters → save trip»

Decision diamonds показывают где **conditional logic** (logged in? has payment method? has saved listings?). Это input для Figma prototype, который ты потом покажешь usability test.

### 7.3 Wireframe sketch — pre-Figma alignment
Когда не уверен, какой layout у listing detail page — **wireframe** в Whimsical за 15 минут (vs 1 час в Figma). Показываешь PM, итерируешь, потом переносишь в Figma финал.

### 7.4 Onboarding flow planning
**Sequence diagram** для tech onboarding (mobile app launch → permissions → location request → push notif → first search). Useful для backend team — показывает API calls и user actions inline.

### 7.5 Research synthesis
После 5 user interviews — **sticky notes board** с insights, group by themes (pain points, opportunities, jobs-to-be-done). Альтернатива FigJam если работаешь один (UX-research solo).

### 7.6 PRD docs
**Whimsical Doc** для travel app feature spec: текст требований + embedded user flow + wireframe. Один источник правды для design + eng + PM. Альтернатива Notion + ссылки на Figma.

---

## Further reading

- [Whimsical official](https://whimsical.com/) — главная страница
- [Whimsical AI guide](https://whimsical.com/ai) — обзор AI features
- [Whimsical Pricing](https://whimsical.com/pricing) — актуальные планы
- [Whimsical Learn](https://whimsical.com/learn) — official docs
- [Whimsical vs Miro by ClickUp](https://clickup.com/blog/whimsical-vs-miro/) — comparison
- [13 Best AI Flowchart Makers 2026 (Taskade)](https://www.taskade.com/blog/ai-flowchart-makers) — Whimsical в контексте
- [Miro vs Whimsical (Miro page)](https://miro.com/compare/miro-vs-whimsical/) — competitor's comparison
- [Whimsical AI Review 2026](https://aiquiks.com/ai-tools/whimsical-ai) — independent review

---

## Cross-references

- [`./figma_mastery.md`](./figma_mastery.md) — когда переходить из Whimsical в Figma high-fi
- [`./prototyping_tools.md`](./prototyping_tools.md) — Whimsical в spectrum'е prototyping tools
- [`./flowmapp_sitemaps.md`](./flowmapp_sitemaps.md) — альтернатива для website-specific planning
- [`../01_foundation/ux_ui_tools_landscape_2026.md`](../01_foundation/ux_ui_tools_landscape_2026.md) — место Whimsical в layered tools map
- [`../03_ux_design/wireframing_prototyping.md`](../03_ux_design/wireframing_prototyping.md) — wireframe этап в UX process

---

## Changelog

- 2026-05-03 — создан
