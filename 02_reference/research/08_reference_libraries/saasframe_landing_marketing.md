# SaaSFrame — глубокое исследование (май 2026)

> Источник: research-агент, 2026-05-03. Snapshot на момент создания.
> Покрывает: scope, content inventory, pricing, workflow для marketing/web pages, когда применимо к travel/housing app.

## TL;DR

**SaaSFrame** (saasframe.io) — крупнейшая курируемая библиотека UI/UX-примеров **только для SaaS web-продуктов**: 5,000+ скриншотов с **284 landing pages, 211 pricing pages, 166 dashboards, 351 onboarding flows, 192 sign-up flows, 620 account-setup screens** + 40+ категорий (modals, tables, 404, careers, docs). Источники — реальные продукты Notion, Stripe, Linear, Raycast, Vercel и т. д. Pricing: **$14/мес или $139/год** (free preview без фильтров и Figma-доступа). Бесплатные blog-posts с категорией «10 SaaS Landing Page Trends for 2026». **Не подходит для mobile-app inspiration** (iOS/Android покрыты в Mobbin, ScreensDesign, Page Flows). **Идеален для marketing-сайта, веб-сервиса, B2B-dashboard**, не для мобильного travel/housing-приложения. Для backend-dev переходящего в design — обязательный референс при работе над любым **SaaS landing**, ценовой страницей, onboarding-flow на web.

---

## 1. Что это

**SaaSFrame.io** — design inspiration & pattern library, **специализированная на SaaS-продуктах** (software-as-a-service businesses). Запущен ~2022, фокус на «реальные примеры из живых продуктов», не на Dribbble-shots или хайповые prototypes.

**Что отличает от Mobbin / Page Flows / ScreensDesign:**
- Mobbin: всё подряд, mobile + web, любой industry
- Page Flows: video-recordings flows, фокус на user journeys
- ScreensDesign: только iOS top-1500 apps
- **SaaSFrame: только SaaS, только web**, но с глубокой категоризацией по типам страниц и flows

**Для кого:** SaaS-builders, founders, product designers, marketing designers, copywriters пишущие для web. Особенно полезен для дизайнеров, **строящих B2B-сайты** или продуктовые поверхности типа Notion/Linear/Stripe.

**Сайт:** https://www.saasframe.io/

---

## 2. Scope и data

### 2.1 Категории контента (на май 2026)

```
┌──────────────────────────────────────────────────────────────┐
│ SAASFRAME LIBRARY 2026                                          │
│                                                                  │
│  WEBSITE PAGES (marketing, ~30 категорий)                       │
│  ├─ Landing pages (284 examples) ← главная категория            │
│  ├─ Pricing pages (211)                                         │
│  ├─ About pages                                                  │
│  ├─ Careers / Jobs pages                                        │
│  ├─ Blog & Content hub                                          │
│  ├─ Documentation pages                                         │
│  ├─ 404 / Error pages                                           │
│  ├─ Changelog pages                                             │
│  └─ Customer Stories / Case Studies                             │
│                                                                  │
│  PRODUCT INTERFACES (~10 категорий)                             │
│  ├─ Dashboards (166)                                            │
│  ├─ Settings / Account screens                                  │
│  ├─ Modals & Dialogs                                            │
│  ├─ Tables & Lists                                              │
│  ├─ Empty states                                                │
│  └─ Notifications / Toasts                                      │
│                                                                  │
│  USER FLOWS (4 ключевых)                                        │
│  ├─ Sign-up flows (192)                                         │
│  ├─ Onboarding flows (351)                                      │
│  ├─ Account-setup screens (620 — самая богатая категория)       │
│  └─ Subscription / Upgrade flows                                │
│                                                                  │
│  EMAILS                                                          │
│  ├─ Welcome emails                                              │
│  ├─ Transactional (receipts, invoices)                          │
│  ├─ Re-engagement / Nurture                                     │
│  └─ Product update announcements                                │
│                                                                  │
│  DESIGN PATTERNS (50+ компонентных секций)                       │
│  ├─ Hero sections                                               │
│  ├─ Pricing components / cards                                  │
│  ├─ Feature blocks / Bento grids                                │
│  ├─ Testimonials                                                │
│  ├─ Logo clouds                                                 │
│  ├─ FAQ accordions                                              │
│  └─ Footer patterns                                             │
└──────────────────────────────────────────────────────────────┘
```

### 2.2 Источники (примеры брендов)

Notion, Stripe, Linear, Raycast, Vercel, Loom, Figma, Cal.com, Resend, Clerk, Mintlify, Liveblocks, Webflow, Retool, Posthog, Plausible, Tailwind UI, Framer, ConvertKit, Beehiiv, Pitch, Magic Patterns, Coda, Notably, Clay, Attio, Linear, Spotify (B2B portion), GitHub. Преимущественно — **modern SaaS бренды 2022-2026**, что делает библиотеку «свежей» (vs Awwwards, где много motion/agency-heavy сайтов).

### 2.3 Что НЕ покрывает

- **Mobile apps** (iOS/Android) — нет (см. ScreensDesign / Mobbin)
- **E-commerce** (Shopify, retail) — фрагментарно (см. Baymard, Refero)
- **Editorial / news sites** — нет
- **Government / enterprise legacy** — нет
- **Web3 / crypto** — несколько, но не системно
- **Brand identity / packaging** — вне scope (не дизайн-сайт)

### 2.4 Глубина каждого скриншота

Для каждой страницы:
- Desktop screenshot (1440px wide)
- Mobile screenshot (375px wide)
- Тeги: industry, color palette, year captured
- Доступ к **Figma file** (на Pro): можно скачать, разобрать как анатомию
- Bookmark в коллекции пользователя

**Не предоставляется:** видео-flow (это в Page Flows), interaction recordings, A/B-test results, conversion data.

---

## 3. Pricing 2026

| Plan | Price | Что включено | Когда |
|------|-------|--------------|-------|
| **Free preview** | $0 | Просмотр всех скриншотов без полной фильтрации, без Figma-файлов, без bookmarks | Quick browse, оценка |
| **Pro Monthly** | $14/мес | Все фильтры, Figma file access, unlimited bookmarks, 50+ pattern sections | Краткий период работы (1 marketing-проект) |
| **Pro Yearly** | $139/год (~$11.60/мес, **17% скидка**) | То же + годовая поддержка | Долгосрочное использование |

**Pricing-аномалия:** в первоначальном промпте упоминалось «$36/qtr, $120/yr». На май 2026 quarterly tier **отменён**, цена за год **$139** (поднялась со $120 в апр 2025). Месячная — **$14**.

**Оплата:** Lemon Squeezy (EU-based payment, поддерживает RU/CIS-карты лучше чем Stripe). Можно отменить из dashboard в любой момент.

**Free vs Pro — главные различия:**
- Free: видишь thumbnails, не можешь фильтровать по industry/category, не можешь сохранять
- Pro: full access + **скачивание Figma-файлов** (это ключевая ценность — можно разобрать landing Linear по кусочкам и понять Auto Layout setup)

---

## 4. Когда использовать (use cases)

### 4.1 Идеальный сценарий

Ты строишь **SaaS-сайт** (B2B или B2C web-сервис) и тебе нужно:
- Hero section для landing — нужны 30+ примеров чтобы выбрать паттерн
- Pricing page — сравнить «3 tiers vs slider vs calculator» подход
- Onboarding flow — посмотреть как Notion/Linear проводят first-time user
- Pricing components — карточки vs tabs vs comparison table
- Email templates — как Stripe или Resend пишут welcome email

### 4.2 Полезный сценарий

- **Marketing landing для travel/housing продукта** (но только web-часть, не приложение)
- **Documentation site** (типа docs.stripe.com)
- **Changelog page** (a la Linear, Vercel)
- **About/Team page** для startup
- **Pricing tier** копирайтинг и layout

### 4.3 Не подходит

- **Mobile-first travel/housing app** — нет mobile patterns. Используй Mobbin или ScreensDesign.
- **E-commerce product page** — фрагментарно. Используй Baymard premium + Refero.
- **Editorial / blog с heavy content** — недостаточно глубоко. Awwwards лучше для motion/visual benchmark.
- **Поиск AI-инструментов или dashboard для analytics-heavy** — есть несколько, но Mobbin покрывает шире.

---

## 5. Workflow practical

### 5.1 Discovery → Research → Synthesis (1-2 hour)

```
1. SaaSFrame Free → быстрый browse 30 thumbnails
   ↓
2. Сохранить 8-12 в bookmarks (требует Pro)
   ↓
3. Group by pattern type (e.g. «hero with product video» vs «hero with screenshot»)
   ↓
4. Annotate: что работает (visual hierarchy, copy length, CTA placement)
   ↓
5. Skip plagiarism — extract pattern, не копировать pixel-perfect
```

### 5.2 Marketing landing для нового SaaS-продукта (полный workflow)

**Day 1 — Research (2 hours):**
1. SaaSFrame → category «Landing pages» → filter by industry близкой к твоей (e.g. «productivity», «developer tools»)
2. Сохранить 20-30 в bookmarks
3. Скачать Figma-файлы 5-7 наиболее релевантных
4. В Figma open all → сравнить hero, feature blocks, CTAs side-by-side

**Day 2 — Synthesis (2 hours):**
5. Заметить commonalities: «у 70% hero — текст + product screenshot справа», «pricing на странице — 3 tiers»
6. Заметить differentiators: «Linear hero — кастомное animated background, Stripe — code snippet как hero visual»
7. Скетч в Figma 3 концепта своего hero, базируясь на patterns

**Day 3 — Build (4-6 hours):**
8. Build base layout с одним-двумя SaaSFrame-файлами как reference на боковом экране
9. Customize copy и visuals под свой бренд
10. Pre-launch: проверить mobile через SaaSFrame mobile-screenshots

**Day 4 — Critique:**
11. Compare свой landing с топ-3 конкурентов из SaaSFrame
12. Refine: typography scale, spacing rhythm, CTA visual weight

### 5.3 Email design (быстрый workflow, 30 min)

1. SaaSFrame category «Emails» → отсортировать по типу (welcome / transactional / nurture)
2. Скачать 5 примеров welcome email (Notion, Linear, Resend, Stripe, Vercel)
3. Заметить: opening line, CTA placement, footer, what action they ask
4. Build свой welcome email с reference window сбоку

### 5.4 Account/onboarding flow design

1. Category «Onboarding flows» → 351 examples
2. Filter by industry (productivity, dev tools, fintech)
3. Сохранить screen-by-screen sequences 3-5 продуктов
4. Map common flow: Splash → Sign-up form → Email verify → Choose plan → First action
5. Identify «one trick»: e.g. Notion's «pick your role» step, Linear's keyboard shortcut education
6. Apply: модифицировать base flow под свой product

---

## 6. Limitations / caveats

### 6.1 Selection bias

**Что в библиотеке:** modern, well-designed SaaS бренды 2022-2026. Skewed к hot startups, dev-tools, productivity, AI-companies.

**Что НЕ в библиотеке:**
- Legacy enterprise (Salesforce, Oracle UI) — тяжёлый, но реальный для большинства B2B
- Crappy-but-effective sites (типа G2, Capterra-стиль) — где UX так себе, но конверсия высокая
- Industry-specific (medical, legal, government) — недопредставлены

**Следствие:** если копируешь паттерны из SaaSFrame, рискуешь сделать «ещё один Linear-clone» — visually trendy, но не подходящий по контексту.

### 6.2 No conversion / metrics data

- Видишь как страница выглядит — не видишь, **работает** ли она
- Pricing page Stripe (красивая) ≠ pricing page с лучшим conversion rate
- Дополняй: смотри А/B-tests на growth.design, marketingexamples.com, analytics platforms

### 6.3 Static screenshots, no interactions

- Видишь финальное состояние — не видишь loading, hover, error, validation
- Для interaction patterns → Page Flows (video recordings)
- Для error/empty states — некоторые есть отдельно, но не системно

### 6.4 Trend lag

- Библиотека обновляется, но не daily
- Самые свежие AI-design trends (apr 2026) могут быть представлены 2-3 примерами
- Дополняй: Twitter/X дизайнеров (Steve Schoger, Shawn Wang), Twitter SaaS founders

### 6.5 Copy не научит

- Видишь «Hero copy: Speed up your workflow» — не видишь почему именно так формулировано
- Для копирайтинга → marketingexamples.com, swipe.co, harryd.gibbs

### 6.6 Pricing changes

- $14 → потенциально может вырасти. Подписка не «lifetime», cancel anytime
- Если тебе нужен библиотека на 10 недель learning path — Pro Monthly $14 разумнее годовой

---

## 7. Travel/housing app applicability

### 7.1 Краткий ответ

**Низкая прямая применимость для mobile-app части. Высокая для marketing-сайта продукта.**

### 7.2 Что взять из SaaSFrame для travel/housing проекта

**Когда полезен (marketing/web context):**
- Landing для travel-сервиса (типа Airbnb home, Booking landing)
- Pricing для tier-системы (Free / Pro / Business host plans)
- About/Team/Mission pages для бренд-доверия (важно для travel — trust signals критичны)
- Onboarding для **web** части (если есть signup как landlord/host)
- Documentation для API (если travel-сервис имеет developer access)

**Конкретные паттерны для travel:**
- Hero section с large hero image + booking widget (паттерн Airbnb / Booking)
- Trust badges / press logos clouds
- Reviews / testimonials section с photo + name + verified badge
- Pricing для multi-tier hosts (Basic / Pro / Plus)
- FAQ accordion (типичный для booking decision-making)

### 7.3 Что НЕ применимо

- **Mobile booking flow** — search → results → property detail → booking → checkout. Это **mobile-only паттерны**, в SaaSFrame нет. Используй Mobbin (категория «Travel» → Airbnb, Booking, Hopper, Vrbo, Hotels.com).
- **In-app messaging** между host/guest — mobile pattern, нет в SaaSFrame.
- **Map-based search UI** (карта с pinned properties) — нет.
- **Photo galleries для listings** — фрагментарно (есть в e-commerce-context, но не travel-specific).

### 7.4 Combined workflow для travel/housing продукта

```
For marketing site (web)        → SaaSFrame (Pro $14/мес × 1 месяц)
For mobile app screens          → Mobbin (Premium $35/мес) или ScreensDesign
For booking/checkout flows      → Page Flows (Yearly $99)
For e-commerce conversion data  → Baymard Travel benchmark
For visual/motion benchmark     → Awwwards (free browsing)
```

**Total budget рекомендация для travel/housing 10-week project:** SaaSFrame Pro Monthly ($14) + Mobbin Pro Monthly ($35) + Page Flows Quarterly ($39) = **~$88 за 1 месяц research-фазы**. Дальше отписаться.

---

## Further reading

- [SaaSFrame Home — main library](https://www.saasframe.io/) — стартовая точка, browse free
- [SaaSFrame Blog — 10 SaaS Landing Page Trends for 2026](https://www.saasframe.io/blog/10-saas-landing-page-trends-for-2026-with-real-examples) — бесплатный contentе с разбором свежих трендов
- [SaaSFrame Pricing Page Examples (211)](https://www.saasframe.io/categories/pricing-page) — глубокая категория именно по pricing
- [SaaSFrame Landing Page Examples (284)](https://www.saasframe.io/categories/landing-page) — флагманская категория
- [SaaSUI vs SaaSFrame comparison](https://www.saasui.design/blog/saasui-vs-saasframe-which-saas-design-inspiration-library-is-right-for-you) — сравнение с конкурентом SaaSUI
- Книга «Make Your SaaS Sticky» (как извлекать паттерны из примеров) — Hiten Shah

## Cross-references

- `./mobbin_deep_dive.md` — для mobile-first inspiration (когда SaaSFrame не покрывает)
- `./screenlane_screensdesign.md` — для iOS app screens, когда нужны mobile screens
- `./page_flows_user_journeys.md` — для video flows и interaction details
- `../01_foundation/ux_ui_tools_landscape_2026.md` — общая карта tools landscape

## Changelog

- 2026-05-03 — создан
