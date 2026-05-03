# Framer — no-code website builder для landing/marketing/portfolio

## TL;DR

Framer ([framer.com](https://www.framer.com/)) — visual website builder + CMS + hosting + SEO + analytics в одном workspace. Pivot 2022 из prototyping tool в **Webflow-конкурента**, фокус — **marketing landings, portfolios, promo sites, waitlists, docs**. Strong points: Figma-like editing, smooth animations (powered by Motion library — ex-Framer Motion, now standalone), real-time collab, **Code Components** (custom React/TypeScript inside Framer) для разработчиков. Pricing 2026: Free, Basic $10/mo, Pro $30/mo, Scale $100+/mo, Enterprise. **Когда vs Webflow:** Framer — design-first и speed; Webflow — CMS depth и SEO. **Когда vs Next.js:** Next.js — production app с auth/database; Framer — promo/landing без backend. AI-powered features (Translate, Localize, Workshop). **Best for:** marketers, designers с code-понятиями, indie hackers, agencies для landings.

---

## 1. Что это

Framer — visual website tool, основанный 2014 (Koen Bok, Jorn van Dijk). Эволюция:

- **2014–2018:** prototyping app для дизайнеров (как Origami, Principle)
- **2018–2022:** Framer X (с TypeScript/React Code Components)
- **2022–present:** **website builder** на полную ставку — Figma-like editing + CMS + hosting

**Сегодняшний Framer (apr 2026):**
- Single workspace для design + dev + content + publish
- **No-code** для дизайнера, **код-extensible** для developer
- **Hosted** на global CDN (Vercel-like infra)
- **Templates marketplace** (1000+ pre-made templates)
- **AI-powered** content (Workshop), translation, image generation
- **CMS** (collections, items, dynamic pages)
- **SEO** built-in (meta, sitemap, redirects)

URL: [framer.com](https://www.framer.com/)

---

## 2. Ключевые features

### 2.1 Visual editor — Figma-like

- **Frames + Auto Layout** (как Figma)
- **Components + Variants** (как Figma)
- **Variables** (color, number, string, boolean)
- **Responsive breakpoints** (mobile/tablet/desktop с пресетами)
- **Layers panel** + Inspector (familiar UX)
- **Keyboard shortcuts** копируют Figma

Designer из Figma переходит за ~2 часа.

### 2.2 CMS (Content Management)

- **Collections**: типизированные content (Blog Posts, Products, Team, etc.)
- **Fields**: text, rich-text, image, link, date, boolean, color, file, reference
- **Dynamic pages**: один template + collection items = N pages (e.g., `/blog/[slug]`)
- **Filters/sorting** на collections
- **Relational CMS** (Pro+) — связи между collections
- **Webhooks** (Pro+) — sync external sources (Notion, Airtable)

**Limit:** CMS items количество — растёт с планом (1k Free → 40k Scale).

### 2.3 Animations + Effects (powered by Motion)

Framer animations использует **Motion library** (раньше «Framer Motion», now standalone — открытый источник, npm 30M+ DLs/mo, GitHub 30k stars). В Framer:

- **Scroll-triggered**: fade-in, parallax, stagger при scroll
- **On-load**: animate elements при загрузке page
- **Hover/click**: micro-interactions (button hover, card lift)
- **Page transitions** between routes
- **Stagger**: child elements animate с delay (list reveal)
- **Spring physics** для natural feel
- **Custom easing curves** (cubic-bezier control)

Motion v12 (2026) добавил:
- Hardware-accelerated scroll (smoother на complex pages)
- New color types: oklch, oklab, lab, lch, color-mix animations
- Independent rebrand от Framer (но native Framer integration)

URL Motion: [motion.dev](https://motion.dev/)

### 2.4 Code Components (React + TypeScript)

**Главный differentiator от Webflow.** Custom React components inside Framer:

```typescript
import { addPropertyControls, ControlType } from "framer"

export function CustomButton(props) {
  return <button>{props.label}</button>
}

addPropertyControls(CustomButton, {
  label: {
    type: ControlType.String,
    defaultValue: "Click me",
  },
  variant: {
    type: ControlType.Enum,
    options: ["primary", "secondary"],
    defaultValue: "primary",
  },
})
```

**Свойства:**
- TypeScript native support
- npm packages — install и use
- Property Controls — переменные становятся UI controls в Framer panel
- Designer (не coder) использует component через GUI с typed props
- React hooks, state, effects работают normally
- API fetching внутри component (для real data)

**Use cases:**
- Custom hero animations (Three.js scene, particle system)
- 3rd-party widget integration (Calendly, Typeform, Stripe checkout)
- Database query results (Supabase/Firebase live data)
- Custom forms с validation
- Charts (Recharts, D3)
- Embedded apps (mini SaaS demo)

URL: [framer.com/developers/components-introduction](https://www.framer.com/developers/components-introduction)

### 2.5 Hosting + CDN + SSL

- **Built-in hosting** — публикуешь one-click
- **Global CDN** (300+ locations on Scale plan, with premium CDN)
- **Free .com domain** на Basic+ plan
- **Custom domain** support
- **Auto SSL/HTTPS**
- **Image optimization** (auto WebP/AVIF, responsive sizes)
- **Page caching** + CDN edge

### 2.6 SEO + Analytics

**SEO built-in:**
- Meta tags per page (title, description, OG, Twitter card)
- Auto-sitemap.xml
- robots.txt
- Canonical URLs
- 301 redirects
- Alt text manager

**Analytics built-in (Pro+):**
- Page views, unique visitors, sources, devices
- Events & Funnels (Scale+)
- A/B testing (Scale+, $50 per 500K events add-on)

**Limit vs Webflow:** Framer не делает schema markup, JSON-LD structured data. Для SEO-heavy sites Webflow глубже.

### 2.7 AI features

С 2024 Framer добавил:
- **Workshop**: text prompt → page layout (basic)
- **Translate**: один клик → site в 5+ locales
- **Image generation** (Stable Diffusion-based)
- **AI rewrite copy** в editor

### 2.8 Real-time collaboration

- Multi-user real-time editing (как Figma)
- Comments, mentions, threaded
- Roles: owner, editor, viewer
- Activity log

### 2.9 Templates marketplace

- 1000+ templates (free + paid)
- Categories: landing, portfolio, blog, e-commerce, app, agency, etc.
- One-click clone и customize
- Indie creators продают templates ($29–$99 typical)

### 2.10 Plugins + Fetch + Overrides

**Plugins:** small apps что extend Framer Editor (третьи стороны или own).
**Fetch:** API endpoints designers могут use без code.
**Code Overrides:** Higher Order Components для tweaking behavior.

URL: [framer.com/developers](https://www.framer.com/developers)

---

## 3. Pricing 2026

### Site Plans

| План | Цена/site/mo | Pages | CMS items | Bandwidth | Editors |
|---|---|---|---|---|---|
| **Free** | $0 | 1000 | 1000 (10 collections) | 1 GB | — (test) |
| **Basic** | $10 | 30 | 1000 (1 collection) | 10 GB | 2 |
| **Pro** | $30 | 150 | 2500 (10 collections) | 100 GB | 5 |
| **Scale** | $100+ | 300+ flexible | 10000+ (20 collections) | 200 GB+ | 10+ |
| **Enterprise** | Custom | unlimited | unlimited | unlimited | unlimited |

**Что добавляется снизу вверх:**
- Basic: own domain, AI tools, no Framer branding
- Pro: staging, advanced analytics, A/B testing capability, roles, redirects, relational CMS, password protection
- Scale: priority support, premium CDN (300+ locations), events/funnels, optional A/B testing
- Enterprise: dedicated CSM, SAML SSO, SLA, custom limits

**Add-ons:**
- Translation locales: $20 each
- A/B testing conversion tracking: $50 per 500K events
- Advanced hosting: $200/mo
- Additional editors: $20–40/mo depending on plan

**Workspace plans (separate):** для teams managing multiple sites.

URL: [framer.com/pricing](https://www.framer.com/pricing)

**Note:** В EU/Turkey — refund в 14 дней.

---

## 4. Сравнение с альтернативами

| Критерий | Framer | Webflow | Next.js | Wix | Squarespace |
|---|---|---|---|---|---|
| **Editor type** | **Visual (Figma-like)** | Visual (advanced) | Code | Visual (template) | Visual (template) |
| **Design control** | **Strong** | **Strongest** | Full (code) | Limited | Limited |
| **Code Components** | **React/TS native** | React via Code Components (CLI) | Native (full Next) | No | No |
| **CMS** | Built-in | **Strongest** | Build your own (Contentful, Sanity) | Built-in | Built-in |
| **SEO depth** | Basic-good | **Strongest** | Full control | Basic | Basic |
| **Animations** | **Strong (Motion)** | Limited interactions | Full (any lib) | Limited | Limited |
| **Hosting** | Built-in | Built-in | DIY (Vercel) | Built-in | Built-in |
| **Pricing** | $10–100+/mo | $14–235/mo | Free (host costs) | $16–500+/mo | $16–65/mo |
| **Time-to-launch** | **Fast (1–3 days)** | Medium (2–7 days) | Slow (1–4 weeks) | Fastest (hours) | Fast (1 day) |
| **Backend logic** | No (workarounds) | Limited (Logic) | **Full** | Limited | Limited |
| **Vendor lock-in** | **High** (no full export) | Medium (HTML/CSS export) | None (own code) | High | High |

### 4.1 Когда Framer > Webflow

- **Designer-heavy** team (Figma-style editing comfortable)
- **Smooth animations** критичны (Motion лучше Webflow interactions)
- **Faster time-to-launch** (1–2 дня vs Webflow 3–5)
- **Code Components** в React (designers могут extend через TS)
- **Templates marketplace** более curated for design

### 4.2 Когда Webflow > Framer

- **CMS-heavy** (большой блог, e-commerce, marketplace)
- **SEO-critical** (advanced schema, structured data, technical SEO)
- **HTML/CSS export** нужен (Framer не позволяет full export)
- **E-commerce native** (Webflow Ecommerce, Stripe deep)
- **Code Components publish from CLI** (Webflow более dev-pipeline oriented)
- Long-term mature site (Webflow infrastructure scales дольше)

### 4.3 Когда Next.js > Framer

- **Production app** с user accounts, payments, complex backend
- **Database integration** (Postgres, Mongo, etc.)
- **Custom backend logic** (API routes, server actions)
- **Highest performance** (Vercel + ISR/SSG/edge functions)
- **Code ownership** — full source, no lock-in
- **SEO highest** (full HTML control, structured data)
- **Долгосрочный продукт** где cost migration unacceptable

### 4.4 Когда Wix/Squarespace > Framer

- **Non-designer** user (Framer requires design literacy)
- **Templates-only** workflow (no customization)
- **Built-in e-commerce** для small shop
- **Lowest budget** ($16/mo)
- **Wix ADI** (AI builds site for you, completely)

---

## 5. Workflow practical: travel app — landing + waitlist + blog за 2 дня

**Контекст:** запускаешь travel/housing app. Pre-launch — нужны:
1. **Marketing landing** с product description + screenshots + waitlist signup
2. **Blog** с articles о travel tips для SEO traffic
3. **Help docs** для early users
4. **Pricing page** (когда launch beta)

**Дедлайн: 48 часов до investor demo.**

### Day 1 (8 часов)

**Шаг 1 (1ч): Setup + template**
- Framer.com → Create new site
- Browse templates → выбираешь «SaaS Launch» template ($49) — modern landing с animations
- Clone и customize в свой brand

**Шаг 2 (2ч): Hero section**
- Replace headline: «Find your next adventure — book unique stays around the world»
- Replace hero image на render mockup app screen (от Figma)
- Add animated scroll indicator (built-in component)
- Mobile preview, fix breakpoints
- Add **Code Component**: animated globe (custom Three.js, copy-paste from CodeSandbox)

**Шаг 3 (1.5ч): Features section**
- 6 feature cards: «Smart search», «Verified hosts», «Free cancellation», «24/7 support», «Local experiences», «Loyalty rewards»
- Each card — icon + title + description + link
- Stagger animation on scroll
- Hover effect: card lift + border glow

**Шаг 4 (1ч): Social proof**
- Logos section: «Featured in TechCrunch, Verge, Wired» (placeholder)
- Testimonials (3 cards): early users mock quotes

**Шаг 5 (1ч): Waitlist signup form**
- Use Framer's built-in form component
- Email field + name + «country interested»
- Connect to **Mailchimp** via Webhook integration
- Success message animation

**Шаг 6 (1.5ч): Footer + pages**
- Footer с links (About, Blog, Help, Privacy)
- Create pages: About (с team photos from CMS), Privacy (paste from template)
- Setup nav: Home / Blog / Help / Sign up CTA

### Day 2 (8 часов)

**Шаг 7 (2ч): CMS — Blog setup**
- Create CMS Collection: «Blog Posts»
- Fields: title, slug, excerpt, hero image, body (rich text), author (reference to Authors collection), tags, publish date
- Create Authors collection: name, bio, avatar
- Design **dynamic page template** для `/blog/[slug]`:
  - Hero image fullbleed
  - Title + meta (author, date)
  - Body content
  - Related posts (other 3 from same tag)
- Populate 5 initial posts: «10 Hidden Gems in Lisbon», «Budget Travel Hacks», «How to pack light», «Best apps for solo travelers», «Travel insurance explained»

**Шаг 8 (2ч): Help docs**
- Create CMS Collection: «Help Articles»
- Fields: title, category, slug, body
- 10 articles в 3 categories: Booking, Account, Refunds
- Search functionality (built-in CMS search component)
- Sidebar nav

**Шаг 9 (1ч): Pricing page**
- 3 tiers (Free, Pro $9.99/mo, Premium $19.99/mo)
- Feature comparison table
- FAQ section accordion
- CTA «Start Free Trial»

**Шаг 10 (1ч): SEO setup**
- Each page: meta title/description (optimized для keywords)
- Auto-sitemap generation (built-in)
- OG images (custom generated в Figma)
- Twitter card setup
- robots.txt
- Add Google Analytics 4 + Plausible (alternative)

**Шаг 11 (1ч): Domain + publish**
- Connect own domain `gettravelapp.com`
- DNS update (auto-detected)
- SSL provisioned automatically
- Publish → live в 1 минуту
- Test on mobile device

**Шаг 12 (1ч): A/B test setup (Pro plan)**
- Two hero variants: «Find your next adventure» vs «Book unique stays anywhere»
- 50/50 split traffic
- Goal: waitlist signup conversion
- Plan check после 1000 visitors

**Result:** comprehensive marketing presence за 16 часов работы. Investor demo показывает functional landing + blog + help. Без Framer — Next.js + Sanity + Vercel занял бы 1–2 недели.

---

## 6. Limitations

### 6.1 Не умеет
- **Production app backend** — нет database, auth, payments processing (только Stripe checkout via Code Component)
- **Multi-tenant SaaS** — нет user accounts с per-user data
- **Heavy e-commerce** — нет built-in (используешь Stripe checkout via Code Component, но без cart logic)
- **Full code export** (HTML/CSS/JS) — vendor lock-in (Webflow позволяет export)
- **Complex backoffice/dashboards** — это не Framer (Webflow Logic ближе, но всё равно слабо vs Next.js)
- **Real-time features** (chat, collaboration) — нет WebSocket native (workaround через Code Components)
- **Mobile native app** — только web responsive
- **Heavy structured data SEO** — нет JSON-LD builder (manual через custom code)

### 6.2 Risk-факторы
- **Vendor lock-in:** нельзя export HTML/CSS целиком. Migrate = переписать (с Webflow можно export базовый HTML)
- **Pricing scaling:** Pro $30/mo для 150 pages OK, но Scale $100+ для 300 pages быстро дорогое для blog-heavy sites
- **CDN performance:** не уровень Vercel/Cloudflare для extreme cases (Premium CDN на Scale выравнивает)
- **Editor performance** на больших sites (200+ pages) — иногда тормоза в browser
- **Less mature SEO tools** vs Webflow (но достаточно для 90% landings)
- **AI features** beta-quality (Workshop генерирует слабые layouts vs human)
- **Code Components** — если developer уйдёт, поддержка усложняется (как любой custom code)

### 6.3 Когда плохо подходит
- **SaaS dashboard / web app** — Next.js
- **Big e-commerce** (1000+ products, complex inventory) — Shopify/Webflow Ecommerce
- **Government/enterprise** strict compliance (HIPAA, FedRAMP) — custom hosting
- **Highest performance demand** (Lighthouse 100/100 always) — Next.js + Vercel
- **Long-form documentation site** (10000+ pages) — Docusaurus/Mintlify
- **Marketplace/UGC** — Webflow Logic ближе, но всё равно лучше Next.js

---

## 7. Travel/housing app use cases

### 7.1 Pre-launch landing + waitlist
Главный use case (раздел 5). Marketing site до production app — собрать early users.

### 7.2 Promo campaign / seasonal page
Sale event (Summer 2026 promotion): отдельная page с countdown timer, special offers, countdown CTA. Создаётся за 4 часа, публикуется за минуту, archives после event.

### 7.3 Blog (SEO traffic)
Travel blog — основной SEO driver:
- 50–200 articles в первый год
- Categories: Destinations, Tips, Reviews, Stories
- Author profiles (CMS Authors collection)
- Tags + filters
- Newsletter signup в каждой article

Framer CMS вытягивает до ~500 posts комфортно. Дальше — Webflow или migrate.

### 7.4 Help center / Knowledge base
Customer support docs:
- Categories (Booking, Account, Refunds, Hosting)
- Search functionality
- Article popularity/views tracking (analytics)
- Embed forms для contact support

Framer Help Center достаточен для early-stage. Большой support team → Zendesk/Intercom.

### 7.5 Portfolio / Press kit
Для PR / press inquiries:
- Press kit page с logos, screenshots, factsheet PDF
- Press releases archive (CMS)
- Media coverage logos
- Contact form для journalists

### 7.6 Pricing page (когда beta launches)
Strategic page — нужна A/B testing:
- 3 tiers с feature comparison
- FAQ accordion
- ROI calculator (Code Component с math)
- Live testimonial carousel
- A/B variants (Pro plan): different price points, different copy

### 7.7 Affiliate / partner site
Если travel app имеет affiliate program:
- Landing для аффилов
- Commission calculator
- Resources (banners, links, swipe copy)
- Application form

### 7.8 Recruitment / careers page
Для hiring:
- Open positions (CMS Jobs collection)
- Company values
- Employee testimonials
- Application form (or link to Greenhouse/Lever)

### 7.9 Investor / about page
Для PR / fundraising:
- Team bios
- Mission statement
- Press coverage
- Investors logos
- Roadmap (с CMS releases collection)

### 7.10 Localized landing pages
Travel app для multiple markets:
- US, UK, EU, Asia versions
- AI Translate feature (Framer built-in) — auto-translate + manual review
- Locale-specific CTAs (currency, regulations)
- Per-locale CMS content overrides

---

## Further reading

- [Framer official](https://www.framer.com/) — главная
- [Framer Pricing](https://www.framer.com/pricing) — актуальные планы
- [Framer Developers](https://www.framer.com/developers) — Code Components, Plugins, Overrides
- [Framer Property Controls](https://www.framer.com/developers/property-controls) — TypeScript code component setup
- [Motion (formerly Framer Motion)](https://motion.dev/) — animation library standalone
- [Motion на npm](https://www.npmjs.com/package/motion) — install
- [Framer vs Webflow (Framer's compare)](https://www.framer.com/compare/framer-vs-webflow) — official comparison
- [Webflow vs Framer (Webflow's view)](https://webflow.com/vs/framer) — competitor's perspective
- [Framer Pricing Guide 2026 (CloseFuture)](https://www.closefuture.io/blogs/framer-website-cost-breakdown) — independent breakdown
- [Webflow vs Framer 2026 (Gemeos Agency)](https://www.gemeosagency.com/en/blog/webflow-vs-framer-which-no-code-tool-to-choose) — practical comparison
- [Framer Code Components Guide (LaunchNow)](https://launchnow.design/blog/framer-components-how-to-build-a-design-system) — deep dev tutorial

---

## Cross-references

- [`./prototyping_tools.md`](./prototyping_tools.md) — Framer как code-prototype tool (главный sibling, см. раздел 3)
- [`./figma_mastery.md`](./figma_mastery.md) — Figma как design source до Framer publish
- [`./protopie_advanced_prototypes.md`](./protopie_advanced_prototypes.md) — alternative prototype direction (mobile/sensor)
- [`./motion_rive_lottie.md`](./motion_rive_lottie.md) — animation tools (Motion library)
- [`./handoff_devmode_storybook.md`](./handoff_devmode_storybook.md) — comparison with code-first handoff
- [`../01_foundation/ux_ui_tools_landscape_2026.md`](../01_foundation/ux_ui_tools_landscape_2026.md) — место в общей карте
- [`../03_ux_design/wireframing_prototyping.md`](../03_ux_design/wireframing_prototyping.md) — где Framer в UX-pipeline

---

## Changelog

- 2026-05-03 — создан
