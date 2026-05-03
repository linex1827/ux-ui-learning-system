# Relume — AI Sitemap & Wireframes для marketing-сайтов (research, май 2026)

> Snapshot 2026-05-03. Цены и features меняются — проверять.

## TL;DR

Relume — AI-инструмент для генерации **sitemap → wireframes → style guide → готовых компонентов** под marketing-сайты (landing pages, agency sites, SaaS marketing). Не для product UX. 1000+ pre-designed components, экспорт в Figma/Webflow/React. Starter $32/мес, Pro $40/мес. Сильная сторона — speed для marketing-задач (от идеи до Webflow за 1–2 дня); слабая — не работает для app UI/dashboards/sophisticated UX.

---

## 1. Что это

**Relume** (https://www.relume.io/) — стартап из Австралии, основан 2020, эволюционировал из библиотеки Webflow-компонентов в AI-website-builder. На май 2026 — стандарт для агентств/freelancers, делающих marketing sites на Webflow.

**Что делает workflow:**
1. **Sitemap AI** — текст-описание бизнеса → структура страниц (Home, About, Pricing, Contact + поддиректории)
2. **Wireframe AI** — sitemap → wireframes на основе **реальных компонентов** (не Lorem-ipsum заглушек)
3. **Style Guide AI** — colors, typography, spacing tokens автоматически
4. **Export** → Figma plugin / Webflow / React code

**Ключевая позиция Relume:** «AI assistant для **professional designers**, не replacement». В отличие от Wix/Framer AI, Relume не пытается сделать всё сам — он ускоряет sitemap+wireframe фазы, а финальный полишинг отдаёт в Figma/Webflow.

**Кто пользуется:** Webflow-агентства, freelance web-designers, marketing teams в SaaS-стартапах, маркетологи которые сами свёрстывают landing.

**Аналогия для backend-dev:** «scaffold-генератор» (типа `create-next-app`) для marketing-сайтов: даёт структуру + базовые компоненты, дальше ты их кастомизируешь.

---

## 2. Ключевые AI features

### Sitemap AI

Промпт: `"AI startup helping designers prototype faster, target audience product designers and PMs"` → выдаёт визуальный sitemap:

```
Home
├── Features
│   ├── For Designers
│   └── For PMs
├── Pricing
├── Use Cases
│   ├── Wireframing
│   └── Prototyping
├── Resources
│   ├── Blog
│   └── Documentation
└── Contact
```

Можно drag-and-drop пересобирать структуру. Каждая страница потом генерируется отдельно ([Building sitemap](https://www.relume.io/resources/docs/building-a-sitemap-with-ai)).

### Wireframe AI (one-click из sitemap)

Из sitemap кнопкой "Generate wireframes" → AI собирает каждую страницу из **реальных Relume-компонентов** (1000+ библиотека). Не Lorem-ipsum: AI вписывает реалистичный copy на основе бизнес-описания.

Что генерируется на странице "Features":
- Hero section с заголовком + subheadline + CTA
- 3-column features grid с иконками
- Testimonials carousel
- CTA section

Это **un-styled** wireframes (только структура + копия). Стилизация идёт через Style Guide шаг.

### Style Guide AI

Auto-generates:
- **Color palette** (primary, secondary, neutrals, semantic — error/success)
- **Typography scale** (H1–H6, body, captions)
- **Spacing system** (4px / 8px grid)
- **Component variants** (buttons, cards в разных стилях)

Применяется ко всем wireframes в проекте одной кнопкой.

### Component Library (1000+ pre-built)

Каждый компонент — реальный, человеком дизайненный, не AI. Категории:
- Heroes (40+ вариантов)
- Features (50+)
- Testimonials, Pricing, FAQ, CTAs, Footers, Headers, Logos, Stats, Teams

Все совместимы с Webflow, Figma, React (3 export-формата).

### Что отсутствует

- **Нет product UX** (app screens, dashboards, complex flows)
- **Нет prototyping** (interactive demo) — только static wireframes
- **Нет hosting** (export → Webflow/external для деплоя)
- **Нет real-time collaboration** уровня Figma (basic share-link)

---

## 3. Pricing 2026

| Plan | Цена | Что входит |
|------|------|------------|
| Free | $0 | 30 Webflow-компонентов, 1 проект, basic AI |
| Starter | $32/mo ($26 annual) | Full library 1000+, AI sitemap+wireframes, 5 wireframe pages, 1 проект |
| Pro | $40/mo per member | Unlimited projects, full AI, priority support, team features |
| Agency | Custom | Multi-team, white-label опции |

Источники: [Relume pricing](https://www.relume.io/pricing), [Banani review 2026](https://www.banani.co/blog/relume-ai-features-and-alternatives), [UIGuides 2026](https://www.producthub.dk/tools/relume-review).

**Annual billing:** ~15% скидка на Starter и Pro.

**Что считается за «AI-credits»:** sitemap-генерация = 1, wireframe-комплект (5 pages) = 1, style guide = 1. Free tier даёт несколько генераций для теста, дальше нужен Starter.

**ROI calculation для freelancer'а:** один marketing site обычно $2000–5000 в Webflow-агентстве. Relume Pro $40/мес = $480/год. Если ты делаешь 1+ сайт в год — окупается мгновенно.

---

## 4. Сравнение с альтернативами

| Параметр | Relume | Framer AI | Webflow | v0 |
|----------|--------|-----------|---------|-----|
| Цена базовая | $32/mo | $10–30/mo | $14–39/mo | $20/mo |
| Free tier | 30 components | 1000 pages on subdomain | 1 site | $5 credits |
| Sitemap AI | **Да (топ-фича)** | Нет | Нет | Нет |
| Wireframes AI | **Да (1-click)** | Да (basic) | Нет | Нет |
| Style guide AI | Да | Auto-generated | Manual | Auto |
| Component library | 1000+ pre-built | 100+ + AI gen | Marketplace | shadcn/ui |
| Hosting | **Нет** (export only) | Да (full hosting) | Да (full) | Vercel deploy |
| Output | Figma/Webflow/React export | Live site на Framer | Live site на Webflow | React app |
| Best for | Webflow agencies, sitemap+wireframe фаза | Designer-led marketing sites end-to-end | Production CMS-heavy sites | App UI components |

**Honest take:** Relume и Framer AI **не конкуренты** — они в разных частях pipeline:
- **Relume** = планирование (sitemap+wireframe) → потом deploy куда-то
- **Framer AI** = end-to-end (генерация + hosting + CMS)
- **Webflow** = production CMS (Relume часто экспортит в Webflow)

Часто используются **вместе**: Relume для sitemap+wireframe → export в Webflow → final styling в Webflow → publish ([LogRocket Framer review](https://blog.logrocket.com/ux-design/framer-next-full-stack-web-design-tool/)).

---

## 5. Workflow practical: travel/booking landing page

**Use case:** marketing landing для приложения «Бронирование жилья в Алматы» — нужно за 1 рабочий день собрать сайт перед запуском MVP.

**Шаги:**

1. **Sitemap AI prompt:**
   ```
   Marketing landing for short-term rental booking platform in Kazakhstan.
   Target: travelers + apartment owners. Need:
   - Hero with search
   - How it works (3 steps for travelers, 3 for owners)
   - Featured listings
   - Testimonials, FAQ, pricing for owners, contact
   ```
2. **Sitemap output** (15 секунд):
   - Home (Hero + Features + Listings + Testimonials + CTA)
   - For Travelers (How it works, Safety, Reviews)
   - For Owners (How to list, Pricing, Support)
   - About, Contact, FAQ, Legal pages
3. **Generate Wireframes** (one-click) — каждая страница собрана из реальных Relume-компонентов с полу-реалистичной копией.
4. **Style Guide:** prompt → `"warm earthy palette, terracotta primary, sans-serif, modern minimalist"` → генерация цветов + типографики.
5. **Apply to all wireframes** — стилизация в один клик.
6. **Export to Webflow** (Pro plan) или Figma plugin (если хочешь докрутить дизайн руками).
7. **В Webflow:** заменить placeholder-текст на реальный, добавить реальные фото жилья, подключить CMS-collections для listings.
8. **Publish.**

**Total time:** 4–8 часов один человек (вместо 2–3 дней с нуля). Главная экономия — sitemap + wireframe + базовый styling.

**Что Relume НЕ сделает:**
- App UI (screens приложения для бронирования) — это уже Figma + Uizard/UX Pilot
- Backend (Stripe payments, listings DB) — это уже Webflow CMS / custom dev
- A/B testing CTR — это VWO/Optimizely

---

## 6. Output quality / limitations

### Сильные стороны

- **Реальные компоненты, не AI-сгенерённые** → output выглядит profession ready (особенно если знаешь Webflow)
- **Sitemap visualization** — лучшая на рынке среди AI-tools
- **Webflow integration** — нативная, без потерь
- **Figma plugin** — корректный экспорт с Auto Layout, Variants, Variables (в отличие от Uizard plugin'а)
- **Speed для landing-фазы** — реально 1-day MVP

### Слабые стороны

- **Только marketing sites** — не для product UX (app screens, dashboards)
- **Нет hosting** — нужен Webflow или другой builder для production
- **Compositions feel similar** — Hero + 3 features + testimonials + CTA повторяется. Сайты выглядят «relume-ish»
- **Custom illustrations / brand identity слабо** — нужно докрутить в Figma
- **Localization** — генерация только English; копия на русском требует ручной перепечатки
- **Style guide ограничен** — не Variables-уровня системы, а basic tokens
- **Цена выше Visily/Stitch** для не-Webflow workflow

### Honest take по качеству

Output Relume **on par с middle-quality Webflow-агентством** ($3K-5K сайты). Не дотягивает до top-tier дизайн-студий ($20K+). Идеально для **B2B SaaS marketing landing**, **agency one-pagers**, **bootstrapped SaaS startups**.

---

## 7. Когда выбирать

**Выбирай Relume если:**
- Делаешь **marketing/landing site**, не продуктовый UI
- **Webflow** — твой target deploy
- Нужно **sitemap + wireframe** ускорить (главная сила)
- Ты **freelancer/agency**, делаешь 1+ сайт в месяц
- Нужны **real components**, не AI-сгенерённый «generic look»

**НЕ выбирай если:**
- Делаешь **app UI** (Visily/UX Pilot/Uizard/Stitch)
- Нужен **hosting** end-to-end → Framer
- Нужна **CMS-heavy** функциональность → Webflow напрямую
- Бюджет $0 → Stitch + free Webflow plan
- Нужен **product design system** (Variables, Variants на проде) — Figma + Tokens Studio

**Decision tree для marketing site:**
```
Marketing site?
├── Нет → не Relume (см. visily_ux_pilot.md / google_stitch.md)
└── Да → нужно за 1 день?
        ├── Да → Relume (sitemap + wireframe) → Webflow (deploy)
        └── Есть время → Figma → дизайн → Webflow (без AI)
```

**Combo-стек, который работает (apr 2026):**
1. Relume → sitemap + wireframe + style guide (1–2 дня)
2. Webflow → final styling + CMS (1–3 дня)
3. **TOTAL:** $40 + $14/мес = $54/мес, готовый production marketing site за неделю

---

## 8. Travel/housing app applicability

**Что Relume даст для проекта пользователя:**

| Этап | Relume полезен? | Почему |
|------|------------------|--------|
| Marketing landing (week 9–10) | **Да, очень** | Главный use case |
| App UI (booking screens) | Нет | Не для product UX |
| Design system для app | Нет | Только для marketing |
| Onboarding flow в app | Нет | Web-only mindset |
| Investor pitch site | **Да** | Sitemap + 5 страниц + Webflow за день |
| Blog / content marketing | **Да** | CMS templates готовы |
| Listing detail (как страницы Airbnb) | Среднe | Templates есть, но не оптимизированы под booking-conversion |

**Конкретный сценарий для week 10 capstone (если делаешь travel/housing):**

1. **Capstone app screens** — Figma + Make / Stitch (НЕ Relume)
2. **Marketing landing для capstone** — **Relume** ускорит на 60–70%
3. **Portfolio site, где хостишь capstone case study** — Framer (без Relume) или Relume → Webflow

**Стоимость для capstone:**
- Если уже есть Webflow ($14/мес) + нужна marketing landing → Relume Starter $32/мес → итого $46 на 1 месяц использования
- Альтернатива бесплатная: Framer AI (free tier на subdomain) или Stitch + ручной перенос в Webflow free

**Personal recommendation:** для **portfolio case study** Relume не нужен — Framer free достаточно. Relume — для **profession-grade marketing sites клиентам** (если будешь брать freelance после переквалификации).

---

## Further reading

- [Relume official](https://www.relume.io/) — продукт
- [Relume Pricing](https://www.relume.io/pricing) — актуальные тарифы
- [Building a sitemap with AI](https://www.relume.io/resources/docs/building-a-sitemap-with-ai) — официальный гайд
- [Using the Relume Figma Plugin](https://www.relume.io/resources/docs/using-the-relume-figma-plugin) — workflow Figma export
- [UIGuides Relume Review 2026](https://www.producthub.dk/tools/relume-review) — independent review
- [Banani Relume Review](https://www.banani.co/blog/relume-ai-features-and-alternatives) — features + alternatives

## Cross-references

- `./uizard_ai_wireframes.md` — Uizard для app UI (другая ниша)
- `./visily_ux_pilot.md` — Visily для product UX
- `./google_stitch.md` — бесплатная альтернатива для exploration
- `./framer_ai_layout.md` — Framer AI как direct competitor для marketing sites
- `./ai_tools_comparison_2026.md` — head-to-head матрица
- `../01_foundation/ux_ui_tools_landscape_2026.md` — L10 AI слой

## Changelog
- 2026-05-03 — создан
