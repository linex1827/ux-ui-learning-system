# Nicelydone — SaaS-specialized pattern library (2026-05-03)

## TL;DR

Nicelydone ([nicelydone.club](https://nicelydone.club)) — наиболее глубокая reference-библиотека по **SaaS web apps**: 224 500+ screens из 500+ best SaaS apps (Linear, Notion, Stripe, Vercel, Webflow и др.), 11 300+ user flows, 14 700+ UI компонентов. **Free tier forever** (без credit card), drag-to-Figma как key feature. Не competitor Mobbin (mobile-first) — **специализация на SaaS/admin/dashboards/billing**. Critical для backend-dev'а если travel project имеет admin/host/B2B side, или для будущих product работ в SaaS-vertical.

---

## 1. Что это (overview)

**Nicelydone** позиционируется как «design inspiration library for SaaS web apps» с явным контр-позиционированием против:

> «**Real products, captured in full** — not Dribbble concepts, not Behance mockups»

Это означает: production-screenshots из живых SaaS app'ов, обновляемые еженедельно, с focus на **functional UI** (settings, billing, integrations, admin), не marketing landing pages.

### 1.1 Двойная позиция

```
Nicelydone fills two niches:
1. SaaS UX inspiration       (Linear, Notion, Stripe — best-in-class)
2. Admin/dashboard reference (settings, billing, user management)

Where competitors weak:
- Mobbin: mobile-first, SaaS coverage decent но не deep
- Refero: 400 apps curated, partial SaaS overlap
- Page Flows: video focus, не SaaS-specialized
- UX Archive: personal repo, no pre-built SaaS library
```

### 1.2 Killer feature: drag-to-Figma

```
Browser tab Nicelydone: open screen
↓ drag screenshot into Figma tab
↓ paste — bytes inserted as image
= no download, no file management, no plugin
```

Это **simpler than Mobbin's plugin** (no install, no auth) — но output = flat image, не editable layered Figma frame.

### 1.3 «Searchable like Google»

Search не tag-based, а **full-text search inside screens** (текст внутри UI индексирован). Можно искать:

- «cancel subscription» → screens с этой конкретной фразой
- «invoice paid» → billing screens
- «invite teammate» → user management screens

Это уровень search, который Mobbin и Refero **не имеют**.

---

## 2. Scope и data (numbers)

На май 2026 (по nicelydone.club):

| Метрика | Значение | Примечание |
|---------|----------|------------|
| Total screens | **224 500+** | SaaS web apps only |
| Total apps | **500+** | Curated best-in-class |
| Total user flows | **11 300+** | End-to-end SaaS flows |
| UI components | **14 700+** | In context (не isolated) |
| Update frequency | Weekly | Like Mobbin, Page Flows |
| Free tier | **Forever, no credit card** | Real free, не trial |

### 2.1 Coverage breakdown (SaaS verticals)

**Apps представлены (verified):**

- **Productivity:** Linear, Notion, Slack, Asana, Monday, ClickUp
- **Developer:** Vercel, GitHub, Stripe, Supabase, Railway, Render
- **Design:** Figma, Webflow, Framer, Sketch, Pitch
- **Business:** Salesforce, Hubspot, Intercom, Mixpanel, Amplitude
- **Finance:** Mercury, Brex, Ramp, Stripe Billing
- **Collaboration:** Loom, Miro, FigJam, Tldraw

### 2.2 Tag/category система (verbose, не truncated)

Verified tags (из nicelydone.club URLs):

- Onboarding (~3000 screens)
- Pricing pages (140+ specifically tagged)
- Authentication (signup, login, SSO, MFA)
- Billing (374+ price-related, 6+ subscription renewal)
- Integrations
- Settings (general, account, team)
- Modals
- Forms (forms-heavy app patterns)
- User management (471+ examples)
- Premium tier displays (315+)
- Empty/error/loading states
- Notifications/announcements
- Search
- Filters

Это **density**, которой Mobbin не имеет в SaaS-вертикали.

### 2.3 Структура контента

```
Nicelydone
├── Apps          ← browse by application (Linear → 800+ screens)
├── Pages         ← page-type filter (Settings × all apps)
├── User Flows    ← end-to-end (Cancel subscription, Invite team)
├── Components    ← UI patterns in real context
└── Tags          ← cross-cutting filters
```

---

## 3. Pricing 2026

**Источник:** [nicelydone.club](https://nicelydone.club) (verified май 2026).

### 3.1 Tier structure

Pricing detail **не явно опубликован** на главной (что необычно для paid SaaS), но homepage заявляет:

> «Start searching free — No credit card required • **Free tier forever**»

Это означает freemium model **с functional free tier**.

**Что точно known:**

- **Free tier:** unlimited browsing, search, drag-to-Figma — **без credit card, без trial**
- **Paid tier(s):** existence implied («for teams»), но pricing скрыт за signup

### 3.2 Verdict

- **For solo designer/freelancer:** **Free tier достаточен** для большинства work
- **For team/agency:** likely paid tier с workspace features (verify on signup)
- **Pricing transparency** — weakest among compared tools

### 3.3 Pricing positioning vs competitors

```
Nicelydone:        Free forever         ← cheapest, SaaS-only
UX Archive Plus:   $84/year            ← cheapest paid
Page Flows:        $99/year            ← video flows
Refero Pro:        ~$120/year          ← AI/MCP
Mobbin Pro:        $168/year           ← industry default
```

**Nicelydone — единственный tool с functional free tier forever** (не «free trial» или «limited demo»).

---

## 4. Когда использовать (use cases)

### 4.1 Когда Nicelydone >> all others

| Сценарий | Почему Nicelydone |
|----------|-------------------|
| **SaaS dashboard work** | 500+ best-in-class SaaS, density unmatched |
| **Admin panel design** | User management, settings, RBAC — глубокое coverage |
| **Billing/subscription UX** | 374+ price patterns, 315+ premium tier displays |
| **Pricing page design** | 140+ tagged pricing examples (рекурсивно) |
| **Onboarding для B2B SaaS** | 3000+ onboarding screens из Linear/Notion/Stripe |
| **Search-by-content** needed | Full-text search inside screens — unique |
| **Bootstrap budget** | Free forever |
| **Drag-to-Figma fast** | No plugin install, just paste |

### 4.2 Когда Nicelydone недостаточен

- **Mobile work** (Nicelydone web SaaS only — нет mobile coverage)
- **Travel/booking** consumer apps (use Mobbin + Page Flows)
- **AI workflow** (no MCP — use Refero)
- **Video flows** (no recordings — use Page Flows)
- **Need personal organisation** (use UX Archive)

### 4.3 Time-investment per use case

```
Quick pricing page research: 10-15 мин
Deep SaaS pattern study: 30-60 мин
Competitive admin analysis (5 apps): 1.5-2 часа
Full week SaaS deep dive: 6-10 часов
```

---

## 5. Workflow practical (как backend-dev'у применить)

### 5.1 Drag-to-Figma workflow

```
1. Open Nicelydone в browser tab
2. Search «pricing page» (или specific app)
3. Find inspiring screen → drag
4. Switch to Figma tab → drop on canvas
5. Image inserted (flat PNG)
6. Use Figma's «Detach» or trace manually для editable
```

**vs Mobbin:** Mobbin даёт editable Figma frame через plugin (better fidelity), Nicelydone — just image (faster but flat).

**Use Nicelydone когда:** speed > fidelity (early exploration, mood boards). **Use Mobbin когда:** detailed reference reproduction needed.

### 5.2 Pricing page redesign workflow

Backend-dev'у часто приходится разобраться с pricing UX (не только travel project, но и любой SaaS).

```
1. Nicelydone → tag «pricing-section» → 140+ examples
2. Filter by similar product type (productivity, developer tools, etc.)
3. Identify 3-5 patterns:
   - Slider/toggle pricing (annual/monthly)
   - Feature comparison tables
   - Tier highlighting (popular badge)
   - FAQ inline
   - Money-back guarantee placement
4. Document в Figma: side-by-side с annotations
5. Hypothesis для своего SaaS: какой pattern fit'ает best
```

### 5.3 Settings page reference

Mobbin слабо покрывает «boring» admin patterns (settings, account, security, integrations). Nicelydone — strong:

```
Tag «settings» → 5000+ examples
  Filter: «account settings» → 800+
  Filter: «team management» → 471+
  Filter: «notifications settings» → 600+
```

Это **goldmine** для backend-dev'а, потому что admin/settings — где **engineering-driven design** проявляется (table layouts, toggle groups, danger zones).

### 5.4 Anti-pattern watch

Nicelydone curates best-in-class, но не маркирует **anti-patterns**:

- Cancellation flows иногда manipulative (hide cancel button — Linear НЕ делает, многие SaaS делают)
- Pricing comparison tables иногда mislead (premium tier features prominently, free tier минимально)
- Empty states sometimes too playful (для enterprise context inappropriate)

Backend-dev должен критически отделять «best-in-class examples» от «вот так нужно делать всегда».

### 5.5 Combination workflow

```
Mobbin (mobile + travel)        ← primary для travel project
Nicelydone (SaaS + admin)        ← для admin/host side travel app
Refero MCP (AI research)         ← если используется Claude Code
Page Flows (video flows)         ← booking/checkout focus
UX Archive (personal repo)       ← organisation layer

Total: ~$32/мес ($385/year) — Nicelydone free, остальные paid
```

---

## 6. Сравнение с альтернативами

| Аспект | Nicelydone | Mobbin | Page Flows | Refero | UX Archive |
|--------|-----------|--------|------------|--------|------------|
| **Total screens** | 224K | **600K** | 79K | 130K | n/a |
| **Apps** | 500 (SaaS) | 1150 (broad) | 20K (long-tail) | 400 (curated) | n/a |
| **Mobile** | ❌ | **iOS+Android** | iOS+Android | iOS only | iOS-focus |
| **Web** | **SaaS only** | Mid | High | High | Limited |
| **Search type** | **Full-text in screens** | Tag-based | Tag-based | AI + tags | Folder browse |
| **Drag-to-Figma** | **Yes, no plugin** | Plugin (editable) | — | — | Download |
| **Free tier** | **Forever, full** | Limited | $2.95 trial | Limited | 3 private patterns |
| **Update freq** | Weekly | Weekly | Weekly | Weekly | Community |
| **Best for** | **SaaS, admin, billing** | **Industry default** | **Booking/checkout video** | **AI/MCP workflow** | **Personal repo** |

**SaaS-specific battle:**

```
SaaS dashboard work:
  Nicelydone:  500 SaaS apps, 224K SaaS-screens, full-text search
  Mobbin:      ~150 SaaS apps, deep но scattered, tag-based
  Refero:      400 best-in-class (overlap с Nicelydone значителен)
```

**Verdict:** для SaaS-only work Nicelydone — **single best tool**. Для broad UX research — Mobbin доминирует.

---

## 7. Limitations / red flags

### 7.1 Объективные ограничения

- **No mobile coverage** — purely SaaS web. Если работа mobile-first → Mobbin/Page Flows
- **No video recordings** — like Mobbin, статика only
- **No MCP/AI integration** — manual browsing only
- **Pricing opacity** — paid tier exists, цена скрыта (red flag for transparency-conscious buyers)
- **No annotations** — нет «почему» objects, только «что»

### 7.2 Coverage limitations

- **Western SaaS bias** — preferred US/EU products. Asian SaaS underrepresented
- **English-only screens** — нет localized examples
- **No design system docs links** — показывает screens, не Figma libraries

### 7.3 Workflow red flags

- **Drag-to-Figma = flat image** — нельзя easily extract components/styles
- **Search powerful, но slow** на large queries (224K screens to scan)
- **No collections export** — нельзя legko мигрировать saved patterns в другой tool
- **Free tier limits unclear** — likely есть rate limits на drag-to-Figma при heavy use

### 7.4 Когда Nicelydone overkill

- **Mobile work** — отдельный mobile-focused tool (Mobbin) лучше
- **Travel/consumer apps** — coverage слабая, лучше Mobbin
- **AI-augmented research** — Refero MCP нужен

---

## 8. Travel/housing app applicability (это user's project)

Travel/housing app не purely SaaS — это **consumer mobile-first product**. Nicelydone здесь — **secondary tool**, но с критичными use cases.

### 8.1 Travel project: где Nicelydone полезен

| Side проекта | Nicelydone use |
|--------------|----------------|
| **Host/B2B side** (если есть) | SaaS-style admin для hosts: listings management, calendar, pricing — Nicelydone strong |
| **Internal admin panel** | User management, refunds, support — pure SaaS reference |
| **Pricing page** для premium membership | 140+ pricing patterns examples |
| **Settings/account** для guests | Notification preferences, payment methods, account security |
| **Email templates** | Transactional emails for SaaS — overlap с Page Flows но different angle |

### 8.2 Когда Nicelydone НЕ для travel project

- Consumer-facing **search/browse** screens (use Mobbin)
- **Booking flow** (use Page Flows + Mobbin)
- **Mobile gallery/photo** UI (use Mobbin)
- **Map interactions** (use Mobbin Travel category)

### 8.3 Specific recommendation для 10-week curriculum

**Week 1-6:** Nicelydone **optional** (focus на mobile + travel through Mobbin)

**Week 7:** если проект имеет admin/host side → Nicelydone deep dive (~3-4 часа)
- Research host onboarding patterns (Stripe Connect, Square)
- Listing management UI (Airbnb host app не на Nicelydone, но похожие SaaS)
- Calendar/availability management

**Week 8:** если **pricing/membership tier** в travel app planned:
- 140+ pricing examples → identify 3 best для travel context
- Subscription renewal flows (6 examples) — для repeat travelers

**Week 9-10:** capstone — если есть admin dashboard, Nicelydone — primary reference. Если pure consumer — Mobbin primary.

### 8.4 Example: Booking.com Genius (loyalty program)

Booking.com Genius = membership tier с benefits — это **SaaS-style feature** в travel app.

```
Research workflow:
  1. Mobbin → Booking.com Genius screens (consumer-facing)
  2. Nicelydone → premium tier patterns (315+ examples)
  3. Cross-reference: какие SaaS premium tier patterns transferable
  4. Hypothesis: «Booking Genius использует X pattern from Stripe billing»
```

Это integration уровня senior thinking, который Nicelydone enables.

---

## Further reading

- [Nicelydone homepage](https://nicelydone.club/) — start here
- [SaaS pages library](https://nicelydone.club/pages) — page-type browse
- [Pricing section examples](https://nicelydone.club/components/pricing-section) — 140+ tagged
- [User management examples](https://nicelydone.club/tags/user-management) — 471+
- [SaaS Apps inspiration library](https://nicelydone.club/apps) — by application
- [Subscription renewal patterns](https://nicelydone.club/tags/subscription-renewal) — niche but valuable
- [Saaslandingpage best web app inspiration](https://saaslandingpage.com/articles/the-best-websites-to-find-web-app-inspiration-ui-and-ux/) — comparative review

## Cross-references

- [`./mobbin_deep_dive.md`](./mobbin_deep_dive.md) — primary tool, Nicelydone — SaaS complement
- [`./page_flows_user_journeys.md`](./page_flows_user_journeys.md) — video flows complement
- [`./refero_research_tool.md`](./refero_research_tool.md) — AI/MCP альтернатива
- [`./ux_archive_pattern_repo.md`](./ux_archive_pattern_repo.md) — personal organisation layer
- [`../01_foundation/ux_ui_tools_landscape_2026.md`](../01_foundation/ux_ui_tools_landscape_2026.md) — карта 11 слоёв, Nicelydone в L0
- [`../03_ux_design/interaction_patterns.md`](../03_ux_design/interaction_patterns.md) — patterns для SaaS context

## Changelog

- 2026-05-03 — создан
