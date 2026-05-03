# Screenlane (→ Page Flows) и ScreensDesign — глубокое исследование (май 2026)

> Источник: research-агент, 2026-05-03. Snapshot на момент создания.
> Покрывает: историю, scope, content, pricing, когда какой использовать, важные redirect'ы (Screenlane → Page Flows; DesignVault → ScreensDesign).

## TL;DR

**Screenlane** (бывший UI Movement, агрегатор daily UI screens, mobile + web) **в 2025 переадресован на Page Flows** (`screenlane.com` 301 → `pageflows.com`). Если ищешь Screenlane как отдельный продукт — его больше нет. Использовать Page Flows напрямую (`pageflows.com`, $13/мес quarterly или $99/год). **ScreensDesign** (`screensdesign.com`) — узкий специализированный продукт: **1,500+ top iOS apps**, +40 weekly, фокус на **onboarding & paywalls** (где crucial conversion points). Pricing — closed (custom quote), позиционируется как «UI intelligence» для product teams. **DesignVault** (старый pattern library) **в 2025 объединился со ScreensDesign** (`designvault.io` 301 → `screensdesign.com`). Для backend-dev → designer: **ScreensDesign** для top iOS conversion patterns, **Page Flows** для video-flows и web/Android. Mobbin остаётся самым широким, эти — узкоспециализированные дополнения.

---

## 1. Что это

### 1.1 Screenlane — статус 2026 (DEFUNCT, redirected)

**Был (до 2024):** UI Movement → ребрендирован в Screenlane → daily-curated UI screens, mobile + web. Free tier с просмотром, paid с бóльшим архивом и фильтрами.

**Сейчас (май 2026):** домен `screenlane.com` **301 redirect на pageflows.com**. Продукт **Screenlane как отдельный больше не существует**. Скорее всего — был приобретён Page Flows или оба под одной крышей.

**Что делать:**
- Если в roadmap/learning path упоминается Screenlane — обновить на Page Flows
- Не пытаться использовать `screenlane.com` напрямую — пойдёт на pageflows.com

### 1.2 ScreensDesign — что это (ACTIVE)

**Сайт:** https://screensdesign.com/

**Запущен:** ~2023, набрал известность в 2024-2025 как **«visual intelligence для iOS top apps»**.

**Концепт:** не general-purpose UI library. **Специализирован на iOS top-1500 apps** (по revenue + downloads), фокус на **onboarding flows и paywalls** — двух самых conversion-critical points в mobile apps.

**Для кого:**
- Product designers in B2C mobile (где paywalls = revenue)
- Growth designers / PMs изучающие монетизацию
- iOS app teams делающие redesign onboarding
- Не для: web, B2B, Android-first продуктов

### 1.3 DesignVault — статус 2026 (MERGED into ScreensDesign)

**Был (до 2024):** DesignVault — pattern library с web + mobile screenshots, broader scope чем ScreensDesign.

**Сейчас:** `designvault.io` **301 → screensdesign.com`. Контент скорее всего интегрирован в ScreensDesign или depreciated. На май 2026 — отдельного продукта DesignVault нет.

---

## 2. Scope и data

### 2.1 Page Flows scope (replacement for Screenlane)

```
PAGE FLOWS LIBRARY 2026
├─ iOS user flows (onboarding, sign-up, transactions, social)
├─ Android flows (parallel categories)
├─ Web flows (desktop-focused)
├─ Email templates (welcome, transactional, re-engagement)
└─ Annotated screen recordings (с видео — главное отличие от Mobbin)

Reach: «100,000+ designers, 10,000+ brands trusted»
Sources: Airbnb, Dropbox, Slack, Notion, Stripe и т. д.
```

См. `./page_flows_user_journeys.md` для подробностей.

### 2.2 ScreensDesign scope

```
SCREENSDESIGN LIBRARY 2026
├─ 1,500+ top iOS apps (curated by revenue + downloads)
├─ +40 new apps per week (rolling updates)
├─ Focus areas:
│   ├─ Onboarding flows (welcome, signup, permissions, tutorial)
│   ├─ Paywalls (subscription screens, trial offers, upgrade prompts)
│   ├─ Login / authentication
│   └─ Conversion funnel screens
├─ Performance metadata:
│   ├─ Revenue tier (filter by est. monthly revenue)
│   ├─ Install tier (downloads bucket)
│   └─ Category (productivity, fitness, dating, gaming, etc.)
└─ Custom collections (build your own swipe file)
```

### 2.3 Глубина каждой записи (ScreensDesign)

Для каждого app:
- Multiple screen captures (welcome → signup → permissions → first action → paywall)
- App metadata: name, category, est. revenue, downloads
- Interactive screen captures + **video previews** (что-то типа Page Flows-style)
- «Performance score» — proxy для популярности
- Tags: industry, monetization model (subscription / freemium / paid), target demographic

**Что отличает от Mobbin:**
- Mobbin = wide (все app types, all flows, both iOS+Android+Web)
- ScreensDesign = deep на iOS conversion-critical screens
- Mobbin не делает фильтра по revenue/downloads, ScreensDesign — да

### 2.4 Что НЕ покрывает ScreensDesign

- Android apps (только iOS)
- Web apps / SaaS landing — нет (см. SaaSFrame)
- Editorial / non-app patterns
- Эстетический visual benchmark (motion, parallax) — нет (см. Awwwards)
- Полные user journeys деталь — фрагментарно (онбординг + paywall, остальное опционально)

---

## 3. Pricing 2026

### 3.1 Page Flows (replacement for Screenlane)

| Plan | Price | Что включено |
|------|-------|--------------|
| **Trial** | $2.95 (3 days) | Полный доступ для оценки |
| **Quarterly** | $39 ($13/мес) | All flows, unlimited bookmarks, batch download |
| **Yearly** | $99 ($8.25/мес, 15% скидка) | То же, годовая |
| **Team** | $199/год (3-10 users) | Shared collections, admin |

### 3.2 ScreensDesign

**Pricing model:** **closed / custom quote**. На сайте на май 2026 цены не публикуются — нужно запросить через «Contact sales» или «Free demo».

**По третьим источникам (SoftwareSuggest, NeoAds, Sleek):**
- Позиционируется как **B2B-product** для product teams (не индивидуальные дизайнеры)
- Tier-based pricing (Starter / Professional / Enterprise) — но цифры не раскрыты
- Free demo доступен (без активации платного)
- По структуре похоже на enterprise tools типа UserTesting, Maze (~$50-200/мес/seat)

**Практический совет:**
- Если ты individual designer → не платить, использовать free demo + Mobbin (где данные похожие, но открытая цена $35/мес)
- Если ты team / company → запросить demo, попробовать на 1-2 проекта, оценить
- Альтернатива (free): просмотр Apple App Store top charts + screenshots самих apps

---

## 4. Когда использовать (use cases)

### 4.1 Page Flows — когда

**Используй когда нужно:**
- **Видео flow** определённого app (как Airbnb проводит signup, screen-by-screen с переходами)
- **Email templates** (большой архив)
- Reference для product интерфейсов (но Mobbin шире)
- **Combined web + mobile + email** в одной библиотеке

**НЕ используй когда:**
- Нужна только pattern-inspiration без видео — Mobbin дешевле и шире
- Нужны паттерны B2B SaaS landing — SaaSFrame специализированнее
- Нужны iOS top-conversion screens specifically — ScreensDesign глубже

### 4.2 ScreensDesign — когда

**Используй когда:**
- Делаешь **paywall redesign** для B2C iOS app — крутая база примеров топ-1500 apps
- Изучаешь **onboarding optimization** для mobile (где first 30 sec → retention)
- Нужно сделать **competitive audit** мобильного monetization-модели
- В команде есть бюджет $50+/мес на specialised tool

**НЕ используй когда:**
- Бюджет $0 или близко — выберать Mobbin или free Apple Store browsing
- Делаешь web product — не покрывает
- Делаешь Android app — не покрывает
- Нужны e-commerce / checkout flows — Baymard глубже

### 4.3 Decision tree

```
Нужно дизайн-inspiration? Какой тип продукта?

├─ SaaS web product
│   └─ SaaSFrame (Pro $14/мес)
│
├─ Mobile app (любой тип, любая платформа)
│   ├─ Бюджет $0 → Apple Store + Google Play screenshots
│   ├─ Бюджет $35/мес → Mobbin (самый широкий)
│   └─ Specialised iOS conversion → ScreensDesign (custom quote)
│
├─ Нужны видео-flows
│   └─ Page Flows ($13/мес quarterly)
│
├─ Нужны polished marketing/visual benchmark
│   └─ Awwwards (free + $6.7/мес для Pro)
│
└─ E-commerce / checkout специфика
    └─ Baymard Premium ($129/мес) или Refero ($бесплатно community)
```

---

## 5. Workflow practical

### 5.1 ScreensDesign — paywall redesign workflow (3 hours)

**Setup:**
- Получить free demo access (запросить через сайт)
- Открыть Figma side-by-side с ScreensDesign

**Phase 1 — Survey (1 hour):**
1. ScreensDesign → filter «Paywalls» + category «Productivity» (или твоя)
2. Просмотреть 30-50 paywalls top apps
3. Заметить patterns:
   - Verbal framing («Try Free» vs «Subscribe» vs «Continue»)
   - Pricing display (year vs month, savings %, free trial mention)
   - Visual hierarchy (one CTA vs three tiers)
   - Trust elements (reviews, social proof, refund policy)

**Phase 2 — Capture (45 min):**
4. Сохранить 8-10 paywalls в collection
5. Group by «framing» (urgency / value / risk-reversal)
6. Take screenshots / capture в Figma

**Phase 3 — Synthesis (45 min):**
7. Identify сильнейшие 3 паттерна для своего сценария
8. Make «pros/cons matrix» каждого
9. Sketch 2 concept variants собственного paywall

**Phase 4 — Build (separately, 4-6 hours):**
10. Build чистую версию в Figma с reference open
11. Pre-submit к user testing / стейкхолдерам

### 5.2 ScreensDesign — onboarding redesign workflow (4 hours)

1. Filter by «Onboarding» + revenue tier «Top 100» (где stakes высокие)
2. Сохранить 5-7 apps with strong onboarding (e.g. Notion, Headspace, Cal AI, Duolingo)
3. Reverse-engineer steps (Splash → Welcome → Permissions → Account → First Action)
4. Time each step (some apps 30 sec to value, some 2 min)
5. Identify «one trick»: e.g. Headspace's 1-question quiz, Cal AI's photo demo, Duolingo's gamification
6. Apply: build своего onboarding с 4-6 steps, integrating 1-2 «tricks»

### 5.3 Combined Mobbin + ScreensDesign workflow

**Когда оба нужны:**

```
Mobbin → broad survey (50+ apps, all flows, get bigger picture)
    ↓
ScreensDesign → deep dive on critical conversion screens
    ↓
Output → twin reference (broad + deep)
```

**Конкретно:** Mobbin для navigation + content patterns, ScreensDesign для onboarding+paywall.

### 5.4 Когда хватает только free (no subscription)

- Apple App Store: top charts → screenshots каждого app (5-10 visible per app)
- Google Play: same
- Twitter/X: дизайнеры регулярно постят onboarding teardowns (поиск «onboarding teardown», «paywall analysis»)
- YouTube: search «{app name} onboarding», «{app name} paywall» — есть captures
- Mobbin free trial (7 дней) → массовый capture в недельной фазе research

---

## 6. Limitations / caveats

### 6.1 Page Flows / Screenlane

- Видео-flows — heavy assets, медленное приложение
- Не все apps capture'нуты — фокус на known брендах
- Нет performance / conversion data
- См. подробности в `./page_flows_user_journeys.md`

### 6.2 ScreensDesign — caveats

**Closed pricing — barrier для individual designers**
- Невозможно сравнить ROI без demo discussion
- Demo может включать sales-pressure
- Если бюджет личный — экономнее Mobbin или free альтернативы

**Только iOS — не покрывает половину рынка**
- Android apps — нет
- Многие top productivity apps Android-first (e.g. Indian dev tools) — отсутствуют
- Tablet/iPad — фрагментарно

**Focus narrow → миссит другие важные screens**
- Settings, edge cases, error states, empty states — не приоритет
- Если редизайнишь settings UX, ScreensDesign не поможет — нужен Mobbin

**«Top apps» bias**
- 1,500 apps — это уже filtered set, миссит innovative apps от small studios
- Conformity bias: твой app станет похож на остальные top apps, без differentiation

**Data freshness**
- +40/week sounds frequent, но это incremental updates
- Если app сделал redesign 2 недели назад — может ещё не в библиотеке
- Always cross-check live App Store

### 6.3 ScreensDesign vs Mobbin — кому что

| Критерий | Mobbin | ScreensDesign |
|----------|--------|---------------|
| Платформы | iOS + Android + Web | Только iOS |
| Apps в библиотеке | 5,000+ | 1,500+ |
| Update frequency | Daily | +40/week |
| Focus | Wide (все flows) | Deep (onboarding + paywall) |
| Pricing | Public ($35/мес) | Custom quote (estimated $50-200/мес) |
| Best for | Individual designer, broad research | Team / B2B, conversion-critical work |
| Free option | 7-day trial | Free demo (по запросу) |

**Bottom line:** Для большинства individual designers — **Mobbin преобладает**. ScreensDesign оправдан если ты в team/company делаешь serious paywall/onboarding work и ROI оправдывает.

### 6.4 Будущая судьба DesignVault

DesignVault → 301 на ScreensDesign. Это либо acquisition, либо rebrand. На май 2026:
- Если в roadmap/master docs упоминается DesignVault — обновить на ScreensDesign
- Если планировал использовать DesignVault — продукта нет, перейти на ScreensDesign или Mobbin

---

## 7. Travel/housing app applicability

### 7.1 Page Flows для travel/housing

**Высокая применимость для mobile travel-app:**
- Booking flow (search → results → property detail → checkout) — есть видео-recordings Airbnb, Booking, Vrbo
- Onboarding для travel (geolocation permission, notifications, payment setup)
- Email templates (booking confirmation, reminders, cancellation)
- Customer support flows

**Конкретный workflow для travel app:**
1. Page Flows → filter Airbnb / Vrbo / Booking + iOS
2. Capture full booking flow (10-15 screens × 3 brands)
3. Map common steps: Search → Filters → Map view → Listing → Reviews → Dates → Payment → Confirmation
4. Identify differentiators: Airbnb's photo carousel, Booking's pricing transparency, Vrbo's whole-home messaging

### 7.2 ScreensDesign для travel/housing

**Средняя применимость, узко-conversion-focused:**
- Onboarding для travel-app (если ты делаешь B2C продукт где first-time experience критичен)
- Paywall (если есть Pro/Premium tier — например Hopper Pro, Airbnb Plus)
- Не подходит если travel-app основан на transaction-fee (Airbnb-style), а не subscription

**Конкретные кейсы где ScreensDesign полезен для travel:**
- Hopper Pro paywall — изучить subscription pitch
- Airbnb Plus paywall (host upgrade) — value-prop framing
- Booking Genius onboarding — gamification of loyalty
- Skiplagged Premium — pricing positioning

### 7.3 Combined recommendation для travel/housing 10-week project

```
Week 1-2: Mobbin (Pro $35/мес × 1) + Page Flows (Quarterly $39)
   ↓ broad survey, capture 20 competitors flows

Week 3-4: SaaSFrame (Pro $14/мес × 1)
   ↓ marketing site + B2B host onboarding

Week 5-7: Optional ScreensDesign demo (если есть paywall в продукте)
   ↓ deep dive on onboarding + paywall

Week 8-10: Mostly your own design, only spot-check references

Total subscription cost: ~$88-100 за 10 weeks
```

---

## Further reading

- [ScreensDesign Home](https://screensdesign.com/) — main library, free demo button
- [Page Flows Home](https://pageflows.com/) — replacement for Screenlane
- [SoftwareSuggest — ScreensDesign Review](https://www.softwaresuggest.com/screensdesign) — third-party features overview
- [Sleek alternatives — ScreensDesign](https://sleek.design/alternatives/screensdesign) — competitor comparison
- [ScreensDesign on Peerlist](https://peerlist.io/screensdesign/project/screensdesign) — community reviews
- Книга «Subscribed» (Tien Tzuo) — для понимания почему onboarding+paywall так важны

## Cross-references

- `./mobbin_deep_dive.md` — главный конкурент, шире но не специализирован
- `./page_flows_user_journeys.md` — детально про Page Flows (replacement Screenlane)
- `./saasframe_landing_marketing.md` — для web/SaaS контекста
- `../01_foundation/ux_ui_tools_landscape_2026.md` — общая карта tools

## Changelog

- 2026-05-03 — создан. Зафиксированы важные redirect'ы: Screenlane → Page Flows, DesignVault → ScreensDesign
