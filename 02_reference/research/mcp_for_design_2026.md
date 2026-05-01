# MCP для дизайна — карта серверов, workflow patterns, production кейсы (2026-05-01)

> Snapshot на состояние **май 2026**. Дополняет [`figma_write_to_canvas_2026-03.md`](figma_write_to_canvas_2026-03.md) (Figma MCP Server детально с 24.03.2026 + 15 tools), [`claude_ecosystem.md`](claude_ecosystem.md) (Skills + MCP в общем), [`production_workflow_deep_dive_2026.md`](production_workflow_deep_dive_2026.md) (DS production кейсы), [`ux_ui_tools_landscape_2026.md`](ux_ui_tools_landscape_2026.md) (карта 11 слоёв). Здесь — **полный inventory MCP-серверов для дизайна**, workflow patterns, production-кейсы.

## TL;DR

1. **MCP** — open-standard от Anthropic (25.11.2024). Стал де-факто USB-C для AI-агентов в дизайне. На may 2026 — **97M monthly SDK downloads, 10,000+ public servers, 300+ MCP clients**. **Donated to Agentic AI Foundation (Linux Foundation, apr 2026)** — больше не vendor-locked.
2. **Для дизайна критичны 5 категорий** MCP servers: design tools (Figma/Penpot/Sketch/Adobe), design systems (Spotify Encore/Polaris/Carbon/Spectrum/shadcn/Storybook), reference (Refero/Mobbin), research/testing/a11y (Dovetail/axe/Chrome DevTools), workflow (Linear/Notion/Atlassian).
3. **Главный production-кейс** — **Notion Prototype Playground** (Brian Lovin): Figma MCP + Chrome DevTools MCP + Claude Code → *«I haven't written a single line of front-end code in 3 months»*. **Affirm:** *«orders of magnitude»* speedup, rebuild major product flows за **<2 дня**. **Spotify Encore** + Figgy bot + EncoreGPT (6 человек, 1 hackweek) — 220K+ shared style uses (50% YoY).
4. **Skills vs MCP — не путать.** Skill = procedural knowledge (как делать), 30-50 tokens до активации. MCP server = connectivity (чем/откуда), 1.5K-8K tokens на каждый turn. **5-server MCP setup ~55K tokens до первого сообщения** — главная ловушка для Pro plan.
5. **Pitfalls на may 2026:** **66% сканированных серверов имели security findings** (apr 2026), **52% remote MCP endpoints completely dead**, только **9% healthy**. OWASP MCP Top 10 опубликован apr 2026. Доверять только official + проверенным OSS.
6. **Travel/housing app — где MCP реально помогает:** Listing card (Figma Dev Mode + own DS MCP + Refero), Booking flow (Figma + Claude Code + axe), Filters (Refero + Mobbin + Figma Make), a11y date picker (axe + Figma), Visual QA (Chrome DevTools + Figma). Map integration — generic LLM, MCP не нужен.

---

## Методология

**Research-агент**, web-search apr-may 2026. **40+ официальных источников:** modelcontextprotocol.io (spec), anthropic.com/news (donation/connectors), figma.com/blog, spotify.design (Encore article), shopify.dev, carbondesignsystem.com, refero.design/mcp, deque.com, developer.chrome.com, linear.app/docs, notion.com/blog, dovetail.com/blog, vercel.com/blog, lennysnewsletter.com (Brian Lovin), chatprd.ai (Notion Playground).

Сверка с предыдущими research-документами этой сессии (5 параллельных + 4 deep-dive агентов) и existing snapshot `figma_write_to_canvas_2026-03.md` — **дополнение, не дубликат**.

---

## 1. MCP — backend-dev контекст

### 1.1 Что и когда

- **Анонс:** 25 ноября 2024, Anthropic, spec v2024-11-05 + SDK Python/TypeScript
- **Происхождение:** AI-ассистенты «trapped behind information silos». Решает N×M problem (N моделей × M data sources)
- **Аналогия:** **LSP (Language Server Protocol) для AI**. Re-uses message-flow ideas + транспорт JSON-RPC 2.0
- **Donation (apr 2026):** Anthropic + Block + OpenAI передали governance в **Agentic AI Foundation (AAIF)** под Linux Foundation. Больше не vendor-locked
- **Spec versions:** последняя — 2025-11-25, добавлен **OAuth 2.1 incremental scope consent** (apr 2026)
- **Adoption (apr 2026):** 97M monthly SDK downloads, 10K+ public servers, 300+ MCP clients, **4× growth remote MCP**

### 1.2 Архитектура

```
┌──────────────┐   JSON-RPC 2.0   ┌──────────────┐   API/FS/etc   ┌──────────────┐
│ MCP Client   │──── stdio ──────▶│ MCP Server   │───────────────▶│ Data Source  │
│ (Claude Code,│   HTTP/SSE       │ (Figma, etc) │                │ (Figma file, │
│ Cursor, VS)  │   Streamable     │              │                │ DB, API)     │
└──────────────┘                  └──────────────┘                └──────────────┘
```

**3 примитива MCP server:**
1. **Tools** — функции, которые модель вызывает (write/action: `get_code`, `create_frame`)
2. **Resources** — данные, которые модель читает (read-only: `figma://file/abc/styles`)
3. **Prompts** — параметризованные шаблоны для пользователя

**Transports:**
- **stdio** — local subprocess, дефолт для desktop
- **HTTP+SSE** — был стандартом, постепенно deprecated
- **Streamable HTTP** — новый дефолт для remote (с 2025)

### 1.3 MCP vs альтернативы

| Подход | Что делает | Когда нужен |
|--------|------------|-------------|
| **REST API** | Stateless HTTP, фиксированные endpoints | Server-to-server без AI |
| **OpenAPI / function calling** | Модель вызывает HTTP по schema | Простой 1-tool workflow |
| **MCP** | Стандартизированный 2-way protocol с tools+resources+prompts | Multi-tool, agentic, cross-app |
| **Claude Skills** | Procedural knowledge (как делать) — markdown + scripts | Methodology, не connectivity |
| **Anthropic Connectors** | Pre-built MCP clients для коммерческих apps (28.04.2026: Adobe, Blender, Ableton +6) | Out-of-box без setup |

### 1.4 Skills vs MCP — критическое различие (token economics)

| Параметр | Skill | MCP server |
|----------|-------|------------|
| Token cost до активации | 30-50 tokens (метаданные) | 1.5K-8K tokens / turn (постоянно injected schema) |
| Активация | Lazy (грузится on-demand при триггере) | Eager (всегда в контексте) |
| Назначение | Procedural knowledge — «как делать» | Connectivity — «чем/откуда» |
| Пример | `frontend-design` skill: «избегай AI slop, distinctive типографика» | Figma MCP: «get_code от frame X» |
| Дополнение | Skill учит **как** | MCP даёт **чем** |

**Critical insight для Pro plan:** 5-серверный MCP setup с 58 tools = **~55K tokens до начала разговора**. Anthropic admit (mar 2026): *«people hit Claude Code limits faster than expected»*. **Practical:** держать ≤3 MCP активных одновременно, отключать неиспользуемые.

---

## 2. Категории design-related MCP servers — полный inventory

### 2.1 Design tools (canvas → AI)

| Server | Owner | Status apr-may 2026 | Tools (главные) | Цена |
|--------|-------|---------------------|-----------------|------|
| **Figma Dev Mode MCP** | Figma official | Beta (запущен 04.06.2025) | `get_code`, `get_image`, `get_variable_defs`, `get_metadata`, `get_design_context` | Free during beta → usage-based paid |
| **Figma Code to Canvas** | Figma official | Released 17.02.2026 | Reverse: code → editable Figma frame | Через тот же MCP |
| **Figma Write-to-Canvas** | Figma official | Released 24.03.2026 | 15 tools (`use_figma`, `generate_figma_design`, `create_design_system_rules`, +12) | Beta free, pricing TBD |
| **Penpot MCP** | Penpot official | Experimental (jan 2026) | retrieve / modify / create design elements | **Free, OSS, self-host OK** |
| **Sketch MCP** | Sketch official | GA в Sketch 2025.2.4+ (mac only, не App Store) | `export_icons`, `find_inconsistencies`, `get_layers` | Free with Sketch license |
| **Adobe Photoshop / Lightroom / Illustrator / Firefly / Premiere / InDesign** | Anthropic Connectors | Released 28.04.2026 | **50+ tools** across PS/Lr/Ai/Firefly/Pr/Express/InDesign | Через Claude.ai (Pro/Max) |
| **Adobe Express MCP** | Adobe official | Released 2026 | Add-on dev workflows | Free for devs |

**Figma Dev Mode tools (детально):**
- `get_code` — React+Tailwind по умолчанию (configurable)
- `get_image` — screenshot frame
- `get_variable_defs` — Figma Variables (Color/Number/String/Boolean) → CSS vars
- `get_metadata` — layer hierarchy, props, описания
- `get_design_context` — комбинированный output: code + screenshot + hints
- `get_code_connect_map` — mapping component → codebase file

**Figma MCP rate limits (apr 2026):**
- Starter / View seats: **6 tool calls / month** (фактически unusable)
- Full / Dev seats (Pro): не указано, но **>6/month**
- Org plan: **200 tool calls / day per seat**
- Enterprise: **600 tool calls / day per seat**

**Note:** Figma Write-to-Canvas (24.03.2026) детально разобран в [`figma_write_to_canvas_2026-03.md`](figma_write_to_canvas_2026-03.md) — там 15 tools, skills system, setup, Bitovi independent test, два разных продукта (MCP server vs `figma@claude-plugins-official` плагин).

### 2.2 Design system MCP servers

| DS | MCP server | Status | Что exposes |
|----|------------|--------|-------------|
| **Spotify Encore** | Custom internal | Live (referenced apr 2026) | DS rules → Cursor генерит aligned код. **3-layer architecture: Foundation/Style/Behavior** (на React ARIA + Base UI) |
| **Shopify Polaris** | shopify.dev MCP | Stable | Components docs + patterns. **Web Components** поддержка |
| **IBM Carbon** | carbon-mcp (official) | Stable | Tokens conversion (JSON→CSS/SCSS/JS), semantic doc search, validation |
| **Adobe Spectrum 2** | Spectrum MCP (Cloudflare Workers) | Active | List components, props, search by name/category |
| **shadcn/ui** | shadcn MCP (official `ui.shadcn.com/docs/mcp`) | **Stable v4 (Mar 2026)** | Browse/search components, install via natural language, multi-registry, **6,000+ blocks** |
| **Storybook** | Storybook MCP | Requires **Storybook 10.3+ React** | Component metadata, stories, props, generate stories, run tests |
| **Atlassian Atlaskit** | Не нашёл публичного DS-MCP <!-- CONFIDENCE: MEDIUM --> | — | Только Atlassian Rovo MCP (Jira/Confluence) |
| **GitHub Primer** | Не нашёл публичного <!-- CONFIDENCE: MEDIUM --> | — | — |
| **Twilio Paste** | Не нашёл публичного <!-- CONFIDENCE: LOW --> | — | — |

**Spotify Encore — почему это reference case (важно для backend-dev):**
- **Старая система:** 22 distinct design systems → unified Encore (45 platforms, 2000+ devices, 200 brands)
- **Re-architected в 3 layer:**
  - **Foundation** (tokens / primitives)
  - **Style** (визуал)
  - **Behavior** (interaction logic, на React ARIA + Base UI)
- *«Smaller context bubbles»* — AI reasoning над одним layer без шумa остальных
- **Figgy bot** — синхронизирует код-source-of-truth в **тысячи Figma файлов**
- **EncoreGPT** — **6 человек, 1 hackweek**, без ML/data-eng
- **Результаты:** 220K+ shared style uses (**50% YoY**), **93% dev satisfaction**

### 2.3 Reference / inspiration MCP servers

| Server | URL / Owner | Кол-во screens | Pricing |
|--------|-------------|----------------|---------|
| **Refero MCP** | refero.design/mcp (**official**) | 128K+ screens, 9K+ user flows, real shipped products (web+iOS) | Paid (subscription) |
| **Mobbin MCP** (community pdcolandrea) | github.com/pdcolandrea/mobbin-mcp | 600K+ screens, 1,100+ apps | Free (требует Mobbin auth) |
| **Studio Design MCP** (multi-source) | PyPI: studio-design-mcp (29.01.2026) | Mobbin + Dribbble + Pinterest | Free OSS |
| **UI Inspiration MCP** | mcpmarket.com/server/ui-inspiration | Mobbin via TinyFish API + fallback | Free tier |
| **Design Inspiration MCP** | github.com/YonasValentin/design-inspiration-mcp-server | Dribbble + Behance + Mobbin | Free OSS |
| **Design Systems MCP** (community) | design-systems-mcp.southleft.com/mcp | Aggregates major DS docs | Free hosted |

**Use case Refero MCP для travel/housing:** *«найди similar listing card flow для booking app»* → Refero возвращает 20 screens из Airbnb/Booking/VRBO с metadata (description, UX patterns, layout).

### 2.4 Research / testing / a11y MCP

| Server | Owner | Что делает |
|--------|-------|-----------|
| **Dovetail MCP** | Dovetail official | Read access к workspace: search transcripts, projects, published docs/highlights. PM в Cursor: *«сводка трендов customer feedback за qtr»* — AI читает workspace без переключения |
| **axe DevTools MCP** | Deque official | `analyze` (a11y scan через real browser) + `remediate` (AI fix guidance) |
| **Chrome DevTools MCP** | Google official (**v0.21.0 apr 2026**, weekly cadence) | **29 tools, 6 categories**: screenshots, a11y tree, perf trace (LCP/INP/CLS), Lighthouse audits |
| **Maze MCP** | Не нашёл официального <!-- CONFIDENCE: HIGH — нет в выдаче apr-may 2026 --> | — |

### 2.5 Workflow / docs MCP (используются дизайнерами)

| Server | Owner | Notes |
|--------|-------|-------|
| **Linear MCP** | Linear official (`linear.app/docs/mcp`) | Issues, projects, comments, **initiatives + project milestones** (feb 2026 update). **Linear Agent MCP support — 23.04.2026** |
| **Notion MCP** | Notion official (`makenotion/notion-mcp-server`) | **Hosted (recommended)** + OSS. v2.0 → Notion API 2025-09-03 (data sources). Markdown-aware editing |
| **Atlassian Remote MCP** | Atlassian official | Cloud Jira/Confluence/Compass. **OAuth 2.1 (feb 2026)**. Anthropic — **first official partner** |
| **Figma Console MCP** (3rd-party) | southleft | Turn DS into living API |

---

## 3. Workflow patterns где MCP реально нужен

### 3.1 Path 1: Design → Code (доминантный паттерн 2026)

```
Figma frame (designer)
   │
   ▼  Figma Dev Mode MCP (get_design_context)
   │
   ▼  Cursor / Claude Code
   │     ├── Code Connect mature → точный component
   │     └── No Code Connect → generic React+Tailwind
   ▼
React/TS component в репо
```

**Когда работает идеально:** DS зрелый, Code Connect настроен на core-components.
- **Affirm:** *«rebuild major product flows in <2 days, orders of magnitude speedup»*

**Когда буксует:** нет Code Connect, layout absolute-positioned, raw hex colors → MCP отдаёт generic Tailwind, нужен ручной рефактор. Speed gain ~30-40% вместо 60-80%.

### 3.2 Path 2: DS docs → AI

```
Spotify/Shopify/Carbon DS MCP
   │
   ▼  AI agent (Cursor/Claude)
   │
   ▼  Generated code aligned with DS rules
```

**Spotify:** docs exposed → Cursor reads as context → не custom impl, а Encore-aligned.
**Carbon:** token conversion (JSON → CSS/SCSS/JS) + semantic doc search.

### 3.3 Path 3: Pattern reference → Design

```
Refero MCP (128K screens) ──▶ Claude/Cursor
       │                         │
       │                         ▼
       │                    Patterns extraction
       └──▶ Figma Make ──▶ Generation
```

### 3.4 Path 4: Research → Synthesis

```
Dovetail MCP (transcripts, highlights) ──▶ Claude ──▶ Insight extraction
```

PM/researcher в Cursor: *«сводка трендов customer feedback за qtr»* — AI читает workspace без переключения.

### 3.5 Path 5: Tokens → Code (build-your-own)

```
Tokens Studio (Figma plugin) ──▶ JSON tokens файлы ──▶ Custom MCP ──▶ Style Dictionary build
```

**Note:** **отдельного «Tokens Studio MCP server» не существует** на may 2026. Build-your-own pattern документирован (см. learn.thedesignsystem.guide).

### 3.6 Multi-tool параллельный workflow (Notion Prototype Playground)

**Brian Lovin team:**
- **3-pane setup:** Claude Code terminal (left) | Cursor editor (mid) | Browser preview (right)
- **MCP stack:** Figma API MCP (extract tokens/layout/assets) + Chrome DevTools MCP (visual diff vs Figma)
- **`/figma` custom command:** automated loop — extract → implement Next.js/Tailwind → verify → iterate (до 3 раз)
- **Tech:** Next.js + Tailwind + React + TS scripts + GitHub CLI
- **Skills:** custom `find-icon` skill resolves icon naming в **5,000+ assets**
- **Voice input:** Monologue для prompting

**Brian Lovin's quote (Lenny's Newsletter, apr 2026):** *«I haven't written a single line of front-end code in 3 months»*

---

## 4. Setup matrix — install commands

### 4.1 Figma Dev Mode MCP

**Desktop server (localhost):**

```bash
# 1. В Figma desktop → Dev Mode → Inspect panel → Enable desktop MCP server
# 2. В клиенте:
claude mcp add --transport http figma-desktop http://127.0.0.1:3845/mcp
```

```json
{
  "servers": {
    "figma-desktop": {
      "type": "http",
      "url": "http://127.0.0.1:3845/mcp"
    }
  }
}
```

**Remote server (recommended):**

```bash
codex mcp add figma --url https://mcp.figma.com/mcp
```

OAuth flow в браузере, не нужен локальный Figma. Доступ только к файлам, к которым есть permission.

**Privacy plus (важно для российских команд):** Figma desktop MCP на **localhost — не отправляет код вовне** (только дизайн → AI, AI → IDE local).

### 4.2 Spotify Encore — internal, не доступен публично

### 4.3 Shopify Polaris

```bash
claude mcp add shopify-dev --url https://mcp.shopify.dev/mcp
```

### 4.4 Carbon (IBM)

```bash
# Project-scoped install в репо
# Требует IBMid auth
# carbondesignsystem.com/developing/carbon-mcp/onboarding-and-setup/
```

### 4.5 shadcn/ui

```bash
npx shadcn@latest mcp init
```

```json
{
  "mcpServers": {
    "shadcn": {
      "command": "npx",
      "args": ["-y", "shadcn@latest", "mcp"]
    }
  }
}
```

### 4.6 Penpot (OSS self-hostable)

```bash
uvx penpot-mcp
# Или: uv add penpot-mcp
# Note: montevive/penpot-mcp archived 2026-02-03 → use main penpot/penpot-mcp
```

### 4.7 Sketch — built-in, требует Sketch 2025.2.4+ (не Mac App Store)

### 4.8 Linear

```bash
claude mcp add --transport http linear https://mcp.linear.app/sse
# OAuth flow → выбор workspace
```

### 4.9 Notion

```bash
# Hosted (recommended)
claude mcp add notion https://mcp.notion.com/mcp
# OAuth, token-streaming
```

### 4.10 axe DevTools (Deque)

Через Deque developer portal → token → конфиг в `claude mcp add axe ...`. Trial для devs, enterprise pricing для production.

### 4.11 Chrome DevTools

```bash
npx chrome-devtools-mcp@latest
# Public preview, free, weekly releases
```

### 4.12 Refero

`refero.design/mcp` → подписка → install command + API key в config.

### 4.13 Anthropic Frontend Design skill (не MCP, но рядом)

```bash
/plugin install frontend-design
```

277K+ installs к Mar 2026. Workflow: skill → context → MCP servers (Figma + axe) → output.

---

## 5. Production case studies (verified)

| Компания | Стек | Источник | Метрика |
|----------|------|----------|---------|
| **Notion** | Figma MCP + Chrome DevTools MCP + Claude Code + Cursor + custom `/figma` skill | Lenny's newsletter, chatprd.ai (mar 2026) | **«3 months no frontend code»** — Brian Lovin |
| **Spotify** | Encore MCP + Figgy bot + EncoreGPT | spotify.design, intodesignsystems.com | **220K shared styles (50% YoY), 93% dev satisfaction** |
| **Affirm** | Figma MCP Server (mature DS, Code Connect) | figma.com blog | *«Orders of magnitude»* velocity, **major flows in <2 days** |
| **Vercel** | v0 + Figma MCP private beta + Cursor + Claude Code | vercel.com/blog | Design Engineering team — *«skip handoff»* |
| **Shopify** | Polaris + shopify.dev MCP (Web Components) | shopify.dev/docs | Public adoption metrics not disclosed |
| **Linear** | Cursor + Codex (apr 2026) + Claude Code parallel + own Linear Agent (23.04.2026 MCP) | linear.app/changelog, thenewstack.io | Internal redesign sped up |

---

## 6. Anthropic Skills для дизайна — рядом с MCP

| Skill | Owner | Что делает |
|-------|-------|-----------|
| **frontend-design** | Anthropic official | DS philosophy + bold typography/color/animations. Avoid «AI slop». **277K+ installs Mar 2026** |
| **brand-guidelines** | Anthropic | Apply brand consistently |
| **canvas-design** | Anthropic | Canvas-based design generation |
| **frontend-slides** | Anthropic | Generate slide decks |
| **shadcn/skills** | shadcn official | Component context, Radix+Base UI primitives, registry workflows |
| **UI/UX Pro Max** | nextlevelbuilder | **50+ styles, 161 palettes, 57 font pairings, 99 UX guidelines, 25 chart types, 10 stacks**. Auto-trigger |
| **Carbon Builder skill** | IBM | Carbon-specific code generation |
| **find-icon** (custom) | Notion (Brian Lovin) | Resolve icon names в 5K+ assets |

**Принцип:** **skill = «методология»** (как), **MCP = «коннективность»** (чем).

**Recommended combo:** UI/UX Pro Max skill + Figma MCP + axe MCP = полный стек.

---

## 7. Travel/housing app — где MCP реально помогает

### 7.1 Где MCP даёт сильное ускорение

| Дизайн-задача | MCP стек | Почему |
|---------------|----------|--------|
| **Listing card** в каталоге | Figma Dev Mode MCP + own travel-DS MCP (build later) + Refero MCP | Frame → React+Tailwind, DS-aligned, референсы Airbnb/Booking |
| **Booking flow** (date+guests+price calc) | Figma MCP + Claude Code (logic) + axe MCP | Frame отдаёт UI; Claude пишет calc; axe валидирует date picker a11y |
| **Search filters** (price/rooms/amenities) | Refero MCP + Mobbin MCP + Figma Make | Browse 100+ patterns, generate options |
| **Date picker a11y** | axe DevTools MCP + Figma MCP | Scan + AI fix guidance |
| **Onboarding flow** | Storybook MCP (если DS в Storybook) + Refero MCP | Components + reference |
| **Visual QA against design** | Chrome DevTools MCP + Figma MCP | Screenshot diff loop, как Notion |
| **Reviews UX patterns** | Refero MCP + Mobbin MCP | Booking.com / Airbnb reviews flow references |
| **Trust signals UI** | Refero MCP + own DS MCP | Verified badges, host profile patterns |

### 7.2 Где MCP не нужен

| Задача | Почему MCP лишний |
|--------|---------------------|
| **Map integration** (listings cluster) | Generic Claude (Mapbox/Leaflet) хватит — паттерны хорошо известны LLM |
| **API endpoints для backend** | REST/GraphQL описание в код-комментариях достаточно |
| **Analytics events tracking** | Простой event spec в Markdown |
| **Email templates** | Generic LLM + Tailwind |

### 7.3 Recommended LEARNING_PATH integration

| Неделя | MCP focus | Tools |
|--------|-----------|-------|
| **5** (DS basics) | shadcn MCP | Get to know component-driven DS |
| **6** (DS deep) | Carbon MCP читать как reference; build own DS skeleton | — |
| **7** (UX flow + AI) | **Figma Dev Mode MCP first setup + Cursor** | Frame → React loop |
| **8** (a11y) | **axe DevTools MCP + Chrome DevTools MCP** | Production-grade scan |
| **9** (capstone build) | **Full stack: Figma MCP + own DS MCP + Refero** | Brian Lovin pattern |
| **10** (capstone polish) | **Code to Canvas** (push prototype back to Figma) | Bidirectional |

---

## 8. Что нового в 2026 (timeline)

| Дата | Событие |
|------|---------|
| **2025-06-04** | Figma Dev Mode MCP Server beta launch |
| **jan 2026** | Penpot MCP experiment (Smashing announce) |
| **jan 2026** | Figma Make embeddable в Design/FigJam/Slides |
| **2026-02-05** | Linear MCP — initiatives + milestones |
| **feb 2026** | Atlassian Rovo MCP с **OAuth 2.1** (Anthropic — first partner) |
| **2026-02-17** | **Figma Code to Canvas** (Claude Code → editable Figma frame) |
| **mar 2026** | **shadcn/cli v4 + MCP stable**; Anthropic frontend-design skill 277K installs |
| **mar 2026** | MCP SDK **97M monthly downloads**; 10K+ public servers; 4× growth remote MCP |
| **2026-03-24** | **Figma Write-to-Canvas** (15 tools, `use_figma` primitive — детально в `figma_write_to_canvas_2026-03.md`) |
| **2026-04-17** | Claude Design GA (Opus 4.7) |
| **apr 2026** | OWASP MCP Top 10 published |
| **apr 2026** | **MCP donated to Agentic AI Foundation (Linux Foundation)** |
| **2026-04-23** | **Linear Agent MCP support** |
| **2026-04-28** | **Anthropic launches 9 Claude Connectors** (Adobe, Blender, Ableton, Autodesk +5) |

---

## 9. Limits / pitfalls / red flags

### 9.1 Token consumption — главная ловушка для Pro plan

- Каждый MCP server = постоянный context overhead (**1.5K-8K tokens / turn**)
- **5-server setup = ~55K tokens до первого сообщения**
- Claude Pro: 10-45 messages / 5h (Sonnet), меньше с Opus
- Anthropic admit (mar 2026): *«people hit Claude Code limits faster than expected»*
- **Practical:** держать ≤3 MCP активных одновременно, отключать неиспользуемые

### 9.2 No Code Connect = generic output

- Figma MCP без Code Connect → React+Tailwind generic, **без твоих компонентов**
- Mature DS workflow требует Code Connect на core components (см. Affirm)
- Без него speed gain **~30-40% вместо 60-80%**

### 9.3 Security — OWASP MCP Top 10 (2026)

- **66% сканированных серверов имели security findings** (apr 2026)
- 200K+ servers at risk per Register article (16.04.2026 design flaw)
- **52% remote MCP endpoints completely dead** в apr 2026 scan
- **Только 9% healthy**
- **Practical:** доверять только official + проверенным OSS (figma, linear, notion, anthropic, deque, shopify, ibm carbon)

### 9.4 Auth complexity

- OAuth 2.1 incremental scope consent (apr 2026 spec) — OK для production
- Tokens в env vars — OK но не commit
- Enterprise: SSO + scope-limited tokens

### 9.5 Performance / latency

- **Local stdio: 50-200ms / call**
- **Remote HTTP: 200ms-2s / call** (зависит от server)
- **Streamable HTTP лучше SSE**
- Figma desktop MCP localhost ≈ 100ms

### 9.6 Snapshot brittleness

- Этот research/snapshot — устаревает за **2-4 недели** для AI-инструментов
- MCP протокол менее volatile (open standard под Linux Foundation)
- Но **серверы** меняются часто
- **Re-check каждый месяц** для production

### 9.7 Bitovi independent test (figma_write_to_canvas_2026-03.md)

- *«Агент использует ваш DS автоматически»* — **FALSE** без явного промпта
- Output inconsistency: *«agent sometimes built features using plain frames alongside design system components»*
- `use_figma` — это `eval()`. Мощно и опасно. Для прода нужен skill-wrapper с правилами

---

## 10. Future of MCP in design (2026-2027 outlook)

1. **Standardization layer.** Storybook MCP, Tokens MCP (build-your-own pattern), Component library MCP — все DS будут exposing
2. **Bidirectional canvas-code.** Figma Code to Canvas — начало; Penpot, Sketch следом
3. **Multi-modal MCP.** Image + text + code в одном response (есть в Figma `get_design_context` уже)
4. **Cross-tool agents.** Designer в Cursor одновременно с Figma + Spotify Encore + Linear + Slack — **уже работает у Notion/Vercel**
5. **Designer-level autonomy.** Linear Agent (apr 2026) — read context, plan, write specs. Дизайн-аналог через 6-12 mo
6. **Enterprise MCP gateways.** Self-hosted с auth/audit/scope. Pre-emption через MintMCP, StackGen и т.п.
7. **Donation effect.** AAIF под Linux Foundation = более стабильный governance, меньше vendor lock-in
8. **AI-generated MCP servers.** Claude Code пишет MCP server по docs API за минуты — уже работает (apr 2026)

---

## 11. Российский / OSS контекст

### 11.1 Что есть для российских команд

- **Российских MCP-guides** на may 2026 в выдаче не нашёл; русскоязычное сообщество в основном через Medium-репосты
- **OSS self-hostable серверы** для security-sensitive проектов:
  - **Penpot MCP** (полностью OSS, self-host через Docker)
  - **Notion MCP local** (OSS) вариант, не hosted
  - **GitHub modelcontextprotocol/servers** (10K+ forks, community-built)
- **Privacy plus:** Figma desktop MCP на **localhost — не отправляет код вовне** (только дизайн → AI, AI → IDE local)
- **Geo-restrictions:** Anthropic/OpenAI API имеют geo-restrictions для РФ. Workaround — VPN или зеркала через 3rd-party proxy

### 11.2 Когда self-host критичен

- Travel/housing project с personal data (паспорта, банковские карты гостей) — никакие cloud MCP не должны видеть production data
- Use Penpot self-hosted + локальный Claude Code, но без отправки production data в cloud LLM
- Альтернатива — internal LLM (deepseek/Qwen self-host) + custom MCP

---

## Cross-references

- [`figma_write_to_canvas_2026-03.md`](figma_write_to_canvas_2026-03.md) — **Figma Write-to-Canvas детально** (15 tools, skills, setup, Bitovi test) — parent document для Figma MCP
- [`claude_ecosystem.md`](claude_ecosystem.md) — Claude Skills + Claude Design + MCP в общем
- [`figma_ai_suite.md`](figma_ai_suite.md) — Figma AI экосистема (Make, First Draft, MCP в общем)
- [`google_stitch.md`](google_stitch.md) — Stitch обзор
- [`production_workflow_deep_dive_2026.md`](production_workflow_deep_dive_2026.md) — DS production case studies (Spotify Encore, Polaris, Spectrum) — содержит подробный контекст для DS MCP servers
- [`ux_ui_tools_landscape_2026.md`](ux_ui_tools_landscape_2026.md) — карта 11 слоёв инструментов
- [`UI_UX_AI_TOOLS_2026_RESEARCH.md`](UI_UX_AI_TOOLS_2026_RESEARCH.md) — master AI 4-layer model
- [`../roadmap/07_tools_stack/05_handoff_devmode_storybook.md`](../roadmap/07_tools_stack/05_handoff_devmode_storybook.md) — Dev Mode + Code Connect + MCP в roadmap
- [`../roadmap/08_ai_era/`](../roadmap/08_ai_era/) — AI workflow паттерны

---

## Sources (top primary)

### MCP standard & ecosystem
- [Anthropic — Introducing Model Context Protocol](https://www.anthropic.com/news/model-context-protocol)
- [Modelcontextprotocol.io — Specification 2025-11-25](https://modelcontextprotocol.io/specification/2025-11-25)
- [Anthropic — Donating MCP to AAIF / Linux Foundation](https://www.anthropic.com/news/donating-the-model-context-protocol-and-establishing-of-the-agentic-ai-foundation)
- [GitHub — modelcontextprotocol/servers](https://github.com/modelcontextprotocol/servers)
- [Effloow — MCP Ecosystem in 2026 (97M installs)](https://effloow.com/articles/mcp-ecosystem-growth-100-million-installs-2026)
- [MCP Manager — Adoption Statistics 2026](https://mcpmanager.ai/blog/mcp-adoption-statistics/)
- [The Register — MCP design flaw 200K servers](https://www.theregister.com/2026/04/16/anthropic_mcp_design_flaw/)
- [MindStudio — Claude Code MCP token overhead](https://www.mindstudio.ai/blog/claude-code-mcp-server-token-overhead)
- [IntuitionLabs — Claude Skills vs MCP](https://intuitionlabs.ai/articles/claude-skills-vs-mcp)

### Figma MCP
- [Figma — Introducing Dev Mode MCP server](https://www.figma.com/blog/introducing-figma-mcp-server/)
- [Figma — Code to Canvas (Claude Code → Figma)](https://www.figma.com/blog/introducing-claude-code-to-figma/)
- [Figma developer docs — MCP server](https://developers.figma.com/docs/figma-mcp-server/)
- [Figma — Code to Canvas docs](https://developers.figma.com/docs/figma-mcp-server/code-to-canvas/)
- [Figma MCP Catalog](https://www.figma.com/mcp-catalog/)
- [Figma — Code Connect integration](https://developers.figma.com/docs/figma-mcp-server/code-connect-integration/)
- [Figma — Plans, access, permissions for MCP](https://developers.figma.com/docs/figma-mcp-server/plans-access-and-permissions/)

### Design system MCPs
- [Spotify Design — Can I get an Encore?](https://spotify.design/article/can-i-get-an-encore-spotifys-design-system-three-years-on)
- [Into Design Systems — How Spotify is Making Their DS AI-Ready](https://www.intodesignsystems.com/blog/how-spotify-design-system-ai-ready)
- [Shopify dev — Use Polaris with MCP server](https://shopify.dev/docs/api/polaris/using-mcp)
- [Carbon Design System — Carbon MCP overview](https://carbondesignsystem.com/developing/carbon-mcp/overview/)
- [shadcn/ui — MCP Server docs](https://ui.shadcn.com/docs/mcp)
- [shadcn/ui — Skills](https://ui.shadcn.com/docs/skills)
- [Storybook docs — MCP server overview](https://storybook.js.org/docs/ai/mcp/overview)
- [Storybook blog — MCP sneak peek](https://storybook.js.org/blog/storybook-mcp-sneak-peek/)

### Other design tool MCPs
- [Refero MCP](https://refero.design/mcp)
- [Refero — Getting Started](https://doc.refero.design/mcp/getting-started)
- [Penpot — MCP server](https://help.penpot.app/mcp/)
- [Penpot MCP GitHub](https://github.com/penpot/penpot-mcp)
- [Smashing Magazine — Penpot MCP experiments](https://www.smashingmagazine.com/2026/01/penpot-experimenting-mcp-servers-ai-powered-design-workflows/)
- [Sketch — MCP Server docs](https://www.sketch.com/docs/mcp-server/)
- [Adobe Firefly — Integrating MCP](https://docs.firefly.ai/integrations/mcp)
- [Adobe Express MCP](https://developer.adobe.com/express/add-ons/docs/guides/getting-started/local-development/mcp-server)
- [Adobe for Creativity in Claude](https://developer.adobe.com/adobe-for-creativity/)
- [Buildfastwithai — Claude Connectors for Creative Tools (2026)](https://www.buildfastwithai.com/blogs/claude-connectors-creative-tools-2026)

### Workflow MCPs
- [Linear docs — MCP server](https://linear.app/docs/mcp)
- [Linear changelog — MCP for product management](https://linear.app/changelog/2026-02-05-linear-mcp-for-product-management)
- [Linear changelog — Linear Agent MCP support](https://linear.app/changelog/2026-04-23-linear-agent-mcp-support)
- [Notion — Hosted MCP server inside look](https://www.notion.com/blog/notions-hosted-mcp-server-an-inside-look)
- [Notion MCP GitHub](https://github.com/makenotion/notion-mcp-server)
- [Atlassian — Remote MCP Server announcement](https://www.atlassian.com/blog/announcements/remote-mcp-server)

### Research / a11y / DevTools
- [Dovetail — How and why we built MCP server](https://dovetail.com/blog/how-and-why-we-built-dovetail-mcp-server/)
- [Dovetail MCP docs](https://docs.dovetail.com/integrations/mcp-server)
- [Deque axe MCP Server](https://www.deque.com/axe/mcp-server/)
- [Chrome DevTools MCP — Chrome for Developers blog](https://developer.chrome.com/blog/chrome-devtools-mcp)
- [Chrome DevTools MCP GitHub](https://github.com/ChromeDevTools/chrome-devtools-mcp)

### Production case studies
- [ChatPRD — Notion Prototype Playground (Brian Lovin)](https://www.chatprd.ai/how-i-ai/how-notion-designs-with-ai-brian-lovins-prototype-playground-and-claude-code-workflows)
- [Lenny's Newsletter — "I haven't written a single line of front-end code"](https://www.lennysnewsletter.com/p/i-havent-written-a-single-line-of)
- [Vercel — Working with Figma + custom DS in v0](https://vercel.com/blog/working-with-figma-and-custom-design-systems-in-v0)
- [Vercel — Bridging design and code with v0](https://vercel.com/blog/bridging-the-gap-between-design-and-code-with-v0)
- [Vercel — Design Engineering at Vercel](https://vercel.com/blog/design-engineering-at-vercel)
- [The New Stack — Cursor, Claude Code, Codex merging](https://thenewstack.io/ai-coding-tool-stack/)

### Skills
- [Anthropic Frontend Design plugin](https://claude.com/plugins/frontend-design)
- [UI UX Pro Max skill](https://ui-ux-pro-max-skill.nextlevelbuilder.io/)

### Build-your-own
- [Build your own MCP server for design tokens](https://learn.thedesignsystem.guide/p/build-your-own-mcp-server-for-design)

---

## Changelog

- **2026-05-01** — создан как research-snapshot. 5-й параллельный research-агент (web-search, apr-may 2026 verification, 40+ официальных источников). Дополняет `figma_write_to_canvas_2026-03.md` (Figma MCP детально с 24.03.2026), `claude_ecosystem.md` (Skills+MCP), `production_workflow_deep_dive_2026.md` (Spotify Encore+Polaris+Carbon DS). Полный inventory MCP-серверов для дизайна по 5 категориям, workflow patterns, production-кейсы Notion/Spotify/Affirm/Vercel/Linear, OWASP security, future outlook 2026-2027, российский/OSS контекст. ~700 строк.
