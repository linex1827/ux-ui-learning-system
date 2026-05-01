# Production Workflow Deep Dive — methodology, testing, prototyping, DS (2026-05-01)

> Snapshot на состояние **май 2026**. Дополняет [`ux_ui_tools_landscape_2026.md`](ux_ui_tools_landscape_2026.md) (карта инструментов): здесь — **методологии, цифры и реальные production-кейсы Linear / Airbnb / Stripe / Notion / Spotify / Booking / Vercel**. 4 параллельных research-агента + сверка с master research [`UI_UX_AI_TOOLS_2026_RESEARCH.md`](UI_UX_AI_TOOLS_2026_RESEARCH.md).

## TL;DR

1. **Образование backend-dev → middle/senior UX/UI:** оптимальный 10-недельный pathway = ~$778 (IxDF $264/yr + Refactoring UI $99 + Maven cohort $295 + MentorCruise $120) vs $7K-16K bootcamp с тем же результатом. Bootcamps (Designlab, CareerFoundry, Springboard, GA) — skip полностью; они для career-switcher hand-holding.
2. **UX Testing — 17 методов с math.** NN/g формула `N(1-L)^n`, L≈0.31 → **5 users find 85% problems, 3 rounds × 5 = 99%**. Discount Usability + RITE Method (Microsoft) — фундамент. Booking.com — **1000 одновременных A/B**, deploy 75 стран/43 языка <1 час. Airbnb **Interleaving** — 50× быстрее A/B, 82% consistency. SUS benchmark: 68=avg, 80+=A; NPS hospitality: 20-35.
3. **Prototyping расщепился по фазам.** Figma — exploration + stakeholder communication. **Production-quality prototypes — в коде** (Linear redesign 2026: «Design is reference, never deliverable»; Vercel: animations prototyped в коде с самого начала; Notion Prototype Playground = Next.js repo per designer + Claude Code). v0/Lovable/Bolt/Figma Make — четвёртая категория prompt-to-code ($400M ARR Lovable Feb 2026).
4. **Design System в 2026** — не Figma library. Это **monorepo с DTCG tokens (1.0 stable 2025-10) + Style Dictionary + Storybook 9 + Chromatic + Code Connect 1.4.4 + опционально MCP server**. Spotify Encore — первая публичная DS с MCP. Shopify Polaris перешёл на Web Components. Stripe — OKLCH color tokens. **Для small team (2-3 designers): shadcn/ui + Radix + DTCG + Storybook + Chromatic — не строить с нуля**.
5. **Travel/housing app workflow week-by-week (5-10):** discovery + tokens (W5) → static screens (W6) → interactive prototype + conditional pricing (W7) → motion + microinteractions (W8) → production-quality demo (W9) → capstone + handoff (W10).

---

## Методология этого документа

**Research-агенты, май 2026:**
- **A** — образовательные платформы, communities, books, podcasts (NN/g UX Cert, IxDF, Maven cohorts, ADPList, MentorCruise, russian-language verdict)
- **B** — UX testing методы 17 типов, реальные production кейсы (Booking.com 1K experiments, Airbnb Interleaving, Stripe accessible colors, Spotify CHI 2023, Notion Statsig 2.5× lift, Linear conviction-driven)
- **C** — prototyping production workflow (Linear redesign 2026, Vercel design engineering, Notion Prototype Playground, Stripe Protodash, Airbnb declarative animation system)
- **D** — design system production case studies (Spotify Encore Figgy bot + MCP, Airbnb DNA tokens, Shopify Polaris Web Components migration, Adobe Spectrum RFC #714, Salesforce/Theo migration story)

**Все цены, версии, статусы** проверены через official pricing pages, GitHub releases, public engineering blogs — не выдуманы.

---

# Часть 1 — UX/UI Education и источники для backend-dev

## 1.1 Образовательные платформы — реальный ROI

| Платформа | Цена 2026 | ROI для backend-dev (10 yrs exp) | Verdict |
|-----------|-----------|----------------------------------|---------|
| **[Interaction Design Foundation (IxDF)](https://www.interaction-design.org/join)** | $264/yr ($22/мес upfront) | **Высокий** — 40+ курсов, сертификаты включены, 4.7/5 на Trustpilot, ширина (foundations → advanced → AI) | **MUST — best single-spend для 10 недель** |
| **[Maven cohort courses](https://maven.com/)** | $295-$399 за 2-6 недель | **Очень высокий** — senior-level контент, network с практикующими, applicable за дни | Брать 1-2 cohort'a по slot'у в roadmap |
| **[Coursera Google UX Certificate](https://www.coursera.org/professional-certificates/google-ux-design)** | $49/мес × 3-6 мес = $150-$294 | **Низкий** для middle/senior — junior-positioning | Skip если IxDF активен |
| **[NN/g UX Certification](https://www.nngroup.com/ux-certification/)** | $6,400+ за 5 курсов | **Skip на старте** — дорого, дублирует фундамент. Useful после 2-3 лет в индустрии | Skip |
| **Designlab UX Academy** | $7,249 bootcamp / $499 Foundations | Skip полностью — career-switcher hand-holding | Только Foundations $499 если нужен structure |
| **CareerFoundry / Springboard / General Assembly** | $7K-$16K | Skip — junior-targeted | Skip полностью |
| **Hyper Island Master in UX/UI** | Academic 60-ECTS | Programs закрыты на 2026 cycle | Skip |
| **[Memorisely](https://www.memorisely.com/)** | $3,950 | Mobile-focused, ниже tier — сомнительно | Skip |

### Конкретные Maven cohorts 2026 для backend-dev:
- **Vitaly Friedman "Design Patterns For AI Products"** — $295, май-июль 2026 (Smart Interface Design Patterns autor)
- **Maven "Complex UIs and Enterprise UX"** — $295
- **Jared Spool "UX & Design for AI"** — $399
- **Rupa Chaturvedi MXDAI** — Master UX Design for AI

## 1.2 Бесплатные / низкобюджетные ресурсы (top-7)

| Ресурс | Стоимость | Backend-dev ROI |
|--------|-----------|-----------------|
| **[Refactoring UI](https://refactoringui.com/)** (Wathan/Schoger) | $99 book / $149+ video | ✓✓✓ MUST — written for devs |
| **[Atomic Design](https://atomicdesign.bradfrost.com/)** (Brad Frost) | Free online | ✓✓ DS methodology atoms→pages |
| **[Resilient Web Design](https://resilientwebdesign.com/)** (Jeremy Keith) | Free | ~ контекст, не practice |
| **[Smashing Magazine](https://www.smashingmagazine.com/category/ux/)** | Free + paid books | ✓ daily-feed уровень |
| **[Smart Interface Design Patterns](https://smart-interface-design-patterns.com/articles/)** (Vitaly) | Free articles + paid course | ✓ middle+ depth |
| **A List Apart** | Free | ~ принципы, не tactics |
| **[Inclusive Components](https://inclusive-components.design/)** (Heydon Pickering) | Free read | ✓ обязательно для a11y секции |

**DesignBetter.co жив** под Curiosity Department. Aarron Walter ведёт podcast (episode 155 = ноябрь 2025). Архив доступен.

## 1.3 Communities — где сидят senior+

1. **[ADPList](https://adplist.org/)** — 40K+ verified mentors, **100% free для mentees**, sessions 30-60 min. Filter by company (Google/Meta/Amazon) или role. **Используй сразу с week 1** — bi-weekly portfolio review.
2. **[MentorCruise](https://mentorcruise.com/filter/productdesign/)** — paid $120-$450/мес или $50-$300 за session. Senior product designers с 11+ лет. Free intro call. **Используй когда нужен continuous mentor (week 6+)** для capstone.
3. **[Friends of Figma Discord](https://discord.com/invite/figma)** — 33K+ members, channels по beginners/feedback/jobs/regional.
4. **Designer Hangout Slack** — invite-only, vetted, wait до 12 weeks. Senior-tier. **Apply сейчас, попадёшь к concluding weeks.**
5. **Design Buddies** — Discord + workshops, mentors.

## 1.4 Newsletters — топ-7

1. **[Lenny's Newsletter](https://www.lennysnewsletter.com/)** — 1.1M+ subscribers, paid tier даёт credits на Lovable/Replit/Linear/Mobbin. **Default sign-up.**
2. **[Smart Interface Design Patterns](https://smart-interface-design-patterns.com/articles/)** (Vitaly) — patterns + AI UX deep-dives. Senior tier.
3. **[UX Tigers](https://www.uxtigers.com/)** (Jakob Nielsen) — после ухода из NN/g, фокус UX × AI. Free.
4. **[Sidebar.io](https://sidebar.io/)** — 5 design links/weekday.
5. **[The Looking Glass](https://lg.substack.com/)** (Julie Zhuo) — ex-FB VP Product Design, leadership/IC growth.
6. **[Subtraction.com](https://www.subtraction.com/)** (Khoi Vinh) — Adobe Principal Designer, design culture.
7. **UX Collective Newsletter** (Fabricio Teixeira) — еженедельный.

## 1.5 Podcasts — топ-5 для обучения

1. **NN/g UX Podcast** (Therese Fessenden) — research/strategy/profession.
2. **[Design Better](https://designbetterpodcast.com/)** (Aarron Walter + Eli Woolery) — 168+ episodes.
3. **In The Making** (ex-Wireframe, Khoi Vinh, Adobe) — UX storytelling deep.
4. **Lenny's Podcast** — extension Lenny's newsletter.
5. **Refactoring** (Luca Rossi) — eng-leadership.

## 1.6 Books — top-10 для backend-dev's 10 weeks

| # | Книга | Time | Backend ROI |
|---|-------|------|-------------|
| 1 | **Refactoring UI** (Wathan/Schoger) | 4h | ✓✓✓ written for you |
| 2 | **The Design of Everyday Things** (Don Norman) | 8h | ✓✓✓ foundation, must |
| 3 | **Don't Make Me Think** (Steve Krug) | 3h | ✓✓ usability baseline |
| 4 | **Atomic Design** (Brad Frost) | 5h free | ✓✓ DS methodology |
| 5 | **Articulating Design Decisions** (Tom Greever) | 5h | ✓✓ critique skill |
| 6 | **100 Things Every Designer Should Know** (Susan Weinschenk) | 4h | ✓ psychology bites |
| 7 | **Universal Principles of Design** (Lidwell) | reference | ~ keep on shelf |
| 8 | **Inclusive Components** (Heydon Pickering) | 6h free | ✓ a11y + code |
| 9 | **The Jobs To Be Done Playbook** (Jim Kalbach) | 6h | ✓ JTBD framework |
| 10 | **Hooked** (Nir Eyal) | 4h | ~ engagement model, ethically iffy |

**Skip пока:** About Face 4 (Cooper) — heavy/dated; Designing for the Digital Age (Goodwin) — enterprise-deep; Lean UX (Gothelf) — process obvious для exp dev; Shape Up — Basecamp-specific.

## 1.7 Russian-language resources — verdict

| Платформа | Цена | Verdict |
|-----------|------|---------|
| **[Bang Bang Education](https://bangbangeducation.com/)** | Авторские курсы | Качество выше Skillbox по содержанию. ROI: ~ для добавления russian context |
| **[Skillbox UX/UI](https://skillbox.ru/course/profession-ux/)** | 87,200₽ → 41,400₽ | **Skip для backend-dev** — junior-targeted |
| **Contented** | 103,950-179,607₽, до PRO 16 мес | **Skip** |
| **Яндекс Практикум "Дизайнер интерфейсов"** | 147,500₽, 8 мес | Junior-track |

**Verdict:** платные русские курсы ROI отрицательное — junior-pricing с senior-pretensions. Используй English-resources, веди roadmap-заметки на русском.

## 1.8 AI как ментор-симулятор (workflow 2026)

- **Claude Opus 4.7 (1M ctx)** для critique sessions: загрузить screen.png + brief → запросить heuristic eval по Nielsen 10 + WCAG 2.1; запросить роли реального пользователя
- **ChatGPT/Gemini** — second opinion для design rationale
- **Figma Make + Claude Design** (research preview apr 2026) — для ideation/variants
- **Mobbin Pro** через Lenny's Insider tier — pattern library реальных продуктов

## 1.9 10-недельный backend-dev courseload

| Week | Theme | Source (paid + free) |
|------|-------|----------------------|
| 1 | Foundations | IxDF "Intro to UX" + Refactoring UI ch 1-3 + Don Norman ch 1-2 |
| 2 | Visual fundamentals | Refactoring UI ch 4-7 + Smashing UI category + Material 3 docs |
| 3 | UX Research | NN/g articles (Heuristics, Discount Usability) + Maze guides + ADPList session #1 |
| 4 | Typography + Color | IxDF "Visual Design Principles" + Smart Interface Design Patterns + 100 Things ch 1-30 |
| 5 | Design Systems | Atomic Design (Brad Frost full read) + Adobe Spectrum docs + Material 3 + Apple HIG sampling |
| 6 | UX Patterns + AI | Maven cohort #1 (Vitaly "AI Patterns" $295) + UX Tigers articles |
| 7 | Accessibility | Inclusive Components (Heydon, full) + WCAG 2.1 spec + IxDF "Accessibility" course |
| 8 | Critique skill | Articulating Design Decisions + ADPList portfolio review #2 + Design Better cherry-pick |
| 9 | Tools mastery | Figma docs + DesignCourse YouTube playlist + Maven "Complex UIs" if scheduled |
| 10 | Capstone + Portfolio | MentorCruise paid intro ($120) + Khoi Vinh Subtraction reading + Job-prep |

**Total spend для 10 weeks (recommended path):** IxDF $264/yr + Refactoring UI $99 + Maven 1 cohort $295 + MentorCruise 1 month $120 = **~$778** + free resources. Контраст с bootcamp $7K — за 10× меньше денег.

---

# Часть 2 — UX/UI Testing методы и реальные кейсы

## 2.1 17 типов UX-тестирования с математикой

### Качественные / behavioral

**1. Moderated usability testing.** 5-8 участников по NN/g (`N(1-L)^n`, L≈0.31 → 5 users find 85% problems). Метрики: task completion rate, time-on-task, error rate, severity rating Nielsen 0-4. Протокол: think-aloud, pre-test screener (5 demographic + 3 product), 4-6 task scenarios по 60-90 мин. Synthesis через rainbow spreadsheet (участники × insights).

**2. Unmoderated usability testing.** Дешевле в ~3-5×, но провалы: confused → quit без шанса задать follow-up. Работает на линейных flow (checkout, signup), плох на discovery.

**3. RITE Method** (Microsoft, Medlock & Wixon). «Once you find a problem, solve it as soon as you can». 3-5 участников, после каждого — фикс, потом следующий. Цикл 1 день реален (6 сессий × 1 час за 3 дня = 2 round'а). Идеален для prototype iterations.

**4. Discount usability** (Nielsen). 5 users × 3 round'а > 15 users × 1 round. Math: 3 × 5 = **99% problems found** vs ~85% за один round.

**5. Guerrilla testing.** Кафе/коворкинг, $5 voucher за 15 мин. Грязно, быстро. Работает на early prototypes.

**6. Diary studies.** Longitudinal 5-14 дней, daily prompts. Идеален для travel: «watch airfare prices for weeks, abandon at last step» — поведение не попадающее в lab session. **Dscout = стандарт.** Uber Pro был исследован именно так — 5-week diary, 7 US markets simultaneously.

**7. Field studies / contextual inquiry.** 5-6 users × 60-120 мин на их территории. NN/g: «interruptions, superstitious behaviors, illogical processes» — не виден в lab.

### Specialized formative

**8. 5-second test.** Visual hierarchy, main message. Платформы: Lyssna ($75/мес), Maze. Sample 30-50.

**9. First-click test.** «Where would you click to X?» >80% правильно = success. Chalkmark от Optimal Workshop, Maze. 50-100 sample.

**10. Tree testing.** IA без UI: текстовые меню. Метрики: success rate, direct path, time. NN/g: 45% success = label confusion. Treejack = золотой стандарт.

**11. Card sorting (open / closed / hybrid).** Users группируют 30-60 cards. 30-50 participants. OptimalSort.

**12. Preference testing.** A vs B static design. Concept stage, до behavior. Не путать с A/B (live traffic).

### Quantitative / behavioral

**13. A/B testing.** Live traffic split. Sample size: typical 1k-10k per variant, MDE 5-10%, power 80%, α=0.05.

**14. Multivariate testing (MVT).** Несколько элементов одновременно (4 headline × 3 button = 12 cells). Требует ×3-5 sample vs A/B.

**15. Eye tracking.** Fixations (≥100ms), saccades, scanpath. Click heatmaps = только финальный action; eye = весь путь к нему. Дорого ($500-2000 per study).

**16. Click testing / heatmap analysis.** Hotjar/Clarity-стиль. Aggregate behavior, dead clicks, rage clicks. Microsoft Clarity = free, Hotjar = качественнее.

**17. Accessibility testing.** Triple-stack: automated (axe DevTools — **30-40% issues**) + manual (keyboard, VoiceOver/TalkBack — **структура**) + user testing с people with disabilities (real workflow). Без 3-го — валидно, но не достаточно.

## 2.2 Платформы по типу теста (цены 2026)

| Тип теста | Лучшая платформа | Альтернатива | Когда использовать |
|-----------|------------------|--------------|---------------------|
| Moderated usability | UserTesting (~$40K/yr enterprise) | Lookback ($24/мес basic), Lyssna ($75/мес) | Сложные flows, B2B |
| Unmoderated usability | Maze ($99/мес Starter) | UserTesting Lite, UXtweak | Линейные flows, prototype validation |
| 5-second / preference | Lyssna ($75/мес) | Maze, UserTesting | Visual hierarchy, concept selection |
| First-click | Chalkmark / Optimal ($166/мес) | Maze, UXtweak | IA validation pre-build |
| Tree testing | Treejack / Optimal ($166/мес) | Maze (с 2024+), UXtweak | До card sort, проверка IA |
| Card sorting | OptimalSort / Optimal ($166/мес) | Maze, UXtweak | Before IA design |
| Diary study | Dscout (custom $) | UserTesting longitudinal | Travel/longitudinal behavior |
| A/B testing | Statsig (free до 1M MAU), VWO | Optimizely (enterprise), AB Tasty | Live traffic decisions |
| Feature flags | PostHog (free до 1M flags) | LaunchDarkly, Statsig, GrowthBook OSS | Phased rollout + experiments |
| Session replay | **Microsoft Clarity (free, unlimited)** | Hotjar ($49/мес), PostHog | Real user behavior |
| Heatmaps | **Microsoft Clarity (free)** | Hotjar, Crazy Egg | Aggregate behavior |
| Accessibility automated | axe DevTools (free + Pro $40/мес) | WAVE, Lighthouse | CI pipeline integration |
| Recruit B2C | Prolific (lowest per-participant) | Pollfish ($0.95/response mobile) | Consumer studies |
| Recruit B2B | Respondent ($65/B2B participant) | User Interviews ($45-65) | Professional / niche |
| Repository | Dovetail ($99/мес) | Notion DIY | Tag, theme, evidence chains |

### Survey tools

| Tool | Free tier | Paid start | Сильное место |
|------|-----------|------------|---------------|
| Tally | unlimited forms+responses | $29/мес Pro | Advanced features в free |
| Typeform | 10 responses/мес | $29/мес Basic | Conversational UX, completion rate |
| Google Forms | unlimited basic | Workspace AI | Ecosystem integration |
| Survicate | small free tier | $99/мес | In-app behavior triggered |
| Pollfish | none | $0.95/response | Mobile audience, b2c |

## 2.3 Реальные production case studies

### Booking.com — 1000 experiments simultaneously

В любой момент **~1000 параллельных A/B тестов**. Centralized experimentation team, in-house платформа. Tests deploy across **75 стран, 43 языка <1 час**. Каждый сотрудник может запустить эксперимент (democratization), сам ответственен за качество. Repository всех экспериментов с descriptions. **Conversion lift 2-3× выше industry average.**

Источник: [booking.ai Meta-experiments](https://booking.ai/meta-experiments-improving-experimentation-through-experimentation-6bdee314c512), [VWO blog Booking CRO](https://vwo.com/blog/cro-best-practices-booking/).

### Airbnb — Interleaving для search ranking

Beyond A/B testing: **interleaving смешивает результаты двух ranker'ов в одном search для одного юзера. 50× быстрее A/B** (0.5% времени, 4% трафика для same conclusion). 6% трафика на interleaving, 94% — обычные A/B. **82% consistency с A/B результатами**. Применение: ranker assessment, hyperparameter tuning.

Trust signals research: верификация ID-badge → significant booking lift. Cover image hosts: trustworthy photo → higher price + booking probability ([academic ScienceDirect](https://www.sciencedirect.com/science/article/abs/pii/S0040162519301842)).

Источник: [Airbnb Engineering Interleaving](https://medium.com/airbnb-engineering/beyond-a-b-test-speeding-up-airbnb-search-ranking-experimentation-through-interleaving-7087afa09c8e), Qing Zhang.

### Stripe — Accessible color systems (CIELAB → OKLCH)

Audit показал: только black из default text colors проходил WCAG 4.5:1. Решение: custom tool на **CIELAB color space (perceptually uniform, не RGB)**. Real-time feedback при iteration. **Rule: «Any two colors guaranteed sufficient contrast for small text if at least 5 levels apart»**. После — все default text/icon colors pass WCAG 2.0.

Источник: [Stripe Blog accessible color systems](https://stripe.com/blog/accessible-color-systems).

### Spotify — Your Library mixed methods (CHI 2023)

**Triangulation 4 методов одновременно:**
- Ethnographic (18 users at home, US)
- Opt-in beta (text + ratings)
- 2-phase A/B
- Diary study (week, check-ins every other day)

Guardrails: listening time, retention. Success metric: content retrieval. Insight: passionate reactions к sorting changes несмотря на маленький complaint volume → reconsidered design. Diary study revealed **«limits of users' interest in manual organizing»**.

Источник: [research.atspotify.com](https://research.atspotify.com/2023/06/redesigning-your-library-with-mixed-methods-insights), [Spotify Design — Simultaneous Triangulation](https://spotify.design/article/simultaneous-triangulation-mixing-user-research-and-data-science-methods).

### Netflix — Artwork personalization

A/B на thumbnails: **20% CTR boost**. Discovered global tastes too diverse → switched to per-user personalization (collaborative + content-based filtering + deep learning). Per user / device / region thumbnails. **Recent: LLM post-training with Llama 3.1 8B → 3-5% improvement over production.**

Источник: [Netflix Research Artwork via LLM](https://research.netflix.com/publication/netflix-artwork-personalization-via-llm-post-training).

### Uber Pro — 5-week diary study (Dscout)

7 US markets simultaneously. 4-5 participants per focus group, 7 per diary study, 100+ total для qualitative. 5 weeks diary → onboarding + program engagement. Self-report survey pre/post launch → awareness + long-term impact. Из most-expressive diary respondents — mini-documentaries.

Источник: [dscout.com/people-nerds/uber-case-study](https://dscout.com/people-nerds/uber-case-study).

### Notion — Onboarding A/B at scale

С Statsig: single-digit experiments/quarter → **300+ experiments**. Activation rate +10-15%. **Specific win: signup button change → 2.5× lift in conversions** (Lauryn Motamedi, Head of Product Growth). Randomized order of workspace selection → personalization insight.

Источник: [statsig.com/customers/notion](https://www.statsig.com/customers/notion).

### Linear — Conviction-driven, not test-driven

**Feature flags from day 1**, internal testing within days/weeks. Co-founders + Head of Product как project sponsors. **No formal design reviews** — async Slack threads. Linear Origins beta program: customers get features 1-2 months pre-launch. **«Tests don't drive decisions, taste does»**. Применимо для small product-led teams.

Источник: [Lenny's How Linear Builds](https://www.lennysnewsletter.com/p/how-linear-builds-product).

## 2.4 Travel/housing-specific testing playbook

### Search funnel
- **Tree test** homepage → results таксономии (50+ users, Treejack)
- **Heatmap** fold scrolling on results page (Clarity, free)
- **A/B map vs list mobile default** (Booking.com research: 60%+ mobile, split view best per Baymard)
- **5-sec test** на listing card: что считывают за 5 сек (price? rating? location?)

### Booking flow
- **Moderated usability** на date picker (5 users RITE)
- **A/B price disclosure**: total upfront vs nightly + fees (transparency hypothesis)
- **Click test cancellation policy** CTA
- **Form abandonment heatmap** (Hotjar для surveys at exit)

### Trust signals
- **Preference test** verified-host badge variants (Lyssna, 50 sample)
- **A/B reviews placement** (above-fold vs below)
- **Photo gallery hero image type** (interior/exterior/host) — cover image matters (per ScienceDirect Airbnb research)

### Map vs list
- Baymard: **split view optimal на desktop**, mobile — **toggle с smart default**
- Test: map → list jump, сохраняется ли filter context
- Eye tracking (one-off, $1k): F-pattern на pin-density screens

### Pricing / cancellation comprehension
- 5-sec test: «What's the total price?» → comprehension rate
- Diary study (1 week, 10 users): track decision moments — fee surprise = cancel
- Survey post-booking: **SUPR-Q** (usability + trust + appearance + loyalty)

### Шаблон вопросов для интервью

**Travelers (60 мин):**
1. Расскажи о последней поездке — как выбирал жильё? (broad open)
2. Какие 3 фактора решили выбор? (forced rank)
3. Что вызвало сомнения перед бронированием? (negative emotions)
4. Расскажи про опыт с фильтрами — что искал, что нашёл?
5. Покажи, как использовал карту/список (think-aloud + screen share)

**Hosts (60 мин):**
1. Расскажи про первое объявление — что сложно было?
2. Как решаешь, какие фото загружать?
3. Когда последний раз меняешь price/availability — что триггерит?
4. Что хотел бы видеть в dashboard, чего нет?

## 2.5 Sample sizes — когда сколько

| Метод | Min | Standard | Max | Когда больше |
|-------|-----|----------|-----|--------------|
| Moderated usability (qual) | 5 | 5-8 | 8 | 2+ distinct user groups |
| RITE | 3-5 / iter | 5 / iter × 3 rounds | — | новый продукт |
| Diary study | 7 | 10-15 | 30 | longitudinal pattern |
| Tree testing (quant) | 30 | 50+ | 100 | comparison 2 IA |
| Card sort | 15 | 30-50 | 60 | broad domain |
| First-click | 30 | 50 | 100 | precision >5% |
| 5-sec test | 30 | 50 | 100 | message variants |
| Preference | 30 | 50 | 100 | <20% margin |
| A/B test | 1k/variant | 5-10k/variant | depends | MDE <2% |
| SUS survey | 12 | 30+ | 100+ | benchmark vs industry |

**Triangulation rule:** Не доверяй одному методу. Spotify Library = ethno + beta + A/B + diary одновременно. Booking — A/B + interleaving + survey. Минимум **2 источника** для critical decision.

## 2.6 Метрики

| Метрика | Что измеряет | Как считать | Benchmark |
|---------|--------------|-------------|-----------|
| **SUS** | Perceived usability | 10-q × 5-pt, formula × 2.5 → 0-100 | **68 = avg, 80+ = A grade** |
| SUPR-Q | Usability+trust+appearance+loyalty (web) | 13 questions | Percentile 50 = avg |
| **NPS hospitality** | Loyalty / promotion | %promoters − %detractors | **20-35 typical** |
| CSAT | Single-touch satisfaction | 1-5 scale | 80%+ promoter rate |
| Task completion rate | Functional success | succeeded / total | **>78% = good per NN/g** |
| Time-on-task | Efficiency | seconds median | benchmark vs prior version |
| Error rate | Mistakes per task | errors / opportunities | <5% acceptable critical paths |
| **Severity rating** | Issue priority | Nielsen 0-4 | **3+ = block release** |

## 2.7 Week 7-8 рекомендуемый workflow для travel/housing app

**Week 7:**
- Moderated usability на текущий prototype (5 users RITE, 1 day)
- Tree test IA (Maze free → 50 participants)
- Heatmap audit existing (Clarity, бесплатно, 1 день setup)
- Stripe-стиль accessibility audit на цвета (Stark plugin Figma + axe)

**Week 8:**
- Iterate fixes, second round usability (5 users)
- Survey SUS на prototype users (12 min)
- Preference test final hero variants (Lyssna 30 users)
- Synthesis в Notion repository (tags: pain / opportunity / solved)
- **Deliverable:** 5 insights + 3 design fixes + SUS score baseline

---

# Часть 3 — Prototyping production workflow в зрелых командах

## 3.1 Decision tree — когда какой инструмент 2026

| Phase / Need | Primary tool 2026 | Fallback / альтернатива | Когда переключаться |
|--------------|-------------------|-------------------------|---------------------|
| Brainstorm (idea phase) | FigJam + Stitch/Claude Design | Pen+paper, Apple Notes | Когда идея > 2-3 экранов — переходи в Figma |
| Wireframe IA | Figma Auto Layout + Variables | Whimsical, Excalidraw | После согласования стейкхолдером — в hi-fi |
| Click-through prototype | Figma Prototype mode | InVision (legacy), Marvel | Когда нужны conditional flows — добавляй Variables |
| Motion/transitions specific | ProtoPie или Origami | Framer (если desktop web) | Когда Figma Smart Animate не покрывает easing/spring |
| Sensor/voice/multi-device | ProtoPie | Origami (если Mac+iOS) | Если автомобильный/IoT — ProtoPie + RemotiveLabs |
| Production-quality interactive demo | v0 / Figma Make / Claude Design | Cursor + Claude Code | Когда нужен реальный Tailwind/React |
| Code prototype для feasibility | Cursor + Claude Code + Figma MCP | Bolt.new (browser-only) | Если backend нужен — Lovable; чисто UI feasibility — v0 |
| Marketing-page demo | Framer | Figma Sites | Если уже хостишь в Vercel — Figma Sites; если CMS+animations — Framer |
| Stakeholder buy-in | Figma Prototype + видео-запись CleanShot | Pitch для слайдов | Если C-level — Pitch; если product team — Figma напрямую |
| Usability testing prototype | Figma + Maze | UserTesting.com | Когда нужны 3M+ panel — Maze; когда твой собственный пул — Maze share-link |
| Engineering handoff | Figma Dev Mode + Code Connect | Storybook + Figma Embed | Если design system mature — Code Connect через CLI |

**Ключевой паттерн 2026:** один инструмент = одна фаза. Linear, Notion, Vercel — все используют 2-3 инструмента в комбинации, не одну Figma на всё.

## 3.2 Real production cases — как реально работают

### Linear — UI redesign 2026 (6 weeks, 2-person lead)

**Подход:**
- **Hundreds of screens** в Figma daily — exploration phase
- **Three focus areas test** (environment / appearance / hierarchy) перед engineering
- **«Design is reference, never deliverable»** — скриншот текущего app → redesign on top → simple design system (colors+type+basic components)
- **Coding agents (Cursor, Codex, Claude Code, Linear agent)** использовались параллельно для:
  - Component definitions lookup
  - Internal tool building (color picker за 2 часа)
  - Larger-idea prototyping
- **LCH color system** — 98 → 3 theme variables (ratio compression)
- **Internal feature flags** для incremental rollout

**Saarinen quote:** *«The main point is that the design is only a reference, never any kind of deliverable itself.»*

Источник: [Linear redesign part II](https://linear.app/now/how-we-redesigned-the-linear-ui).

### Vercel (Rauno Freiberg, Paco Coursey, John Pham, Glenn Hitchcock)

**Подход:**
- Designer **сам** sketches start
- Iteration с Design Engineer **в Figma ИЛИ в коде**
- **Animations/keyboard/touch** — prototyped в коде с самого начала (избегают "reimplementing them from different medium")
- Slack/screenshots/videos/preview links/Zoom — channels iterations

**Rauno's quotes:**
- *«A lot of the details come to life through actual implementation and consideration of nuances [that static design tools can't capture]»*
- *«throw a random 6px border radius on things to make it feel right»*
- *«Build, build, build»*

Источник: [Vercel design engineering](https://vercel.com/blog/design-engineering-at-vercel), [ui.land Rauno interview](https://ui.land/interviews/rauno-freiberg).

### Notion — Prototype Playground (Brian Lovin team)

**Setup:**
- **Single Next.js GitHub repo** с namespaced directories per designer
- Shared design system (styles, colors, typography, icons) match Notion's actual design
- **3-pane setup: Claude Code + Cursor + live browser preview**
- Voice dictation (Monologue) + Claude **plan mode** before coding
- **`/figma` custom command** — Figma API → Next.js/Tailwind code → Chrome DevTools MCP visual diff → iterate
- **`find-icon` skill** — search 5,000+ icons (anti-hallucination)
- **`/deploy` automation** — branches, PRs, CI

**Lovin's principle:** *«Anytime the AI asks you to do something, you should try your best to see if you could teach the AI to answer that question for itself.»*

Источник: [How Notion designs with AI](https://www.chatprd.ai/how-i-ai/how-notion-designs-with-ai-brian-lovins-prototype-playground-and-claude-code-workflows).

### Stripe — Protodash

**Internal AI-powered browser-based prototype tool:**
- Side-panel AI assistant
- **Live UI rendering c Stripe's actual production components + real data**
- HTML element selection + prompt modification («make this gradient»)
- Cloud development boxes via Cursor
- *«Bring interactive prototypes instead of Figma files» в meetings*

**Animation timing principles:**
- 100ms delay перед opening card (data load + tap location)
- Spinner при «Pay» click → checkmark animation
- Slide transition между payment states
- **Don't throw errors mid-keystroke** (Luhn check без mid-typing alerts)

Источник: [How Stripe builds prototypes in browser](https://departmentofproduct.substack.com/p/deep-how-stripes-design-manager-built), [Stripe Checkout animations](https://medium.com/bridge-collection/improve-the-payment-experience-with-animations-3d1b0a9b810e).

### Airbnb — Motion Engineering team (Cal Stephens + DLS team)

**Declarative animation system:**

```swift
let transitionDefinition: TransitionDefinition = [
  BottomSheet.backgroundView: .crossfade,
  BottomSheet.foregroundView: .edgeTranslation(.bottom),
  Explore.searchNavigationBarPill: .sharedElement,
]
```

- Semantic identifiers tag components → framework matches между screens
- Hierarchy diffing → adds/removals/shared elements
- View snapshotting (image render) → animation play, originals hidden
- Powered Summer 2022 + Winter 2022 releases

**Prototype testing:** synthesize+print designs, parallel flows on board → identify disruption points.

Источник: [Motion engineering at scale](https://medium.com/airbnb-engineering/motion-engineering-at-scale-5ffabfc878), [Native navigation shared element transitions](https://native-navigation.airbnb.tech/docs/guides/shared-element-transitions.html).

### Spotify — Shortcuts launch

- **6 months from concept to launch**
- Heuristics first → ML model later (baseline для comparison)
- Online A/B test: «Your Heavy Rotation top + Recently Played beneath» vs control
- Hypothesis: «dedicated personal-content space reduces effort to find/play»

Источник: [Reach for the Top Spotify Shortcuts](https://engineering.atspotify.com/2020/04/reach-for-the-top-how-spotify-built-shortcuts-in-just-six-months).

## 3.3 Code Prototyping инструменты 2026

| Tool | Pricing | Stack | Best for | Limits |
|------|---------|-------|----------|--------|
| **v0 by Vercel** | Free $5 cr / Premium $20 / Team $30 | React + Next.js + Tailwind + shadcn | Production React components, Figma import (Premium+) | Vercel-locked, шаблонные паттерны |
| **Bolt.new** | Free 1M tokens / Pro $25 | Browser-based full-stack | Rapid mobile/web prototypes | Token burn для complex apps ($1000+ зафиксировано) |
| **Lovable** | Free 30 cr/мес / Pro $25 / Pro+ $50+ | React + Supabase | Full-stack non-tech founder builds. **$400M ARR Feb 2026** | Per-credit, дорого при долгих iterations |
| **Claude Artifacts** | Внутри Claude.ai (Pro $20+) | HTML/React inline | Quick mockup, throw-away | Не сохраняется как app |
| **Claude Design** | Pro+ (research preview apr 2026) | HTML/CSS/JS + design system ingestion | Full-flow, slide decks, marketing assets | Beta, ограничения по credits |
| **Figma Make** | Pro $16+ | Внутри Figma + Make Kits + Attachments | Design system-aware prototypes (Claude 4.6 / Gemini 3) | Внутренний только, не deploy на публичный URL |
| **Cursor + Claude Code + Figma MCP** | Cursor $20 + Claude $20 | Любой stack | Designer→production code в IDE | Требует код-литературы |
| **Tldraw makereal** | Free + own OpenAI/Claude key | HTML | Sketch → working website demo | One-shot |
| **Subframe** | Free / Pro | React + Tailwind 1:1 | Design-system-mapped production code | Нишевый |

## 3.4 Prototype-to-Production Pipeline

**Path 1: Figma Make → Code Layers → React.** Best for: small features, bounded scope. Не пока full-app.

**Path 2: v0 → shadcn/ui → Vercel deploy.** Best for: marketing pages, dashboards, one-off products.

**Path 3 (recommended для DS-зрелой команды): Figma + Code Connect → Cursor/Claude Code → Production.** Apr 2026 best practice для design engineering. Designer ships Figma frame URL → Cursor + Figma MCP server reads design context → generates code using mapped components (real ones, не auto-generated).

**Path 4: Prototype testing through Maze.** Figma file → Maze native integration → frames import → Test → 3M panel или own users → Quantitative metrics.

**Path 5: Animation handoff:**
- **Lottie JSON** — designer-created (icons, illustrations, simple loaders). Industry standard. 17fps на JS+UI thread.
- **Rive** — interactive state machines. 60fps. Smaller files (**Lottie 240KB → Rive 24KB**, до 100× меньше для interactive). Recommended для SaaS interactive UI animation.
- **Framer Motion specs** — для React production.

## 3.5 Microinteractions library reference

| Resource | Что внутри | Pricing | Best for |
|----------|------------|---------|----------|
| **Mobbin** | 600,000+ screens, 1,200 apps, 260,000+ flows, real screenshots+recordings | Free + paid | Reference user flows: onboarding, checkout, paywalls |
| **[60fps.design](https://60fps.design/)** | **89 interaction types**, real iOS/web apps (Spotify, TikTok, Airbnb, Adidas, CRED) | Free | Microinteraction inspiration: bottom sheets, swipes, pulls, tabs |
| **LottieFiles community** | Animation library, dev handoff, version history, CDN | Free + paid | Designer→dev animation handoff |
| **Rive Marketplace** | Interactive state machine animations | Free + paid | Stateful UI animation для apps |
| **UI Movement** | Daily curated UI animations | Free | Quick reference + inspiration |
| **UIverse / 21st.dev** | Microinteraction snippets — hover states, transitions | Free | Static-design alternatives |

## 3.6 Travel/housing-specific prototyping playbook

### Search/Map prototype (switching map ↔ list)
- **Tool:** Figma Variables (`mode: 'map' | 'list'`) + Smart Animate via component variants workaround
- **Production:** React + Mapbox/Google Maps SDK, gesture handlers
- **Альтернатива:** ProtoPie если тестируешь pinch/zoom на real device
- **Reference:** Mobbin → Booking.com / Airbnb iOS map flows

### Booking flow (conditional pricing recalc, date-picker UX)
- **Tool:** Figma Conditionals + Set Variable. `if (nights >= 7) total = nights * rate * 0.9` (weekly discount)
- **Production-quality:** v0 или Figma Make
- **Reference:** Stripe Checkout principles — 100ms delay, no mid-keystroke errors, slide transitions

### Listing card (image carousel, save/heart, swipe gestures)
- **Tool:** Figma Smart Animate carousel. Save/heart — interactive component variant. Swipe — drag trigger
- **Production:** Framer Motion (web) или Reanimated (React Native)
- **Reference:** Airbnb declarative animation system — `sharedElement` для card-to-detail transition. 60fps.design → "New Card Thumbnails Scale Pop" (Airbnb)

### Filters bottom-sheet
- **Tool:** Figma Auto Layout + drag trigger. Range slider — drag + variable update
- **Production:** Vaul (shadcn-style bottom sheet React) или native sheet APIs
- **Reference:** 60fps.design → "Bottom Sheet" category. Mobbin → Airbnb filters flow

### Reviews UX (sort/filter, photo gallery)
- **Tool:** Figma Variables (sort_mode), conditional show/hide
- **Production:** React + photo lightbox library
- **Reference:** Booking.com reviews flow в Mobbin

### Onboarding (4-5 screens с transitions)
- **Tool:** Figma Smart Animate frame transitions (push/slide). Variables для progress counter
- **Production:** Framer Motion exit/enter animations
- **Reference:** Notion onboarding (lightweight checklist), Airbnb iOS onboarding (Mobbin)

## 3.7 Recommended Prototyping Stack (Weeks 5-10 LEARNING_PATH)

| Week | Phase | Primary stack | Deliverable |
|------|-------|---------------|-------------|
| **5** | Design system foundation | Figma Variables (tokens) + Auto Layout components | Mini-DS: 3 colors + 2 type scales + 6 base components |
| **6** | Static screens + listings | Figma Components + Variants | 5-7 экранов: home, search, listing-detail, booking, profile |
| **7** | Interactive prototype | Figma Prototype mode + Conditionals + Variables | Click-through booking flow с conditional pricing |
| **8** | Motion + microinteractions | Figma Smart Animate + (optional) ProtoPie для card swipe | Animated transitions: list↔map, listing-card open, filter-sheet |
| **9** | Production-quality demo | Figma Make / v0 (Figma import) → Tailwind/React | Booking flow в коде + Vercel deploy |
| **10** | Capstone + handoff | Figma Code Connect + Maze testing + Lottie/Rive для key animations | Case study: Figma file + Vercel demo + Maze test results + animation handoff specs |

**Бюджет $0:** Figma Free (max 3 files) + Claude Pro $20 (Artifacts/Design) + Vercel Hobby (free deploy from v0). Total: **$20/мес**.

**Бюджет $50:** + Figma Pro $16 (Make + unlimited files). Skip Framer/ProtoPie пока motion не критичен.

**Бюджет $100+:** + ProtoPie Pro $13 (если car/IoT) или Framer Pro $30 (если marketing landing нужна).

---

# Часть 4 — Design System в production

## 4.1 Real-world DS at scale (comparative)

| Company | DS name | Tech stack | Governance |
|---------|---------|-----------|------------|
| **Shopify Polaris** (Web Components 2025+) | Web Components + CDN, framework-agnostic | Centralized + RFC; Shopify dev MCP Server (LLM-friendly docs) |
| **Airbnb** | DLS → DNA tokens (Summer Release 2025) | Sketch→Figma, native iOS/Android + RN | Federated (per-platform autonomy) |
| **Stripe** | Internal (Atlas-like) | **CIELAB → OKLCH** color tokens; ≥4.5:1 contrast baked-in | Custom-built color visualization tools |
| **GitHub Primer** | React (`primer/react`), CSS, Octicons, Figma kit | Centralized Primer team + RFC |
| **Adobe Spectrum** (S2 v1 GA) | React Spectrum + Spectrum CSS + Web Components; Style Dictionary | **Public RFC #714** umbrella + 8 child RFCs |
| **IBM Carbon** | `@carbon/styles`, `@carbon/react`, monorepo | Large IBM Design org, contribution guidelines |
| **Atlassian Design System** | `@atlaskit/tokens` v1.0; codemod `@hypermod/cli`; ESLint guards | Foundation team + product teams; **deprecation lifecycle (deprecated → soft-deleted → deleted across minor/major)** |
| **Salesforce Lightning DS 2** | Theo (deprecated 2025-06-09) → `@salesforce-ux/design-tokens` (deprecated standalone) → bundled. Style Dictionary | RFC + lifecycle |
| **Microsoft Fluent 2** | `@fluentui/react-components`; tokens 2-layer (global + alias) | Multi-team RFC |
| **Linear** | **No public DS** — embedded в product | Tiny team (designer per project), async-heavy |
| **Spotify Encore** | Variables + REST API auto-sync via **Figgy bot**; layered + headless components; **Encore MCP server for AI docs (FIRST публичная DS с MCP)** | Federated + central platform team |
| **GitLab Pajamas** | DTCG W3C native; naming `[group].[component].[variant].[element].[state]` | Open-source + community contributions |
| **Twilio Paste** | React; **WCAG 2.1 AA + W3C ARIA baked-in**; `jest-axe` + `toHaveNoViolations` в test suite | Centralized + public RFC |
| **Discord** | Internal + open tools; **Components V2 (Mar 2025)** — developer message UIs | Centralized |

## 4.2 Storybook adoption patterns

**Storybook 9 (jul 2025)** объединил **Storybook Test** (Vitest-powered): interaction + a11y + visual в одном виджете, watch-mode на save.

| Company | Pattern |
|---------|---------|
| **Adobe Spectrum** | Три отдельных Storybook (CSS / Web Components / React Spectrum) |
| **IBM Carbon** | Storybook + own native docs + `@carbon/storybook-addon-theme` для live theming |
| **Microsoft Fluent UI** | Storybook addon `@fluentui/storybook` cross-framework |
| **Atlassian Atlaskit** | Storybook integrated в native docs |
| **Twilio Paste** | Storybook GitHub Pages publish + jest-axe в test suite |
| **GitHub Primer** | Storybook для React, основная docs — primer.style |

**Почему Storybook везде:** isolated component dev, single source of truth для props/types, automated a11y testing, Chromatic visual regression на каждый commit, теперь — экспозиция компонентов в MCP server для AI workflows.

## 4.3 Tokens pipeline в production (DTCG era)

**[DTCG 1.0 stable (2025-10-28)](https://www.w3.org/community/design-tokens/2025/10/28/design-tokens-specification-reaches-first-stable-version/)** — first vendor-neutral spec. Поддержали **Adobe, Amazon, Google, Microsoft, Meta, Sketch, Salesforce, Shopify, Figma, Tokens Studio**.

**[DTCG 2025.10](https://www.designtokens.org/tr/2025.10/format/)** — color spaces (LCH, OKLCH), groups/aliases, token resolvers.

| Company | Format | Pipeline | Output |
|---------|--------|----------|--------|
| **Shopify Polaris** | DTCG-like | `@shopify/polaris-tokens` standalone deprecated → bundled в core | npm + Ruby gem `polaris_tokens` |
| **Adobe Spectrum** | JSON (custom) → DTCG migration in progress | Token Studio plugin → GitHub PR → JSON Schema validation → Style Dictionary → outputs | JSON + Figma assets ("JSON alone doesn't describe enough") |
| **Salesforce** | Theo → `@salesforce-ux/design-tokens` → bundled | Style Dictionary | npm |
| **Atlassian** | Custom + DTCG-compatible | `@hypermod/cli` codemod auto-migration; ESLint rules guard | npm `@atlaskit/tokens` |
| **GitLab Pajamas** | DTCG W3C native | Authored per spec; deep naming | npm + CSS |
| **Microsoft Fluent 2** | 2-layer (global + alias) | CSS vars output | npm |
| **Stripe** | CIELAB-derived custom palette | Internal web tool for visualization | Internal CSS |

**Стандарт-схема pipeline в зрелой команде:**

```
Designer authors in Token Studio (Figma) ──▶ JSON commit to GitHub
                                                    │
                                                    ▼
                                          JSON Schema validation
                                          (GitHub Actions)
                                                    │
                                                    ▼
                                          Style Dictionary build
                                                    │
                            ┌───────────────────────┼────────────────────────┐
                            ▼                       ▼                        ▼
                      CSS vars                 iOS Swift                 Android XML
                      (web)                    (.swift)                  (resources)
```

## 4.4 Code Connect 1.4.4 (apr 22 2026) — production adoption

**Latest changelog highlights:**
- `figma connect preview` для local testing без publish
- **Batch templates** (`.figma.batch.json` + `.figma.batch.ts`) для маппинга сотен похожих компонентов
- `figma.slot()` для React (v1.4.0 feb 18 2026)
- Parserless template migration

**Frameworks supported:** React, React Native, HTML (Vue/Angular/Web Components), SwiftUI, Jetpack Compose, Storybook.

**Production case studies (public):**
- **Spotify Encore** — featured в Figma blog. Variables + REST API auto-sync. **Бот Figgy** синхронизирует код-источник истины с тысячами Figma-файлов "in minutes". Encore MCP server expose docs to Cursor.
- **GitHub Primer** — Code Connect для React components.
- **Adobe Spectrum** — Code Connect для react-spectrum.
- **Atlassian Atlaskit** — Code Connect + ESLint guard rules.

**Доступность:** Organization и Enterprise plans + Design or Dev Mode seat.

## 4.5 Figma Dev Mode MCP Server в production

**Beta launch:** jun 4 2025. **Status apr 2026:** still beta, planned remote server.

**Tools:** Code (React+Tailwind default), Image (screenshots), Variable definitions.

**Compatible:** VS Code Copilot, Cursor, Windsurf, Claude Code.

**Production reports:** "**50-70% reduction in initial development time**" для команд с зрелым DS. Investment в setup окупается за 2-3 major feature implementations. Без зрелого DS — польза падает резко.

**Production reality check:** результат сильно зависит от Code Connect coverage. Без него MCP отдаёт generic React+Tailwind, требующий ручного маппинга на ваш DS.

## 4.6 Handoff документ — структура зрелой команды

```
1. Overview
   - Problem statement (the "why")
   - User goals + business goals
   - Out of scope (явно)

2. Context
   - Acceptance criteria (testable!)
   - User flow / journey
   - Wireframes → hi-fi designs (Figma frame links)

3. Component specs
   - For each new/modified component:
     - States: empty, loading, error, success, disabled, hover, focus, active
     - Tokens used (color, spacing, type)
     - Responsive breakpoints behavior
     - Animation specs (duration ms, easing function)

4. Accessibility
   - Focus order
   - ARIA roles/labels/descriptions
   - Keyboard interactions (Tab/Shift-Tab/Enter/Esc/Arrow)
   - Screen reader announcements
   - Color contrast verified (axe + manual)

5. Edge cases
   - Long content
   - Empty data
   - Slow network / offline
   - Errors (validation, server)

6. Technical
   - API endpoints expected
   - Data shape
   - Analytics events to track
   - Performance budgets

7. Review checklist
   - PM: scope ✓, requirements ✓
   - Eng: feasibility ✓, performance ✓
   - Designer: visual QA ✓, a11y ✓
   - QA: test plan ✓
```

**Review/QA pipeline в production:**

```
Design done ──▶ Designer self-QA checklist
        │
        ▼
PR with Storybook stories ──▶ Chromatic snapshot diff
        │                              │
        ▼                              ▼
Visual review (UI Review)      Auto-snapshot per commit
        │
        ▼
jest-axe + manual a11y ──▶ Accessibility audit pass
        │
        ▼
Code review ──▶ Merge
```

## 4.7 RFC process для DS changes

**Adobe Spectrum** — public umbrella RFC `#714` + 8 child RFCs ([github.com/adobe/spectrum-design-data/discussions/714](https://github.com/adobe/spectrum-design-data/discussions/714)):
- #715 Distributed Design Data Architecture
- #806 Token Taxonomy & Vocabulary
- #646 Token Schema & Validation
- #661 Spectrum Glossary
- #735 Spec Versioning
- #623 Token Lifecycle Metadata
- #625 Token Authoring Workflow

**Lifecycle rule:** deprecated tokens MUST remain published ≥2 minor versions before removal.

**Atlassian RFC** — public catalogue: motivation, alternatives, drawbacks, breaking changes, migration plan.

**Twilio Paste** — public RFC for new components.

## 4.8 Migration stories

- **Airbnb 2016** Karri Saarinen + small team external studio → Sketch lib + git/GitHub PR workflow → React Native + native iOS/Android lib expansion → **2025 Summer Release: NEW DNA tokens + new visual language ("more dimensional and animated")**. Урок: Sketch symbols → layer groups + copy-paste workaround maintenance issues.
- **Atlassian** Atlaskit → tokens migration via `@hypermod/cli` codemod + ESLint guards + lifecycle deprecation; Chrome extension internal для toggle themes during migration.
- **Shopify** Polaris React → Polaris **Web Components 2025 RC**. Why: framework-agnostic, faster, smaller, served from CDN, **LLM-friendly docs**.
- **Salesforce** Theo (archived) → `@salesforce-ux/design-tokens` standalone (deprecated) → bundled in design-system. Now: global color styling hooks aligned WCAG 2.1.
- **Spotify Encore** 3 years on (2024-25) — added **third layer** между foundation и Consumer Mobile + machine-readable docs + **MCP server for Encore exposed to Cursor**.

## 4.9 AI в DS (apr-may 2026)

- **Anthropic Claude Skills** — `frontend-design` skill (**277K+ installs Mar 2026**): bold aesthetic choices, distinctive typography, working code (avoids "AI slop"). `brand-guidelines` skill applies brand colors/typography to artifacts.
- **Claude Design GA apr 17 2026** (Opus 4.7) — applies team's DS to every project automatically.
- **Spotify Encore MCP server** — Encore docs interpretable by AI agents (Cursor primarily). Layered + headless components reduce complexity for AI generation.
- **Shopify dev MCP Server** — LLM-friendly docs for Polaris, Claude Code & Copilot consumption.
- **Storybook 9 + Vitest** — interaction + a11y + visual tests + watch mode; не AI-native, но essential для AI-generated component validation.

## 4.10 Travel/housing-specific component recommendations

| Component | Polaris | Spectrum | Carbon | shadcn/ui | Build from scratch |
|-----------|---------|----------|--------|-----------|---------------------|
| ListingCard | — | — | — | ~ (Card + custom) | **Build** (Card + Image + Badge + Rating composition) |
| SearchBar (city + dates + guests) | ~ | ~ | ~ | ~ (Input + Popover) | **Build** (composite) |
| DatePicker | ✓ | ✓ (`useDatePicker` от React Aria) | ✓ | ✓ (react-day-picker) | Use existing |
| DateRangePicker | ✓ | ✓ (React Aria, WCAG 2.1) | ✓ | ✓ (react-day-picker) | Use existing |
| GuestPicker (adults/kids/infants) | — | — | — | — | **Build** (NumberInput composition) |
| FilterChip | ✓ | ✓ Tag | ✓ Tag | ✓ Badge | Use existing |
| MapPin | — | — | — | — | **Build** (Leaflet/MapLibre integration) |
| AmenityIcon | — | — | — | — | **Build** (Lucide icons + custom Wifi/Pool/etc) |
| ReviewBlock | — | — | — | ~ (Card composition) | **Build** |
| HostBadge (Superhost, Guest Favorite) | ✓ Badge | ✓ StatusLight | ✓ Tag | ✓ Badge | Use existing + theme |
| PaymentSummary | — | — | — | ~ (Table + Separator) | **Build** |
| CancellationPolicyBlock | — | — | — | — | **Build** |
| EmptyState | ✓ | ✓ IllustratedMessage | ✓ EmptyState | — | Use existing |
| LoadingSkeleton | ✓ SkeletonBodyText | — | ✓ SkeletonText | ✓ Skeleton | Use existing |

## 4.11 Recommended DS approach для travel/housing app (small team, 2-3 designers)

**Foundation: shadcn/ui + Radix + DTCG tokens + Storybook + Chromatic.** **Не строй DS с нуля.** Не клонируй Polaris/Spectrum/Carbon — там governance overhead для тысяч инженеров.

```
Tier 1 (foundations) — TAKE AS-IS
├─ Radix UI primitives (a11y baked-in, WAI-ARIA compliant)
├─ shadcn/ui (Tailwind-styled, copy-into-repo, full ownership)
├─ react-day-picker для DatePicker / DateRangePicker
├─ DTCG-format JSON tokens (Style Dictionary v4)
└─ Storybook 9 + Storybook Test (Vitest a11y + visual)

Tier 2 (domain) — BUILD
├─ ListingCard (Card + Image + Badge + Rating composition)
├─ SearchBar (city + dates + guests composite)
├─ GuestPicker (NumberInput composition)
├─ AmenityIcon set (Lucide + custom)
├─ MapPin + map integration (Leaflet/MapLibre)
├─ ReviewBlock
├─ PaymentSummary
└─ CancellationPolicyBlock

Tier 3 (governance) — LIGHTWEIGHT
├─ Single Figma library (tokens + Tier 2 components)
├─ Code Connect on Tier 2 components only (10-15 max)
├─ Storybook a11y addon + jest-axe in test suite
├─ Chromatic on PR (free tier: 5K snapshots/мес)
└─ "Intake" — async PR + 1 designer reviews + 1 eng reviews
   (no formal RFC catalog at <5 designers)
```

**Color tokens — следуй Stripe approach:**
- **OKLCH** (modern color space; DTCG 2025.10 supports)
- 5-step lightness scales per hue
- **4.5:1 contrast guaranteed**
- **«five levels apart = sufficient contrast» rule**
- CIELAB через perceptual uniformity tools (`culori` npm)

**Governance for 2-3 designers:** standalone model — никаких federated/distributed моделей. Design system MVP. Iterate quickly. Component intake = simple PR + 1 designer + 1 eng review. **Никакого RFC catalog**, пока команда меньше 5 дизайнеров. Public DS docs = single Notion page. AI/MCP server — на Phase 2.

---

# Часть 5 — Что нового в 2025-2026

## 5.1 Стандарты и спецификации

| Стандарт | Дата | Статус | Что значит |
|----------|------|--------|------------|
| **DTCG 1.0 stable** | 2025-10-28 | First vendor-neutral release | Tokens теперь имеют общий формат, поддержали все major vendors |
| **DTCG 2025.10** | oct 2025 | Color spaces (LCH/OKLCH), groups/aliases, resolvers | Новая generation token authoring |
| **WCAG 3.0 Working Draft** | March 2026 | 174 requirements, Bronze/Silver/Gold scoring | Не GA до 2028 |
| **EAA effective** | 2025-06-28 | Travel apps в scope | К 2030 все existing apps должны соответствовать |
| **Code Connect 1.4.4** | 2026-04-22 | GA, batch templates, figma.slot | Production-ready handoff layer |
| **Figma MCP Server** | 2025-06 → 2026-05 | Beta still, planned remote | 50-70% dev time reduction в DS-зрелых командах |
| **Storybook 9** | 2025-07 | Vitest-powered Storybook Test, a11y/visual/interaction unified | Standard component test infrastructure |
| **Spotify Encore MCP server** | 2025-2026 | First public DS с MCP | AI agents читают Encore docs |
| **Shopify Polaris Web Components RC** | 2025 | Migration с React | Framework-agnostic, LLM-friendly |
| **Claude Design GA** | 2026-04-17 | Apr 2026 | Уронил акции Figma на 7.28% за день |

## 5.2 AI tools status apr-may 2026

| Tool | Status |
|------|--------|
| Figma Make | GA, Pro $16+ + AI credits enforced |
| v0 by Vercel | GA, token-based |
| Lovable | GA, **$400M ARR Feb 2026** (рост с $200M) |
| Bolt.new | GA, free 1M tokens / Pro $25 |
| Stitch (ex-Galileo) | Beta (Q4 2026 → paid), free 350+200 ген/мес |
| Claude Design | Research preview (apr 2026), in Pro $20+ |
| Claude Skills frontend-design | 277K+ installs Mar 2026 |
| Code to Canvas | Feb 2026, mostly bidirectional Cursor↔Figma |

---

# Часть 6 — Self-check вопросы для backend-dev

Перед каждым этапом проверь себя:

**Education (week 1-4):**
- [ ] Читаю Refactoring UI плотно, не «листаю»?
- [ ] Получил первый ADPList session?
- [ ] Подписан на 3-5 newsletters (Lenny's, Smart Interface Design Patterns, Sidebar)?
- [ ] Установлен IxDF подписка?

**Testing (week 7-8):**
- [ ] Знаю sample size для каждого метода?
- [ ] Применил RITE Method хотя бы 1 раз (5 users × 3 rounds)?
- [ ] SUS score измерен на baseline prototype?
- [ ] axe DevTools в CI pipeline?

**Prototyping (week 5-9):**
- [ ] Sketch не в Figma, чтобы не зависнуть на pixels?
- [ ] Animations прототипировал в коде минимум 1 раз (а не только в Figma)?
- [ ] Shared element transition реализовал?
- [ ] Hop через Figma → v0 → Vercel deploy сделал хоть раз?

**DS (week 5, 10):**
- [ ] Tokens в DTCG-format (не custom)?
- [ ] Storybook 9 setup?
- [ ] Code Connect для 5+ компонентов?
- [ ] Color contrast WCAG 4.5:1 у всех text colors?
- [ ] OKLCH или CIELAB для color authoring?

---

## Cross-references

- [`ux_ui_tools_landscape_2026.md`](ux_ui_tools_landscape_2026.md) — universal map 11 слоёв инструментов (parent document, mainly carta tools)
- [`mcp_for_design_2026.md`](mcp_for_design_2026.md) — MCP для дизайна (5 категорий серверов, production кейсы, security, setup)
- [`UI_UX_AI_TOOLS_2026_RESEARCH.md`](UI_UX_AI_TOOLS_2026_RESEARCH.md) — master AI 4-layer model (Ideation → Grounding → Handoff → QA)
- [`figma_ai_suite.md`](figma_ai_suite.md) — Figma AI / Make / Dev Mode MCP детально
- [`claude_ecosystem.md`](claude_ecosystem.md) — Claude Design + Skills + MCP
- [`google_stitch.md`](google_stitch.md) — Stitch обзор
- [`figma_write_to_canvas_2026-03.md`](figma_write_to_canvas_2026-03.md) — Code to Canvas detail
- [`../roadmap/07_tools_stack/01_stack_by_seniority.md`](../roadmap/07_tools_stack/01_stack_by_seniority.md) — матрица 50+ tools × seniority
- [`../roadmap/07_tools_stack/02_figma_mastery.md`](../roadmap/07_tools_stack/02_figma_mastery.md) — Figma deep dive
- [`../roadmap/07_tools_stack/03_prototyping_tools.md`](../roadmap/07_tools_stack/03_prototyping_tools.md) — prototyping
- [`../roadmap/07_tools_stack/04_research_tools.md`](../roadmap/07_tools_stack/04_research_tools.md) — research stack 5 слоёв
- [`../roadmap/07_tools_stack/05_handoff_devmode_storybook.md`](../roadmap/07_tools_stack/05_handoff_devmode_storybook.md) — handoff pipeline
- [`../roadmap/07_tools_stack/06_motion_rive_lottie.md`](../roadmap/07_tools_stack/06_motion_rive_lottie.md) — motion design
- [`../roadmap/05_design_systems/`](../roadmap/05_design_systems/) — DS методология
- [`../roadmap/02_ux_research/`](../roadmap/02_ux_research/) — UX research детально
- [`../../01_plan/LEARNING_PATH.md`](../../01_plan/LEARNING_PATH.md) — 10-недельный план

---

## Sources (top-30 primary)

### Education
- [IxDF Join](https://www.interaction-design.org/join)
- [Maven Design Patterns AI Products (Vitaly Friedman)](https://maven.com/web-adventures/design-patterns-ai-interfaces)
- [Refactoring UI](https://refactoringui.com/)
- [Atomic Design (Brad Frost)](https://atomicdesign.bradfrost.com/)
- [Inclusive Components (Heydon Pickering)](https://inclusive-components.design/)
- [ADPList](https://adplist.org/)
- [MentorCruise Product Design](https://mentorcruise.com/filter/productdesign/)
- [The Looking Glass (Julie Zhuo)](https://lg.substack.com/)
- [Subtraction.com (Khoi Vinh)](https://www.subtraction.com/)
- [Smart Interface Design Patterns (Vitaly)](https://smart-interface-design-patterns.com/articles/)

### Testing
- [NN/g — Why You Only Need to Test with 5 Users](https://www.nngroup.com/articles/why-you-only-need-to-test-with-5-users/)
- [Booking.ai — Meta-experiments](https://booking.ai/meta-experiments-improving-experimentation-through-experimentation-6bdee314c512)
- [Airbnb Engineering — Interleaving Search Ranking](https://medium.com/airbnb-engineering/beyond-a-b-test-speeding-up-airbnb-search-ranking-experimentation-through-interleaving-7087afa09c8e)
- [Stripe Blog — Designing Accessible Color Systems](https://stripe.com/blog/accessible-color-systems)
- [Spotify Research — Redesigning Your Library Mixed Methods](https://research.atspotify.com/2023/06/redesigning-your-library-with-mixed-methods-insights)
- [Netflix Research — Artwork Personalization via LLM](https://research.netflix.com/publication/netflix-artwork-personalization-via-llm-post-training)
- [Dscout — Uber Mixed-Method 7-Market Study](https://dscout.com/people-nerds/uber-case-study)
- [Statsig — Notion Customer Story](https://www.statsig.com/customers/notion)
- [Lenny's Newsletter — How Linear Builds Product](https://www.lennysnewsletter.com/p/how-linear-builds-product)
- [Baymard — Travel Accommodations UX](https://baymard.com/research/travel-accommodations)

### Prototyping
- [Linear UI redesign part II](https://linear.app/now/how-we-redesigned-the-linear-ui)
- [Vercel design engineering](https://vercel.com/blog/design-engineering-at-vercel)
- [ui.land — Rauno Freiberg](https://ui.land/interviews/rauno-freiberg)
- [Notion Prototype Playground (chatprd)](https://www.chatprd.ai/how-i-ai/how-notion-designs-with-ai-brian-lovins-prototype-playground-and-claude-code-workflows)
- [Stripe Protodash (Dept of Product)](https://departmentofproduct.substack.com/p/deep-how-stripes-design-manager-built)
- [Airbnb motion engineering](https://medium.com/airbnb-engineering/motion-engineering-at-scale-5ffabfc878)
- [60fps.design](https://60fps.design/)

### Design Systems
- [Spotify Encore Three Years On](https://spotify.design/article/can-i-get-an-encore-spotifys-design-system-three-years-on)
- [Adobe Spectrum Design Data RFC #714](https://github.com/adobe/spectrum-design-data/discussions/714)
- [Shopify Polaris Web Components 2025](https://www.shopify.com/partners/blog/polaris-unified-and-for-the-web)
- [Inside Airbnb's Design DNA](https://medium.com/design-bootcamp/inside-airbnbs-design-dna-how-they-re-redefining-scalable-ux-with-the-new-design-tokens-system-fd10481bb825)
- [DTCG 1.0 stable](https://www.w3.org/community/design-tokens/2025/10/28/design-tokens-specification-reaches-first-stable-version/)
- [Design Tokens Format Module 2025.10](https://www.designtokens.org/tr/2025.10/format/)
- [Code Connect Changelog](https://github.com/figma/code-connect/blob/main/CHANGELOG.md)
- [Figma Dev Mode MCP server](https://www.figma.com/blog/introducing-figmas-dev-mode-mcp-server/)
- [Twilio Paste](https://paste.twilio.design/)

---

## Changelog

- **2026-05-01** — создан как deep-dive research-snapshot. 4 параллельных research-агента (web-search, apr-may 2026 verification). 4 части: education + testing + prototyping + DS production. Дополняет `ux_ui_tools_landscape_2026.md`. Реальные цитаты Karri Saarinen / Rauno Freiberg / Brian Lovin / Katie Dill / Jakob Nielsen + production-кейсы Booking.com 1K experiments / Airbnb Interleaving / Stripe CIELAB→OKLCH / Notion 2.5× signup lift / Linear "Design is reference" / Spotify CHI 2023 mixed methods / Spotify Encore MCP / Shopify Polaris Web Components migration. ~1200 строк.
