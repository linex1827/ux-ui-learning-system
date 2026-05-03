# Mobbin — индустриальный default reference library (2026-05-03)

## TL;DR

Mobbin — крупнейшая платная библиотека реальных UI/UX скринов и flows из mobile + web приложений (~600K+ screens, 1150+ apps, 285K+ flows на май 2026). Industry default для UX-research, pattern benchmarking и competitive analysis. Free tier ограничен «recently added», полноценная работа начинается с Pro $14/мес annual ($168/year). Figma plugin (copy-paste) и Education-discount 50% на 2 года — два главных рычага для backend-dev'а, переходящего в дизайн.

---

## 1. Что это (overview)

**Mobbin** — singapore-based startup (founded 2018, Will Yip + Wei Jie Lim), позиционирует себя как «the world's largest UI design reference library». Не Dribbble (концепт-shots) и не Behance (мудборды) — это **снапшоты production-апплекаций**, обновляемые еженедельно командой curator'ов из реально установленных версий на iOS/Android/web.

**Use case (canonical):** дизайнер начинает feature → ищет «как это сделано в 20 лидерах рынка» → не пытается изобретать с нуля, а опирается на проверенные конвенции (Jakob's Law). Это ровно то, что Nielsen Norman Group называет **competitive UX research** (см. [`../../02_ux_research/baymard_institute_2026.md`](../02_ux_research/baymard_institute_2026.md) для методологии Baymard, которая делает это формально).

**Ключевое отличие от моральных альтернатив:**
- vs Dribbble — Mobbin показывает **реальные production states** (errors, empty states, paywalls), не художественные mockups
- vs Page Flows — статические скриншоты vs видео-записи (см. [`./page_flows_user_journeys.md`](./page_flows_user_journeys.md))
- vs Refero — human-curated vs AI-native MCP-integration (см. [`./refero_research_tool.md`](./refero_research_tool.md))
- vs Nicelydone — мультиплатформенный (mobile+web) vs SaaS-only (см. [`./nicelydone_saas_patterns.md`](./nicelydone_saas_patterns.md))

---

## 2. Scope и data (numbers)

На май 2026:

| Метрика | Значение | Примечание |
|---------|----------|------------|
| Total apps | **1150+** | iOS + Android + Web |
| Total screens | **600 000+** | fully searchable |
| Total flows | **285 000+** | curated, тагированные по UX-задачам |
| UI elements | **20 000+** | atomic-level (buttons, modals, sheets, paywalls) |
| Платформы | iOS, Android, Web | Web добавлен 2022, теперь ~30% базы |
| Update frequency | Weekly batches | Полные re-captures для Top-100 раз в 2-3 месяца |
| Apr 2026 batch | Polestar, Paramount+, AI apps | См. changelog ниже |

**Структура контента (4 entrypoint'а):**

```
Mobbin
├── Apps        ← обзор по приложению (Booking.com → 850 screens, 47 flows)
├── Screens     ← raw screen-level browsing с тегами (Search, Profile, Paywall, Settings)
├── Flows       ← end-to-end task journeys (Onboarding, Checkout, Subscription, Search→Booking)
├── UI Elements ← atomic patterns (Date pickers, Cards, Filters, Modals, Tabs)
└── Search      ← full-text + filter (Industry × Platform × Pattern × App)
```

**Travel/booking-specific scope:** Booking & Reserving flow на Mobbin — **240+ best mobile examples** (Booking.com, Vrbo, Grab, Uber, Tripadvisor, Hopper, Airbnb, Expedia, Hotels.com, Klook, Trivago и др.). Web-секция отдельно. Это критично для проекта пользователя — см. секцию 8.

---

## 3. Pricing 2026

**Источник:** [mobbin.com/pricing](https://mobbin.com/pricing) (verified май 2026), SpendHound contracts data, Mobbin Help Center.

| Tier | Цена 2026 | Что входит | Кому |
|------|-----------|------------|------|
| **Free** | $0 | Browse «recently added», limited search, **3 collections max**, no flows | Trial, casual lookup |
| **Pro (monthly)** | ~$15-18/мес | Full library, unlimited collections, hide footers, multi-screen download, app history, comments | Single designer |
| **Pro (annual)** | **$14/мес** ($168/year) | То же + 15-20% saving | Active solo designer |
| **Team** | $40/seat/мес annual ($480/seat/year) | Pro + collaboration, shared collections, annotations | Команды 3+ |
| **Enterprise** | Custom (от $2220/year per SpendHound) | Team + SSO, billing, scoped seats | 1000+ employees orgs |
| **Education** | **50% off Pro для студентов на 2 года** | Pro features, individual use only | Student/educator с school email |

**Важное на 2026:**
- SpendHound фиксирует **+91.84% YoY рост SMB pricing** и **+285% Enterprise** — Mobbin активно повышается, finance teams пушат back. Это означает: **lock-in на годовой план сейчас выгоднее**, чем выжидать.
- Promo-коды (joinsecret, coolcuration) дают 10-20% off на Pro/Team — реальные, не лохотрон.
- **3-day trial** на Pro — без credit card friction (раньше требовалось).

**Расчёт для backend-dev'а на 10 недель курса:** $14 × 3 мес = **$42**. Если активирован Education discount — $7/мес × 3 мес = **$21**. Дешевле чем одна книга по UX.

---

## 4. Когда использовать (use cases)

| Use case | Workflow в Mobbin | Output |
|----------|-------------------|--------|
| **Pattern benchmark** | Search «paywall» → filter «Subscription apps» → 50+ examples | Понимание конвенций, what's table-stakes |
| **Onboarding research** | Apps → Booking.com → Flows → «Sign up» | Step-by-step screenshot timeline |
| **Empty/error/loading states** | Search «empty state» → see 200+ patterns | Реальные production-edge cases (не Figma mockups) |
| **Component inventory** | UI Elements → «Date picker» → 80+ implementations | Сравнение platforms, design styles |
| **Competitive analysis** | Apps → 5 конкурентов → side-by-side flows | Где ты outdated, где ahead |
| **Pre-Figma exploration** | Browse → save 20-40 references → Figma plugin paste | Mood/reference board без скачивания файлов |
| **Stakeholder alignment** | Show «6 ways successful apps solve X» в meeting | Снимает «давайте сделаем как никто» |
| **Senior interview prep** | Изучить flows topcompetitors своего vertical | Structural understanding, не «красиво/некрасиво» |

**НЕ для:** illustration inspiration (это Dribbble/Behance), brand identity (это Brand New/Logoed), motion (это RiveCommunity/Lottie Files), illustration packs (это IconScout/Streamline).

---

## 5. Workflow practical (как backend-dev'у применить)

### 5.1 Daily workflow (Week 3-10 LEARNING_PATH)

```
Morning routine (15 мин):
1. Mobbin Discover → новинки за неделю (10-15 apps)
2. Mark 2-3 patterns в текущий собственный project (collection)
3. Note 1 unfamiliar pattern → research через NN/g или Baymard

Feature start (1 час):
1. Search by feature name («filtering», «map view», «date range»)
2. Open 8-12 best examples
3. Side-by-side в browser tabs → screenshot side-by-side в Figma
4. Document: что общего (convention) vs что уникально (innovation)
5. Hypothesis: какой подход для своего use case → почему

Critique prep (30 мин):
1. 3-5 references к каждому design decision
2. «Booking.com solves X через Y» = объективная аргументация
3. В критике senior спросит «почему?» — Mobbin даёт ответ в виде precedent
```

### 5.2 Figma plugin workflow

С 2024-02-08 (changelog Mobbin) интегрирован **Copy to Figma**:

1. На любом screen → кнопка **Copy to Figma** (top-right)
2. Открываешь Figma → Plugins → Mobbin → Paste
3. Получаешь **editable layered Figma frame** (не PNG flat) — auto layout, text styles, нативные shapes
4. Можно скопировать **целый flow** (15-30 screens сразу) — paste разворачивает в horizontal sequence

**Важно:** не путать с **Nudge plugin** ([figma.com/community/plugin/1407462082275100730](https://www.figma.com/community/plugin/1407462082275100730/nudge-editable-figma-designs-from-mobbin-for-top-apps)) — это **third-party** community plugin, выдающий «editable Mobbin designs», не official Mobbin product.

### 5.3 Search-power patterns (продвинутый)

Не все знают, что Mobbin search поддерживает:

```
Filters:
- Industry: Travel, Finance, Healthcare, Productivity, Social
- Platform: iOS / Android / Web (можно multi-select)
- Pattern: Onboarding, Checkout, Search, Profile, Settings, Empty State
- App: точечный фильтр по 1+ apps

Combine:
- "Industry: Travel" + "Pattern: Search results" → 320+ examples
- "Platform: iOS" + "Pattern: Date picker" → 180+ examples
- Saved searches → push notifications когда new apps в твоей нише добавляются
```

### 5.4 Collection как knowledge base

Free = 3 collections, Pro = unlimited. Рекомендуемая structure для проекта:

```
Project: Travel/Housing app
├── 01_landing_search        ← как top-апликации делают search entry
├── 02_results_filtering     ← list view, map view, filter UX
├── 03_property_detail       ← gallery, amenities, host info, booking CTA
├── 04_booking_flow          ← date selection, guest selection, payment
├── 05_post_booking          ← confirmation, trip management, edits
├── 06_paywall_subscription  ← если есть premium tier
└── 07_empty_error_states    ← critical для production-readiness
```

Каждая collection = 15-30 screens из 5-8 apps. **Это и есть ваш «mood board» для критики и портфолио.**

---

## 6. Сравнение с альтернативами

| Критерий | Mobbin | Page Flows | Refero | UX Archive | Nicelydone |
|----------|--------|------------|--------|------------|------------|
| Размер базы | **600K screens, 1150 apps** | 79K screens, 20K apps | 130K screens, 400 apps | Не указано (community-driven) | 224K SaaS screens, 500 apps |
| Платформы | iOS+Android+Web | iOS+Android+Web | iOS+Web | iOS-focus | Web SaaS only |
| Format | Static screens + flows | **Video recordings** | Static + AI-search | Static + folders | Static + drag-Figma |
| AI/MCP | — | — | **MCP-native** для Claude/Cursor | — | — |
| Pricing | $14/мес annual | $8.25/мес annual | ~$10/мес annual | $7/мес Plus | Free tier forever |
| Education | 50% × 2 года | — | 40% students | — | — |
| Figma plugin | **Yes (official)** | — | — | — | **Yes (drag-paste)** |
| Update freq | Weekly | Weekly | Weekly | Community-driven | Weekly |
| Sweet spot | **Industry standard, mobile+web** | Видео-flow (booking, checkout) | AI-augmented research | Personal pattern repos | SaaS/admin/dashboards |

**Verdict для travel/housing project:** Mobbin **обязателен** (mobile+web travel best practice baseline). Page Flows — дополнение для booking flow video understanding. Refero — если активно используете Claude Code для design generation. UX Archive и Nicelydone — secondary.

См. также master research: [`../01_foundation/ux_ui_tools_landscape_2026.md` секция 3.1](../01_foundation/ux_ui_tools_landscape_2026.md) — таблица всех L0 reference tools.

---

## 7. Limitations / red flags

### 7.1 Что Mobbin НЕ даёт

- **Контекста для решения.** Mobbin показывает «что» — не «почему». Без NN/g, Baymard или собственного пользовательского research'а это превращается в карго-культ.
- **Свежести в реальном времени.** Apps capture'ятся batches раз в 2-3 месяца. Если в Booking.com сегодня A/B-тест нового UX — на Mobbin он окажется через ~3 недели.
- **Anti-patterns маркировки.** Mobbin показывает все equally — даже плохие patterns у топ-апликаций (dark patterns в paywalls, manipulative onboarding). Backend-dev должен критически оценивать, не копировать слепо.
- **Localized/culturalcontext.** В основном US/EU/SEA apps. Russian/Chinese/Indian apps представлены слабее.

### 7.2 Pricing red flags

- **YoY price increase 91-285%** (per SpendHound). Если решил подписываться — annual сейчас, не «попозже».
- **Team plan = $40/seat/мес** = быстро дорогой для маленьких команд. Pro × 3 человека ($42/мес) часто дешевле чем Team × 3 ($120/мес), но без shared collections.
- **Enterprise — overpriced для < 100 designers.** Custom quote часто стартует от $5K/year.

### 7.3 Workflow red flags

- **«Inspiration paralysis»** — 600K screens утопят. Используй collections и search filters агрессивно. Time-box research на 30-60 мин per feature.
- **Copy-paste illusion** — Mobbin Figma plugin даёт editable frame, но **не обязательно accessible/responsive**. Это reference, не production-ready component.
- **Comment culture низкая** — public comments есть, но мало useful threads. Не рассчитывай на community insights.
- **Нет API/программного доступа.** Если хочешь automation — только Refero MCP (см. [`./refero_research_tool.md`](./refero_research_tool.md)).

### 7.4 Альтернативы если Mobbin overpriced

1. **Banani** ([banani.co/references](https://www.banani.co/references)) — free, без регистрации, 1000+ mobile screens, **отдельная Airbnb collection**.
2. **Screenlane** (теперь Page Flows) — free tier есть.
3. **Behance/Dribbble** — для visual inspiration (не production patterns).
4. **App Store / Play Store screenshots** — бесплатно, но curation = 0.

---

## 8. Travel/housing app applicability (это user's project)

Проект backend-dev'а — travel/housing app уровня Airbnb/Booking. Mobbin для этой ниши — **критический tool**, не nice-to-have.

### 8.1 Best apps для изучения (есть на Mobbin)

| App | Что брать | Specifically |
|-----|-----------|--------------|
| **Airbnb** | Property browsing, host onboarding, trust signals | Search→Map switch, host responsiveness UI, photo gallery interaction |
| **Booking.com** | Filtering, comparison, urgency UX | «X people viewed last hour», sticky price filter, deal badges |
| **Vrbo** | Vacation rental specifics | Cancellation policy display, owner/manager distinction, check-in/out flow |
| **Hopper** | Pricing intelligence | Price prediction graphs, alerts, calendar with price overlay |
| **Tripadvisor** | Reviews, ratings, social proof | Review filtering, traveller types, photo aggregation |
| **Hotels.com** | Loyalty, rewards, member pricing | Member-only deals visualization, stays counter, tier benefits |
| **Klook** | Activities/experiences booking | Time slot selection, group sizing, payment methods (multi-currency) |
| **Expedia** | Bundle (flight+hotel+car) | Bundle savings UX, multi-step booking flow, package customization |

### 8.2 Recommended Mobbin collections для проекта (10-неделя curriculum)

**Week 1-2 (visual fundamentals):** изучить **Airbnb visual hierarchy**, **Booking.com information density**.

**Week 3-4 (typography/color):** Klook + Hopper для **brand-driven travel design**.

**Week 5-6 (design systems):** Airbnb DLS (Design Language System) — публично документирован, plus Mobbin примеры.

**Week 7-8 (UX flow):** Mobbin Flows → «Booking & Reserving» 240+ examples × outline best practices.

**Week 9-10 (capstone):** свой travel/housing case study с Mobbin как evidence base («see 12 references из top apps»).

### 8.3 Критическая «насмотренность» metric

К концу 10 недель backend-dev должен быть способен ответить **без поиска**:
- Как Airbnb решает date picker? (sliding bottom sheet с inline calendar)
- Как Booking solves urgency? (timed badges, viewer counts, scarcity)
- Как Vrbo handles host vs guest accounts? (separate apps + onboarding)
- Какие 3 паттерна для price filter в travel? (slider, brackets, presets)

Это и есть «design literacy» уровня middle. Без Mobbin (или равноценной reference base) — не достигается за 10 недель.

---

## Further reading

- [Mobbin Pricing](https://mobbin.com/pricing) — official pricing page (verify monthly)
- [Mobbin Education program](https://help.mobbin.com/en/articles/693312) — 50% student discount (2 years)
- [Mobbin Changelog](https://mobbin.com/changelog) — weekly updates, new apps, feature releases
- [Mobbin — Copy to Figma plugin](https://www.figma.com/community/plugin/1332649462188834894/mobbin) — official Figma integration
- [Booking & Reserving flows on Mobbin](https://mobbin.com/explore/mobile/flows/booking-reserving) — 240+ travel examples
- [Mobbin Service Guide (CoolCuration 2026)](https://coolcuration.com/cool/services-mobbin-service-guide) — independent review
- [Mobbin vs Alternatives 2026 (CoolCuration)](https://coolcuration.com/cool/services-mobbin-vs-alternatives) — Refero/Page Flows/11FS Pulse comparison

## Cross-references

- [`./page_flows_user_journeys.md`](./page_flows_user_journeys.md) — video-recorded flows как complement к статике Mobbin
- [`./refero_research_tool.md`](./refero_research_tool.md) — AI/MCP-native альтернатива Mobbin
- [`./nicelydone_saas_patterns.md`](./nicelydone_saas_patterns.md) — для SaaS/admin specifically
- [`../01_foundation/ux_ui_tools_landscape_2026.md`](../01_foundation/ux_ui_tools_landscape_2026.md) — карта 11 слоёв инструментов, Mobbin в L0
- [`../02_ux_research/baymard_institute_2026.md`](../02_ux_research/baymard_institute_2026.md) — academic methodology vs Mobbin pattern browsing
- [`../03_ux_design/interaction_patterns.md`](../03_ux_design/interaction_patterns.md) — паттерны которые ищем через Mobbin
- [`../03_ux_design/user_flows.md`](../03_ux_design/user_flows.md) — теория flows которую Mobbin показывает на примерах

## Changelog

- 2026-05-03 — создан
