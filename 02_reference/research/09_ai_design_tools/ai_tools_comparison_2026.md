# AI Design Tools 2026 — Comparison Matrix (booking flow head-to-head)

> Snapshot 2026-05-03. Single use case (booking жильё → бронь) для прямого сравнения 11 AI design tools.

## TL;DR

11 AI design tools на одной задаче: **booking flow для travel-app (5 экранов: search → results → listing → booking → confirmation)**. Группы: design-tools (Figma Make, First Draft, Stitch, Claude Design, Uizard, Visily, UX Pilot), site-builders (Relume, Framer AI), code-builders (v0, Bolt.new, Lovable). Главный insight: **нет одного победителя** — каждый tool в своей нише. Backend-dev, переходящий в дизайнера, должен освоить **Figma core + 1 AI design + 1 AI code** (не все 11).

---

## 1. Что включено (11 tools)

### A. Design tools (генерация UI mockups в визуальный редактор)

1. **Figma Make** — prompt → React-прототип с Supabase backend
2. **Figma First Draft** — prompt → editable Figma file
3. **Google Stitch** — prompt → UI + frontend code (free, Google Labs)
4. **Claude Design** — prompt → дизайны/прототипы внутри Claude Pro/Max
5. **Uizard** — prompt → drag-and-drop mockups (для нон-дизайнеров)
6. **Visily** — prompt + templates → editable wireframes (с design controls)
7. **UX Pilot** — prompt → AI-iterated screens (с heatmaps, design review)

### B. Site builders (генерация marketing sites)

8. **Relume** — sitemap + wireframes + style guide → export в Figma/Webflow
9. **Framer AI** — prompt → marketing site внутри Framer ecosystem (с hosting)

### C. Code builders (генерация production-кода)

10. **v0 by Vercel** — prompt → React/Next.js + shadcn/ui app
11. **Bolt.new** — prompt → full-stack web-app в WebContainer
12. **Lovable** — prompt → React + Supabase + Stripe + auto-deploy

(Bolt.new + Lovable не AI design tools strictly, но в 2026 frontier — это «design IS code», поэтому включены.)

---

## 2. Полная сравнительная таблица

| Tool | Цена базовая | Free tier | Output | Multi-screen | Real-time collab | Code export | Best nieche |
|------|--------------|-----------|--------|--------------|-------------------|-------------|-------------|
| **Figma Make** | $16/mo Full seat + AI credits | 500 кредитов | React + Supabase | Да | **Native** | Да (через Make) | Figma users, prototype + backend |
| **Figma First Draft** | $16/mo Full seat | 500 кредитов | Editable Figma file | Да (basic) | **Native** | Через Make/MCP | Figma users, быстрый старт |
| **Google Stitch** | **Free (Labs)** | 550 ген/мес | UI + HTML/Tailwind/JSX | Да (до 5) | Нет | Да | Free exploration, vibe-design |
| **Claude Design** | В Pro/Max/Team | По плану | Designs/prototypes/slides | Да | Через ссылку | Авто из codebase | Claude users, integrated workflow |
| **Uizard** | $19/mo seat | 3 ген/мес | Drag-and-drop mockup | Да (Autodesigner 2.0) | Basic | HTML/CSS basic | Founders/PM solo, mobile apps |
| **Visily** | $11/mo seat | 2 boards | Editable wireframe | Да (templates) | **Strong** | Plugin to Figma | Teams + non-designers |
| **UX Pilot** | $14/mo Standard | ~7 screens | AI-iterated screens | Да (Pro unlimited) | Basic | HTML/CSS, Figma sync | Solo + AI iteration + a11y |
| **Relume** | $32/mo Starter | 30 components | Wireframes (Figma/Webflow/React) | N/A (sitemap) | Basic | Webflow/React | Webflow agencies, marketing sites |
| **Framer AI** | $10–30/mo | 1000 pages on subdomain | Live marketing site | N/A (single page) | **Native** | Через export | Designer-led marketing/portfolio |
| **v0 by Vercel** | $20/mo Premium | $5 credits/mo | Production React + shadcn | Да | Через Vercel | Yes (deploy) | Frontend devs, design-focused |
| **Bolt.new** | $25/mo Pro | 1M tokens/mo | Full-stack в WebContainer | Да | Browser-based | GitHub/StackBlitz | Rapid full-stack prototypes |
| **Lovable** | $25/mo Pro | 5 daily / 30 monthly | Full-stack + Supabase + Stripe | Да | **Unlimited users на Pro** | GitHub export | MVPs с backend, non-tech founders |

---

## 3. Booking flow head-to-head: 5 screens

**Single use case:** Mobile app для аренды квартир в Алматы.

**Screens:**
1. **Search** — карта + filters (даты, цена, гости)
2. **Results** — листинги-карточки (фото, цена, рейтинг)
3. **Listing detail** — фото-галерея, описание, host, amenities
4. **Booking** — date picker, guests, payment summary
5. **Confirmation** — детали брони, host contact, share

### A. Design tools

#### 1. Figma Make
**Prompt:** «Mobile booking app for short-term rentals, 5 screens: search with map and filters, results with cards, listing detail with photos and amenities, booking with date picker and payment, confirmation. Modern minimalist, terracotta primary.»

- **Time:** 2–3 минуты на генерацию
- **Output:** React-прототип + Supabase backend (заглушки данных)
- **Quality:** Solid; native Figma integration через Make Kits/Attachments
- **Limitations:** Кредиты сгорают (150–700 на промпт); нужен Full seat ($16/mo)
- **Verdict:** Best для Figma-юзеров, кому нужен **clickable + backend заглушка**

#### 2. Figma First Draft
- **Time:** 30–60 секунд
- **Output:** Editable Figma file с Auto Layout, basic компоненты
- **Quality:** Generic, нужно докручивать
- **Limitations:** После любого manual edit нельзя refine с prompt'ами (см. Help Center)
- **Verdict:** Best для **starter point** в Figma, дальше — manual работа

#### 3. Google Stitch
**Prompt** (тот же).
- **Time:** 1–2 минуты на 5 связанных экранов (multi-screen mode)
- **Output:** UI + HTML/Tailwind/JSX, paste-to-Figma plugin
- **Quality:** High (Gemini 3 Pro); по отзывам — лучше Uizard, on-par с Figma Make для exploration
- **Limitations:** Static, non-responsive; accessibility часто провальна (contrast); нет real-time collab; недоступен в ряде регионов
- **Verdict:** **Free, fast, no-commitment** exploration. Best когда «попробовать 5 вариантов и выбрать»

#### 4. Claude Design
- **Time:** 2–4 минуты в Claude Pro chat ($20/mo) или Max ($100/mo)
- **Output:** Designs/prototypes/slides; интеграция с Canva (PPTX export)
- **Quality:** Hi-fi, лучше всех в text-to-design (по pure AI quality)
- **Limitations:** Не visual editor, нельзя точечно править; вся итерация через chat
- **Verdict:** Best для **Claude Pro/Max users**, кто уже работает с Claude для других задач — integrated workflow

#### 5. Uizard
- **Time:** 30–60 секунд (Autodesigner 2.0)
- **Output:** Drag-and-drop mockups, mobile-optimized
- **Quality:** Generic, mobile-better-than-desktop
- **Limitations:** Free tier — только 3 ген/мес (бесполезен); $19/mo обязателен; Figma export теряет Auto Layout
- **Verdict:** Best для **founders/PM**, кому нужна clickable demo за час; **избыточен** если есть Figma

#### 6. Visily
- **Time:** 30–60 секунд + дальше manual (Visily лучше как стартовая точка для team work)
- **Output:** Editable Hi-Fi wireframes; team-collab сильная
- **Quality:** Generic AI, но editing depth компенсирует
- **Limitations:** Только Hi-fi (нет lo-fi mode), нет heatmaps, watermark на free
- **Verdict:** Best для **team work**, где PM/dev'ы тоже хотят править

#### 7. UX Pilot
- **Time:** 1–2 минуты на 5 экранов
- **Output:** Hi-Fi screens с design review (a11y/contrast checks) + heatmaps
- **Quality:** Best AI quality среди design tools (по LogRocket review)
- **Limitations:** Нельзя глубоко править руками; $22/mo за unlimited flows
- **Verdict:** Best для **solo designer + AI-iteration**, кому важна speed + UX validation

### B. Site builders (для marketing landing, НЕ app)

#### 8. Relume
**Use case:** marketing landing для booking app (не сами screens приложения).

- **Time:** sitemap (15 sec) → wireframes (1-click) → style guide → 4–8 часов на полишинг в Webflow
- **Output:** Webflow/Figma/React export
- **Quality:** Profession-grade marketing site
- **Verdict:** **Не для app screens**. Best для **marketing landing**, рекламирующий booking app

#### 9. Framer AI
**Use case:** end-to-end marketing site + portfolio для booking app case study.

- **Time:** 30 секунд генерация + 4–8 часов полишинг + deploy
- **Output:** Live marketing site на Framer hosting
- **Verdict:** **Не для app screens**. Best для **end-to-end marketing/portfolio**

### C. Code builders (full-stack приложение)

#### 10. v0 by Vercel
**Prompt:** «Booking app for short-term rentals, 5 screens, mobile-first, terracotta primary»
- **Time:** 2–4 минуты на компоненты
- **Output:** Production React + shadcn/ui, deploy на Vercel
- **Quality:** **Cleanest UI components** среди всех code builders (по AddyO substack)
- **Limitations:** Нет backend (no database, no auth, no API routes); только frontend
- **Verdict:** Best для **frontend dev**, кто хочет AI-сгенерированные компоненты + сам напишет backend

#### 11. Bolt.new
- **Time:** 5–10 минут на full-stack prototype в WebContainer
- **Output:** Полностью работающий код (frontend + basic backend) в браузере
- **Quality:** Solid, но tokens сгорают быстро на сложных проектах
- **Limitations:** Нет встроенной DB (нужно добавлять Supabase манально); $25/mo за 10M токенов
- **Verdict:** Best для **rapid full-stack prototype**, когда не критичны DB/auth из коробки

#### 12. Lovable
- **Time:** 5–10 минут на full-stack + auto-deploy
- **Output:** React + Supabase (DB + auth) + Stripe (payments) + Lovable hosting
- **Quality:** Best для full-stack MVP с минимумом тех знаний
- **Limitations:** Credits-based (1 prompt = 1 credit, 100/mo на Pro); сложно делать сложные кастомизации; vendor lock-in
- **Verdict:** Best для **non-tech founders / PMs**, кто хочет **MVP за день с реальным backend**

---

## 4. Strengths/Weaknesses summary

### Лучшие в категориях (apr–may 2026)

| Категория | Winner | Runner-up |
|-----------|--------|-----------|
| **Best free** | Stitch (550 ген/mo) | Visily Free (2 boards) |
| **Best for Figma users** | Figma Make | First Draft |
| **Best AI quality (design)** | Claude Design / UX Pilot | Stitch |
| **Best editing depth** | Visily | Figma First Draft |
| **Best for teams collab** | Figma Make | Visily |
| **Best for non-designers** | Visily / Uizard | Stitch |
| **Best for AI-iteration speed** | Stitch / UX Pilot | Figma Make |
| **Best for a11y/heuristic review** | UX Pilot (уникален) | Claude Design |
| **Best for marketing sites** | Framer AI / Relume | Webflow + Wix Studio |
| **Best for full-stack code** | Lovable | Bolt.new |
| **Best for clean React components** | v0 | Bolt.new |
| **Best for mobile prototypes** | Uizard / Stitch | Visily |
| **Best for desktop dashboards** | Visily / Figma Make | UX Pilot |

### Pricing tier comparison (для одного user, year)

| Tool | Annual cost | Sweet spot |
|------|-------------|------------|
| Stitch | **$0** | Free, рай для exploration |
| Visily Pro | $132 | Cheapest для team work с design controls |
| UX Pilot Standard | $168 | AI quality + heatmaps на бюджет |
| Figma Make/First Draft | $192 (Full seat $16/mo) | Если уже Figma user |
| Uizard Pro | $228 | Только если non-Figma user |
| Claude Pro | $240 | Если уже используешь Claude для других задач |
| v0 Premium | $240 | Frontend dev, full-stack отдельно |
| UX Pilot Pro | $264 | Heavy AI iteration, unlimited flows |
| Bolt.new Pro | $300 | Rapid full-stack |
| Lovable Pro | $300 | Full-stack + Supabase + Stripe |
| Framer Pro | $360 | Marketing site end-to-end |
| Relume Pro | $480 | Webflow agency workflow |

**Cheapest combo для capstone (week 9–10):**
- Figma Pro Full seat ($192/y) + Stitch Free + Framer Free subdomain = $192/y end-to-end
- Если бюджет = 0: Stitch Free + Framer Free + Figma Starter Free (limited) = $0 (но без Figma Pro features)

---

## 5. Decision tree

### Главный вопрос: что генерируешь?

```
Что нужно сгенерировать?

├── App UI (mobile/web product)
│   ├── Уже Figma?
│   │   ├── Да → Figma Make + First Draft (one stack)
│   │   └── Нет → Stitch (free) или Visily ($11/mo) для teams
│   ├── Нужен heatmaps + a11y review?
│   │   └── UX Pilot ($14–22/mo, уникален)
│   └── Нужна demo за час, ты non-designer?
│       └── Uizard ($19/mo) или Visily ($11/mo)
│
├── Marketing landing / portfolio
│   ├── Нужен hosting end-to-end?
│   │   └── Framer AI ($10–30/mo, custom domain)
│   ├── Нужен sitemap + wireframe ускорить?
│   │   └── Relume ($32/mo) → Webflow ($14/mo)
│   └── Бюджет $0?
│       └── Framer Free (subdomain) или Stitch + ручной перенос
│
├── Full-stack web-app с backend
│   ├── Тех-фон, нужен clean React?
│   │   └── v0 ($20/mo) — frontend; backend сам
│   ├── Rapid prototype, OK с tokens?
│   │   └── Bolt.new ($25/mo, WebContainer)
│   └── Non-tech, нужна полная app с DB+payments?
│       └── Lovable ($25/mo, Supabase + Stripe + deploy)
│
└── Slides / decks / presentations
    └── Claude Design (в Claude Pro/Max, $20–100/mo) — PPTX export через Canva
```

### Backend-dev → designer specific path (для проекта пользователя)

```
Сейчас (week 1–2): Foundation + visual fundamentals
└── Figma Free + Stitch Free (exploration, $0)

Week 3–4: Typography + color + layout
└── Figma Free + First Draft (Pro $20/mo если хочешь больше credits)

Week 5–6: Design systems
└── Figma Pro ($20/mo) + Tokens Studio plugin

Week 7–8: UX flow + AI
└── Figma Pro + UX Pilot Pro ($22/mo, 1 месяц trial)
    + Claude Design (если уже Claude Pro/Max)

Week 9–10: Capstone
└── Figma Pro + Make для capstone screens
    + Framer Mini ($5/mo) для marketing landing/portfolio

TOTAL стоимость 10 weeks: ~$80–150
(если базово: Figma Free + Stitch Free + Framer Free = $0)
```

---

## 6. Honest take по trends (apr–may 2026)

### Что выиграло за 2024–2026

- **End-to-end-tools** (Figma Make, Lovable, Framer AI) > отдельные point-tools
- **Free tier generous** (Stitch, Framer) > paid-only (Uizard)
- **Bidirectional Figma sync** (UX Pilot, v0) > one-way export (старые tools)
- **Multi-screen flows native** (Stitch до 5, UX Pilot Pro unlimited) > single-screen

### Что проиграло

- **Standalone wireframe tools** без Figma integration (Whimsical, Balsamiq) — теряют долю
- **Code-only AI без design** (Cursor, GitHub Copilot для UI) — design tools обогнали в speed для UI tasks
- **Uizard** — потерял лидерство 2023; Visily/Stitch/UX Pilot забрали ниши

### Что появится Q3–Q4 2026 (прогноз)

- **MCP-серверы для всех design tools** (Figma уже beta, Stitch есть, остальные подтянутся)
- **Claude Design GA** (сейчас research preview) — ожидается публичный релиз
- **Figma Variants AI** — auto-generation вариантов компонента
- **Stitch выход из Labs** + платные тарифы $10–15/mo
- **Voice-driven design** в Stitch и Claude Design расширится

### Что НЕ изменится

- **Figma остаётся core tool** — даже Figma Make генерирует «в Figma», не «вместо»
- **Designers не заменены** — AI ускоряет на 30–60%, не на 100%
- **Production-quality дизайн всё ещё требует human polish** — generic-look AI выдаёт всегда

---

## 7. Travel/housing app applicability (для проекта)

### Если делаешь capstone «Booking жильё в Алматы»:

**Stack рекомендация (apr–may 2026):**

1. **Discovery + research** — Notion/Maze (не AI design tools)
2. **Wireframes + flows** — UX Pilot Pro 1 месяц ($22)
   - 5 экранов booking flow generation
   - Heatmaps validation
   - Design review (a11y, contrast)
3. **Hi-fi mockups** — Figma Pro + First Draft + Make ($20)
   - Доводить screens до production-quality
   - Build mini design system
4. **Marketing landing** — Framer Mini ($5/mo)
   - 1-page landing для capstone
   - Custom domain
5. **Portfolio site** — Framer Free (subdomain) или Mini ($5/mo)
   - Case study капстона
   - Process documentation

**Total cost для capstone:** ~$50–80 на 1–2 месяца использования (далее можно отписаться).

**Что НЕ нужно для capstone:**
- Bolt.new / Lovable — у тебя нет цели deployable production-app, только дизайн
- Relume — это для marketing-агентств, для капстона избыточен
- Uizard — Figma + Stitch покрывают эту нишу
- Claude Design — если уже не используешь Claude Pro для чего-то ещё, не имеет смысла подключать только для capstone

---

## 8. Cost-benefit для backend-dev'а в transition

### Что стоит освоить deeply (apr–may 2026)

**Tier 1 — обязательно для middle/senior дизайнера:**
- **Figma + Variables + Auto Layout + Components** — core, не AI
- **Figma First Draft + Make** — AI слой Figma
- **Один code-builder** (рекомендую v0 как Design Engineer-friendly)

**Tier 2 — желательно знать (не deeply):**
- **Stitch** — для quick exploration, бесплатно
- **UX Pilot** — для a11y/heatmaps validation (если делаешь UX work)
- **Framer** — для personal portfolio

**Tier 3 — можно пропустить:**
- **Uizard / Visily** — если уже Figma + Stitch
- **Relume** — если не работаешь с Webflow
- **Bolt.new / Lovable** — если не нужен full-stack output (Design Engineer обычно работает с production codebase)

### Stack для Design Engineer role

```
Daily:
├── Figma (core design)
├── Figma Make (for exploration)
├── Cursor / Claude Code (for code)
├── Storybook (component library)
└── GitHub Copilot (in IDE)

Weekly:
├── Figma First Draft (for new wireframes)
├── v0 (for component prototypes)
└── Stitch (for vibe-design exploration)

Monthly:
├── UX Pilot (для a11y audit на старых проектах)
└── Framer (для portfolio/marketing updates)
```

---

## Further reading

### Comparisons

- [LogRocket: AI wireframe generators compared](https://blog.logrocket.com/ux-design/visilys-ai-wireframing-prototyping/) — Visily/UX Pilot/Uizard/Figma Make
- [EPAM: vibe coding tools comparison](https://www.epam.com/insights/ai/blogs/best-vibe-coding-tools-v0-lovable-bolt-replit-and-figma-make) — v0/Lovable/Bolt/Replit/Figma Make
- [NxCode: vibe design tools 2026](https://www.nxcode.io/resources/news/vibe-design-tools-compared-stitch-v0-lovable-2026) — Stitch/v0/Lovable/Bolt
- [Toools.design: 9 best AI tools for UI/UX 2026](https://www.toools.design/blog-posts/best-ai-tools-ui-ux-designers-2026) — broad overview
- [AddyO substack: AI-driven prototyping](https://addyo.substack.com/p/ai-driven-prototyping-v0-bolt-and) — practitioner deep dive

### Individual tools (sibling research files)

См. `./uizard_ai_wireframes.md`, `./visily_ux_pilot.md`, `./relume_sitemap_ai.md`, `./framer_ai_layout.md`, `./google_stitch.md`, `./figma_ai_suite.md`, `./claude_ecosystem.md`.

### Pricing pages (направка)

- [Figma](https://www.figma.com/pricing/), [Uizard](https://uizard.io/pricing/), [Visily](https://www.visily.ai/pricing/), [UX Pilot](https://uxpilot.ai/plans), [Relume](https://www.relume.io/pricing), [Framer](https://www.framer.com/pricing), [v0](https://v0.app/pricing), [Bolt.new](https://bolt.new/pricing), [Lovable](https://lovable.dev/pricing), [Stitch](https://stitch.withgoogle.com/) (free Labs)

## Cross-references

- `./uizard_ai_wireframes.md` — Uizard deep dive
- `./visily_ux_pilot.md` — Visily/UX Pilot deep dive
- `./relume_sitemap_ai.md` — Relume deep dive
- `./framer_ai_layout.md` — Framer AI deep dive
- `./google_stitch.md` — Stitch deep dive
- `./figma_ai_suite.md` — Figma AI suite (Make, First Draft, etc.)
- `./claude_ecosystem.md` — Claude Design + ecosystem
- `./ai_augmented_workflow.md` — общий workflow с AI в UX/UI
- `./prompt_engineering_for_design.md` — как промптить эти инструменты
- `./design_engineer_future.md` — куда движется роль Design Engineer
- `../01_foundation/ux_ui_tools_landscape_2026.md` — L10 AI слой в общей карте инструментов

## Changelog
- 2026-05-03 — создан
