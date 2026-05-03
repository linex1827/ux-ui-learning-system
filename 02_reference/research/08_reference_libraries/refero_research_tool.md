# Refero — AI-native reference library с MCP integration (2026-05-03)

## TL;DR

Refero ([refero.design](https://refero.design)) — design research tool новой генерации (founded 2024, активный рост 2025-2026), позиционируемый как **«дизайн-ресерч для людей и AI агентов»**. Главное отличие от Mobbin — **MCP integration** (Model Context Protocol): Claude Code, Cursor и другие AI-агенты получают **structured access** к 130 000+ screens, 10 000+ flows, 87 UX patterns через 4 MCP tools. Pro план **~$10-12/мес** annual, Education **40% off**, 8000 tool calls/мес. Versia 4.0 (2025) добавила user flows + AI-powered visual «find similar» search. Single critical tool для backend-dev'а, использующего Claude Code daily.

---

## 1. Что это (overview)

**Refero** — пытается переосмыслить design reference library под AI-augmented workflow. Основные тезисы команды:

> «Вместо того чтобы прыгать в код, твой агент сначала исследует references, извлекает специфические patterns, и потом дизайнит с craft rules для typography, color, spacing, и motion.»

Это формализованная **research-first methodology**, встроенная в AI-агента через MCP. Аналог в backend-мире: вместо «AI пишет код наугад» — «AI сначала reads docs, examples, лучшие practices через structured queries».

### 1.1 Двойная аудитория

```
Refero
├── For humans     ← классический browsing (как Mobbin)
│   ├── Search by page type, UX pattern, company, plain language
│   ├── Visual «find similar» — drag-drop screenshot
│   └── Curated structured patterns
│
└── For AI agents   ← MCP-native, structured access
    ├── 4 tools (search/detail для screens + flows)
    ├── Returns metadata (UX patterns, UI elements, layout)
    └── 8000 tool calls/month (Pro)
```

### 1.2 История

- **2024:** launch как «Refero Design» (Product Hunt feature)
- **2025-2024:** versia 4.0 — добавлены user flows (6000+) и AI-powered search
- **2025-2026:** MCP integration → одна из первых reference tool с native Claude Code support
- **2026-05:** активный рост, weekly updates, 130K+ screens

### 1.3 Команда + community

- Open-source skill repository: [github.com/referodesign/refero_skill](https://github.com/referodesign/refero_skill) — Claude skill formalization
- Lobehub integration: [lobehub.com/skills/...refero-design](https://lobehub.com/skills/neversight-learn-skills.dev-refero-design)
- Glama MCP catalog: [glama.ai/mcp/servers/lorecraft-io/refero-design-mcp](https://glama.ai/mcp/servers/lorecraft-io/refero-design-mcp)

Это **не** маленький side-project — Refero активно развивается в ecosystem'е MCP-первых tools.

---

## 2. Scope и data (numbers)

На май 2026:

| Метрика | Значение | Сравнение с Mobbin |
|---------|----------|---------------------|
| Total screens | **125 000-130 000+** | ~5× меньше Mobbin |
| Total flows | **9 000-10 000+** | ~30× меньше Mobbin |
| Apps covered | **400+ best-in-class** | ~3× меньше Mobbin (но curation тщательнее) |
| UX patterns | **87 structured** | Mobbin не классифицирует так |
| Platforms | **Web + iOS** | Нет Android (limitation) |
| MCP tools | **4** (search/detail × screens/flows) | Mobbin не имеет MCP |
| Update frequency | **Weekly** | Like Mobbin |
| Tool calls (Pro) | **8000/month** | n/a |

**Структура контента:**

```
Refero
├── Apps           ← curated 400+ best-in-class
├── Pages          ← page-type taxonomy (pricing, settings, dashboard, paywall)
├── User Flows     ← 9000+ end-to-end flows (added 4.0)
├── UI Patterns    ← 87 structured (modal, toast, breadcrumb, etc.)
├── UI Elements    ← atomic level
└── AI Search      ← visual «find similar» + plain language queries
```

**Key apps представлены:** Linear, Notion, Stripe, Vercel, Figma, Arc, Raycast, Superhuman, Cron, Loom, Pitch, Height, Coda, Webflow, Framer — то есть **best-in-class SaaS/productivity** с **сильным emphasis на web**.

**Travel/housing coverage** — слабее чем у Mobbin (Refero focused на SaaS/productivity). Для travel project Refero — **secondary**, не primary.

---

## 3. Pricing 2026

**Источник:** [refero.design/pricing](https://refero.design/pricing) (verified май 2026), affiliate sources, Tenereteam coupons.

### 3.1 Tiers

| Tier | Цена 2026 | Что входит |
|------|-----------|------------|
| **Free** | $0 | Browse limited, no MCP, no full search |
| **Pro (monthly)** | ~$14/мес | Full library, AI search, MCP 8K calls/мес |
| **Pro (annual)** | **~$10-12/мес** ($120-144/year) | **33% saving over monthly**, MCP включён |
| **Business** | Custom (от $300+/мес) | Higher MCP limits, custom integrations |
| **Education** | **40% off Pro** | Apply via student email |

**NB:** точная Pro цена варьирует в источниках ($10, $12, $14) — Refero часто A/B тестирует pricing. Verify directly на [refero.design/pricing](https://refero.design/pricing).

### 3.2 Промокоды (verified 2026-04-05)

- 33% off коупоны на yearly (affiliateweapons.com)
- Periodic 60% off promotions (Tenereteam)
- 40% Education discount при apply через main@refero.design

### 3.3 Pricing positioning

```
Mobbin Pro:    $14/мес annual ($168/year)  ← industry default
Refero Pro:    ~$10-12/мес annual          ← 15-30% дешевле
Page Flows:    $8.25/мес annual            ← cheapest paid
```

**Why Refero дешевле Mobbin:** меньшая база, более узкий focus (SaaS/productivity > mobile-first), но **более structured** для AI workflow.

---

## 4. Когда использовать (use cases)

### 4.1 Когда Refero >> Mobbin

| Сценарий | Почему Refero |
|----------|---------------|
| **Использую Claude Code daily** | MCP даёт agent access к library без manual screenshots |
| **Research-driven design** | Structured UX patterns + metadata = systematic |
| **Web-first product** | Coverage веба сильнее чем у Mobbin |
| **SaaS/productivity tools** | 400+ best-in-class в этой нише |
| **AI agent workflow** | 4 MCP tools (search/detail screens/flows) = automation |
| **Visual search** | Drag-drop screenshot → «find similar» |
| **Bootstrap budget** | $120/year vs Mobbin $168/year |

### 4.2 Когда Mobbin >> Refero

- Mobile-first work (Mobbin Android + iOS, Refero Web + iOS only)
- Massive scale needed (Mobbin 5× больше)
- Travel/booking specifically (Mobbin лучше для verticals)
- Не используешь Claude Code/Cursor (MCP не релевантен)
- Standard team workflow (Mobbin Team plan более mature)

### 4.3 Best combination

**Optimal stack для backend-dev'а с Claude Code:**

```
Mobbin Pro       ($14/мес annual)  ← breadth, mobile, travel
Refero Pro       (~$10/мес annual)  ← AI workflow + SaaS depth
Page Flows       ($8.25/мес annual) ← video flows для booking/checkout
─────────────────
Total:           ~$32/мес ($385/year)

= covers 95% professional UX research need
```

---

## 5. Workflow practical (как backend-dev'у применить)

### 5.1 MCP setup (Claude Code)

**Источник:** [doc.refero.design/mcp/getting-started](https://doc.refero.design/mcp/getting-started)

```bash
# 1. Add Refero MCP to Claude Code
claude mcp add --transport http refero https://api.refero.design/mcp

# 2. Restart Claude Code
# 3. First call → browser opens for auth с Refero account
# 4. Subsequent calls auto-authenticated
```

**For Cursor:**

```json
// .cursor/mcp.json
{
  "mcpServers": {
    "refero": {
      "transport": "http",
      "url": "https://api.refero.design/mcp"
    }
  }
}
```

### 5.2 4 MCP tools

| Tool | Purpose | Returns |
|------|---------|---------|
| `search_screens` | Find screens by query/filter | List of screens с metadata |
| `get_screen_detail` | Detailed info про specific screen | UX patterns, UI elements, layout, source app |
| `search_flows` | Find user flows by query/filter | List of flows |
| `get_flow_detail` | Detailed info про specific flow | Step-by-step structure, screens involved |

### 5.3 Example queries (verbatim из docs)

```
You: «Find onboarding flows from fintech apps»
Claude (via Refero MCP): [returns 12 fintech onboarding flows from Stripe, Mercury, Brex, ...]

You: «Show me how Linear handles empty states»
Claude (via Refero MCP): [returns 8 Linear empty state screens with metadata]

You: «What's the typical paywall pattern для productivity apps?»
Claude (via Refero MCP): [aggregates pattern data из 30+ apps]
```

### 5.4 Workflow патерн «research before design»

**Без Refero MCP:**

```
1. Open Mobbin → manual search «paywall»
2. Browse 100 screens → screenshot 10
3. Open Figma → start designing
4. Realize edge case missed → back to Mobbin
```

**С Refero MCP в Claude Code:**

```
You: «I'm designing a paywall для travel booking app.
      Research best practices, then suggest a pattern.»

Claude:
  → calls refero.search_screens(query: "paywall travel booking")
  → calls refero.get_flow_detail(id: ...)  для top 3
  → analyzes structured metadata
  → returns: «Based on 23 paywall patterns from Booking.com, Hopper, Klook...
              Common elements: ...
              Recommended pattern для travel: ...»
```

Это **исключает manual research labor**. Backend-dev знакомый с этим — **MCP это для дизайна то же что LSP (Language Server Protocol) для кода**.

### 5.5 Tool call budget

**8000/month** на Pro — кажется много, но:

```
Average research session: 20-50 calls (search + multiple details)
Daily session × 22 working days = ~600/day
Heavy use: 2000-3000/month = comfortable

If hit limit: upgrade на Business plan, или batch queries (search returns multiple results = 1 call).
```

---

## 6. Сравнение с альтернативами

| Аспект | Refero | Mobbin | Page Flows | UX Archive | Nicelydone |
|--------|--------|--------|------------|------------|------------|
| **AI/MCP** | **Native (4 tools)** | — | — | — | — |
| **Visual search** | **Yes** | Limited | — | — | Text search |
| **Structured metadata** | **Yes (87 UX patterns)** | Tags only | Annotations | Folders | Tags |
| **Mobile coverage** | iOS only | **iOS + Android** | iOS + Android | iOS-focus | Web only |
| **Web coverage** | **High** | Medium | High | Low | **High SaaS** |
| **Total screens** | 130K | **600K** | 79K | n/a | 224K |
| **Apps** | 400 (curated) | **1150** | 20K (long tail) | n/a | 500 |
| **Pricing/year** | **$120-144** | $168 | $99 | $84-144 | Free + paid |
| **Update freq** | Weekly | Weekly | Weekly | Community | Weekly |
| **Education** | **40%** | 50% (2 years) | — | — | — |
| **Best for** | **Claude Code/Cursor users, SaaS** | **Industry default** | **Video flows** | Personal repos | SaaS dashboards |

**Verdict:** Refero **не replacement** для Mobbin (база меньше). **Дополнение** для backend-dev'а с Claude Code workflow — критичное.

---

## 7. Limitations / red flags

### 7.1 Объективные ограничения

- **Меньшая база** — 130K vs Mobbin 600K. Если нужна максимальная breadth — Mobbin.
- **No Android** — Refero focused на iOS + Web. Для Android research → Mobbin.
- **Travel coverage слабая** — productivity/SaaS focus. Booking.com flows есть, но не глубокие.
- **MCP brand-new технология** — могут быть bugs, occasional re-auth, rate limits.
- **Tool calls limit** — 8000/мес comfortable, но heavy usage может упереться.

### 7.2 Vendor risk

- **Founded 2024** — youngest player в reference space. Risk закрытия выше чем Mobbin (8 лет).
- **MCP technology fast-moving** — Anthropic меняет MCP spec, breaking changes возможны.
- **Pricing volatility** — A/B testing цен ($10/$12/$14) часто. Annual lock-in осторожно.

### 7.3 Workflow red flags

- **Hallucination risk** — даже с MCP, Claude может «галлюцинировать» паттерны, не точно из данных. Verify через actual screen browsing.
- **Over-reliance on AI** — может атрофировать «насмотренность» (designer intuition). Использовать как augmentation, не замену browsing.
- **Visual «find similar»** — не всегда accurate. Хорошо для inspiration, не для exact match.

### 7.4 Когда Refero overkill

- Если **не используешь** Claude Code или Cursor — MCP value = 0
- Если фокус **mobile only** — Mobbin лучше
- Если **bootstrap budget** — Banani.co + UX Archive free хватит

---

## 8. Travel/housing app applicability (это user's project)

Refero для travel project — **полезно, но не critical**. Главная ценность — через MCP в Claude Code workflow.

### 8.1 Travel coverage assessment

```
Booking.com:    есть, ~50 screens, ограничено
Airbnb:         есть, ~80 screens, web-focused
Vrbo:           limited
Hopper:         есть, ~30 screens
Tripadvisor:    есть, ~40 screens
Klook:          есть, limited
Expedia:        есть, ~40 screens

Total travel apps: ~12-15 apps представлены
vs Mobbin: 60+ travel apps
```

**Verdict:** Refero показывает best-in-class travel apps с **sufficient depth**, но не широту Mobbin. Для **deep dive в Booking.com/Airbnb** — достаточно. Для **competitive landscape** — Mobbin.

### 8.2 Killer use case для travel project

**Через Claude Code:**

```
You: «Design booking flow для apartment rental app.
      Research how Airbnb, Vrbo, и Booking.com handle:
      - date selection
      - guest count
      - cancellation policy display
      - payment methods
      Give me structured comparison + recommended pattern.»

Claude (через Refero MCP):
  → 4-8 search/detail calls
  → returns:
     «Comparison table:
      Date selection:
        Airbnb: bottom sheet calendar, flexible dates option
        Vrbo: modal calendar, exact dates
        Booking: inline calendar, urgency timing
      Guest count:
        Airbnb: stepper component, age groups
        Vrbo: dropdown
        Booking: stepper, no age groups
      ...
      Recommended pattern: hybrid Airbnb + Booking based on your context»
```

Это **20 минут работы вместо 2 часов** manual research. Для backend-dev'а с deadline pressure — game changer.

### 8.3 Workflow integration

**Recommended stack для travel project (week 7-10):**

```
1. Refero MCP в Claude Code      ← AI-augmented research
2. Mobbin browsing (manual)       ← deep travel scope
3. Page Flows video               ← booking flow timing
4. Refero visual «find similar»   ← inspiration phase
```

Все 4 = $32/мес ($385/year). По сравнению с одним senior designer'ом за $50-100/час — несколько часов saved уже окупает стоимость.

### 8.4 Skills repository

[github.com/referodesign/refero_skill](https://github.com/referodesign/refero_skill) — **official Claude skill** для Refero. Это уже **готовый prompt + tool integration**, не просто MCP. Стоит изучить и форкнуть для своего travel project (custom queries, project-specific defaults).

---

## Further reading

- [Refero MCP documentation](https://doc.refero.design/mcp/getting-started) — setup + tools reference
- [Refero MCP page](https://refero.design/mcp) — overview + use cases
- [Refero on Product Hunt](https://www.producthunt.com/products/refero) — community reviews
- [Refero Skill on GitHub](https://github.com/referodesign/refero_skill) — official Claude skill
- [Refero MCP on Glama](https://glama.ai/mcp/servers/lorecraft-io/refero-design-mcp) — MCP catalog entry
- [Mobbin vs Refero comparison](https://toolfolio.io/productive-value/mobbin-vs-refero) — independent analysis
- [Refero MCP demo (YouTube)](https://www.youtube.com/watch?v=ekqcyCis_WU) — «Give Your AI Agent Design Taste»

## Cross-references

- [`./mobbin_deep_dive.md`](./mobbin_deep_dive.md) — primary reference, Refero дополняет AI-workflow
- [`./page_flows_user_journeys.md`](./page_flows_user_journeys.md) — video flows complement
- [`./nicelydone_saas_patterns.md`](./nicelydone_saas_patterns.md) — SaaS-specific альтернатива (без MCP)
- [`../01_foundation/ux_ui_tools_landscape_2026.md`](../01_foundation/ux_ui_tools_landscape_2026.md) — карта 11 слоёв, Refero в L0 + L10 (AI Acceleration)
- [`../03_ux_design/interaction_patterns.md`](../03_ux_design/interaction_patterns.md) — patterns extractable через Refero MCP

## Changelog

- 2026-05-03 — создан
