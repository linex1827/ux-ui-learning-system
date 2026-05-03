# Framer AI — генерация layout/sites (research, май 2026)

> Snapshot 2026-05-03. Часть Framer ecosystem (не stand-alone tool).

## TL;DR

Framer AI — это набор AI-фич **внутри** Framer (визуальный builder + hosting + CMS), не отдельный продукт. Главные фичи: AI Wireframer (генерация лейаутов), AI Workshop (coding assistant), AI translation, third-party integrations (OpenAI/Anthropic/Gemini). Free tier работает на subdomain. Pro $30/mo (annual) даёт 300 страниц + 200GB bandwidth + custom domain. Сильная сторона — **end-to-end** (AI генерация + design + hosting + CMS), слабая — Framer как продукт имеет высокий learning curve.

---

## 1. Что это

**Framer** (https://www.framer.com/) — визуальный no-code website builder, founded 2015 (Netherlands). Эволюция: от prototyping tool (2014–2020) → no-code site builder (2021+) → AI-assisted site builder (2024+).

**Framer AI ≠ stand-alone tool.** Это набор интегрированных AI-features внутри основного продукта Framer:
1. **AI Wireframer** — генерация layout из текста
2. **AI Workshop** — code-helper для custom компонентов
3. **AI Translate** — перевод сайта на 100+ языков
4. **Image Generation** — через интеграции (OpenAI, Gemini, Anthropic)
5. **Content AI** — генерация копирайта на основе контекста сайта

**Кто пользуется:** designers, маркетологи (особенно SaaS/agency), small business владельцы, фрилансеры. Сильная база у дизайнеров (visual editor лучше Webflow по UX), но steeper curve чем Wix/Squarespace.

**Аналогия для backend-dev:** «React + Vercel + Webflow CMS объединённые в один visual editor с AI sprinkles». Output — production-ready веб-сайт на хостинге Framer (или export как code).

---

## 2. Ключевые AI features

### AI Wireframer (layout generation)

Промпт → low-fidelity wireframe **сразу responsive** (desktop + tablet + mobile). Не просто structure, а реальный лейаут с placeholder контентом.

Промпт типа `"SaaS landing for video editing tool, hero with video preview, 3 features, testimonials, pricing"` → 1-page wireframe за 15–30 секунд. Дальше **редактируется в обычном Framer-канве** (drag-and-drop, design controls).

Главное отличие от Relume: **не разбивает sitemap → wireframe → style guide**, а генерирует одну страницу сразу.

### AI Workshop (coding assistant)

Внутри Framer есть **Code Components** (custom React-компоненты в .tsx). AI Workshop помогает писать их через chat:
- `"create a pricing toggle component that switches between monthly/annual"`
- AI пишет .tsx code → встраивается в Framer canvas → редактируется визуально

Аналог v0 / Bolt.new, но **в контексте Framer site** (не stand-alone генератор).

### AI Translate

Сайт → перевод на 100+ языков с сохранением стиля. Поддержка multi-language CMS (отдельные коллекции на язык).

### Third-party AI integrations

Framer не делает proprietary AI-модели — использует:
- **OpenAI** (GPT-4/GPT-5 для текста, DALL-E для картинок)
- **Anthropic Claude** для длинных копирайтерских задач
- **Gemini** для image generation
- **Native plugins** в marketplace для нишевых задач

### CMS + AI

CMS-collections (для блога, listings, products) могут заполняться AI:
- Auto-summarize длинных полей
- Generate SEO-meta из title + content
- Translate коллекции

### Что отсутствует

- **Нет sitemap AI** (как у Relume) — только single-page generation
- **Нет multi-screen app flows** (это для marketing sites, не product UX)
- **Нет prototyping для apps** (есть basic interactions для landing-сайтов)
- **Нет MCP server** (в отличие от Figma/Stitch)

---

## 3. Pricing 2026

| Plan | Annual цена | Monthly цена | Что входит |
|------|-------------|--------------|------------|
| Free | $0 | $0 | 1000 pages, 10 CMS collections, Framer subdomain, branding |
| Mini | $5/mo | $7.50/mo | Connect custom domain, 100 page views/mo |
| Basic | $10/mo | $15/mo | 1000 page views, basic CMS, без Framer branding |
| Pro | $30/mo | $45/mo | 300 pages, 200GB bandwidth, full CMS, all AI features |
| Scale | $100/mo | $150/mo | 500+ pages, 2TB bandwidth, premium CDN, usage-based pricing |
| Enterprise | Custom | Custom | SSO, dedicated support |

Источник: [Framer pricing](https://www.framer.com/pricing).

**Annual = ~33% скидка** vs monthly.

**Что бесплатно vs платно:**
- AI Wireframer работает на всех планах (включая Free)
- AI Workshop работает на всех (но deploy custom code только на paid)
- AI Translate доступен от Pro
- Custom domain от Mini ($5/mo)

**Сравнение бюджета** (single user, year):
- Framer Pro: $360/год — full hosting + AI + CMS
- Webflow CMS: $276/год — без AI
- Relume + Webflow: $480 + $168 = $648/год — sitemap + production

Framer **дешевле** end-to-end stack'а Relume+Webflow для большинства marketing-кейсов.

---

## 4. Сравнение с альтернативами

| Параметр | Framer AI | Relume | Webflow | Wix Studio AI |
|----------|-----------|--------|---------|----------------|
| Цена базовая | $10–30/mo | $32/mo | $14–39/mo | $22/mo |
| Free tier | **Generous** (1000 pages on subdomain) | 30 components | 2 sites | Limited |
| AI generation | Layout + content | Sitemap + wireframe | Нет (manual) | Layout + content |
| Hosting | **Native** | Нет | Native | Native |
| CMS | Native | Нет | **Native (best)** | Native |
| Custom code | **AI Workshop** | Нет | Embed only | Limited |
| Real-time collab | Native | Basic | Native | Limited |
| Animations | **Best** (Framer Motion) | Templates | Native | Basic |
| Design freedom | **High** (visual editor) | Limited (templates) | High | Medium |
| Learning curve | **High** | Low | High | Low |
| Best for | Designer-led marketing sites | Sitemap+wireframe фаза | CMS-heavy production | Non-designers быстро |

### Framer vs Webflow (главный конкурент)

- **Framer:** дизайнерский UX, лучше анимации, AI native, free tier генерируен
- **Webflow:** более mature CMS, лучше eCommerce, лучше SEO out-of-box, маркет-плейс шаблонов больше
- **Verdict:** для **brochure/landing sites** Framer; для **CMS-heavy/eCommerce** Webflow ([LogRocket Framer review](https://blog.logrocket.com/ux-design/framer-next-full-stack-web-design-tool/))

### Framer AI vs обычный Framer

Framer AI — это не «версия» Framer, а **набор фич внутри Framer**. Если ты уже владеешь Framer-канвасом, AI ускоряет старт layouts на ~60%, но финальную работу всё равно делаешь вручную в visual editor.

Framer без AI — обычный builder. Framer с AI — builder + ChatGPT-помощник внутри.

---

## 5. Workflow practical: marketing landing для travel app

**Use case:** marketing landing для приложения «Бронирование жилья в Алматы», end-to-end за 1 день, deploy на custom domain.

**Шаги:**

1. **Open Framer → New Project → Use AI to start**
2. **Промпт AI Wireframer:**
   ```
   Marketing landing for short-term rental booking platform in Kazakhstan.
   Sections: hero with search, how it works, featured listings,
   testimonials, FAQ, CTA. Modern, warm earthy palette, terracotta primary.
   ```
3. **30 секунд** — Framer генерирует одностраничный landing с placeholder content. **Сразу responsive** (можно посмотреть mobile/tablet/desktop).
4. **Edit visually:**
   - Заменить placeholder copy на свой
   - Добавить реальные фото (через image plugins или upload)
   - Скорректировать spacing/colors через design panels
5. **Add CMS collection** для listings:
   - Schema: title, price, photos, description, location
   - Создать template для card → use в featured section
   - Добавить detail page для каждого listing
6. **AI Workshop** (если нужны custom components):
   - `"create a search component with location dropdown and date range"`
   - AI генерирует .tsx код
7. **Animations** — Framer Motion native, добавить scroll-triggered animations на hero/features
8. **AI Translate** — быстро локализовать на казахский + английский
9. **Custom domain** (Pro plan) → deploy → live за 1 день

**Total time:** 4–8 часов один человек, end-to-end. **Главное преимущество:** всё в одном tool, без export'ов между Relume/Figma/Webflow.

**Что Framer НЕ сделает:**
- App UI (booking screens приложения) — это Figma + product design tools
- Backend для бронирования (Stripe payments, listings DB) — нужны custom integrations или external backend (Supabase + Framer fetch)
- A/B testing CTR (нет встроенных) — нужны external (VWO/Optimizely embeds)

---

## 6. Output quality / limitations

### Сильные стороны

- **End-to-end в одном tool** — генерация → дизайн → hosting → CMS → analytics
- **Free tier generous** — 1000 страниц на subdomain бесплатно
- **Animations** — Framer Motion native, лучше всех конкурентов
- **Visual editor** — Figma-подобный UX, designers сразу понимают
- **Responsive auto** — generation сразу работает на всех breakpoints
- **AI Workshop** — coding assistant для custom компонентов
- **Custom domain** от $5/mo (Mini plan)

### Слабые стороны

- **Learning curve высокий** — для нон-дизайнеров не подойдёт; для дизайнеров — 1–2 недели чтобы освоить полноценно
- **AI generation generic** — лейауты выглядят «framer-ish», нужно докручивать для уникального look
- **CMS слабее Webflow** — для contented-heavy сайтов меньше features
- **SEO out-of-box средний** — Webflow лучше для SEO-tuning
- **Pricing скачет** — annual $30/mo, monthly $45/mo (40%+ разница)
- **Bandwidth limits** — на Pro 200GB, на больших сайтах легко превысить
- **Custom code limits на Free/Basic** — AI Workshop работает, но deploy ограничен
- **Не для apps** — только для marketing sites/landing pages/blogs

### Honest verdict

Framer AI — **best-in-class для designer-led marketing sites** (especially с animations и visual storytelling). Не для apps, не для CMS-heavy sites, не для нон-дизайнеров.

Сравнение с Webflow по [vibecoding.app](https://vibecoding.app/blog/framer-review): «Framer wins on design freedom and AI integration; Webflow wins on CMS depth and ecosystem maturity.»

---

## 7. Когда выбирать (decision)

**Выбирай Framer (с AI features) если:**
- Делаешь **marketing/landing/portfolio site** для себя или клиента
- Хочешь **end-to-end** в одном tool (не switch между Figma/Webflow/AI)
- Важны **animations** (scroll-triggered, page transitions, micro-interactions)
- Ты **дизайнер**, готов потратить 1–2 недели на освоение
- Нужен **custom domain + hosting** включён
- Хочешь **AI ускорить старт** (не делать всё руками с нуля)
- Бюджет $10–30/mo

**НЕ выбирай если:**
- Нужен **app UI / product UX** — Figma + Make / Visily / UX Pilot
- Делаешь **eCommerce/CMS-heavy** — Webflow / Shopify
- Ты **non-designer**, нужно за час — Wix Studio AI / Framer слишком сложный
- Нужен **sitemap + wireframe фаза отдельно** — Relume лучше
- Хочешь **бесплатно** для production (custom domain) — Framer Free только subdomain

**Decision tree (если думаешь между Framer / Relume / Webflow):**
```
Marketing site?
├── Нет → не Framer (см. visily/uizard/figma)
└── Да → нужен hosting + animations?
        ├── Да → Framer (end-to-end)
        └── Нет → нужен CMS-heavy?
                 ├── Да → Webflow + Relume для wireframes
                 └── Нет → Framer Free / Webflow basic
```

### Combo-стек, который работает (apr 2026)

**Designer-led:** Figma (для exploration of brand/visuals) → Framer (production marketing site) → $0–30/mo

**Agency:** Relume (sitemap+wireframe) → Webflow (production) → $54/mo

**Solo founder:** Framer AI alone → $0 на subdomain или $30/mo с custom domain

---

## 8. Travel/housing app applicability

**Что Framer даст для проекта пользователя:**

| Этап | Framer AI полезен? | Почему |
|------|---------------------|--------|
| App UI screens (booking) | **Нет** | Не для app UX |
| Marketing landing для capstone | **Да, очень** | Главный use case |
| Portfolio site (week 9–10) | **Да** | End-to-end за 1 день |
| Case study deep-dive page | **Да** | CMS под case studies + animations |
| Investor pitch site | **Да** | Animations + responsive за вечер |
| Blog для SEO | Среднe | CMS работает, но Webflow лучше для SEO |
| Multi-language site | **Да** | AI Translate native |

**Конкретный сценарий для week 9–10 (capstone + portfolio):**

**Капстон-проект:**
1. Apr UI (booking screens) → **Figma + First Draft + Make** (НЕ Framer)
2. Marketing landing для капстона → **Framer AI** (1 день, $0 на subdomain)
3. Portfolio с case study капстона → **Framer AI** (custom domain $5/mo Mini plan, или $30/mo Pro если хочешь больше pages)

**Стоимость:**
- Free Framer subdomain (для тестового portfolio) — $0
- Framer Mini ($5/mo) — для одного marketing site с custom domain
- Framer Pro ($30/mo) — если делаешь 2+ сайта одновременно (capstone landing + portfolio)

**Personal recommendation:** для **portfolio site** Framer Mini ($5/mo) — sweet spot. Custom domain включён, AI features работают, hosting нативный. Альтернатива бесплатная — GitHub Pages + Astro template, но потеряешь 80% времени на разработку.

---

## Further reading

- [Framer official](https://www.framer.com/) — продукт
- [Framer AI page](https://www.framer.com/ai/) — обзор AI-фич
- [Framer Pricing](https://www.framer.com/pricing) — актуальные тарифы
- [LogRocket: Framer next full-stack web design tool](https://blog.logrocket.com/ux-design/framer-next-full-stack-web-design-tool/) — independent deep review
- [vibecoding.app: Framer Review 2026](https://vibecoding.app/blog/framer-review) — pros/cons
- [hxmzaehsan: Framer Pricing Breakdown](https://www.hxmzaehsan.com/blog/framer-pricing-breakdown) — детальный pricing analysis

## Cross-references

- `./relume_sitemap_ai.md` — конкурент в marketing sites (sitemap-фаза)
- `./figma_ai_suite.md` — Figma Make для prototyping (другая ниша)
- `./google_stitch.md` — бесплатная альтернатива для exploration
- `./ai_tools_comparison_2026.md` — head-to-head матрица
- `../01_foundation/ux_ui_tools_landscape_2026.md` — L10 AI слой

## Changelog
- 2026-05-03 — создан
