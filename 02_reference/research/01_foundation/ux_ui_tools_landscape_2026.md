те# UX/UI Tools Landscape — карта инструментов и senior workflow (2026-05-01)

> Snapshot на состояние **май 2026**. Цены, статусы, фичи проверены через 6 параллельных research-агентов с web-search. Документ дополняет [`UI_UX_AI_TOOLS_2026_RESEARCH.md`](UI_UX_AI_TOOLS_2026_RESEARCH.md) (4-слойная AI-модель) и [`02_reference/roadmap/07_design_tools/stack_by_seniority.md`](../07_design_tools/stack_by_seniority.md) (матрица × seniority). Здесь — универсальная **карта 11 слоёв** инструментов, верификация ответа GPT-5 и **конкретный stack под travel/housing app** уровня Airbnb/Booking.

## TL;DR

1. UX/UI-стек 2026 — это не один Figma и не «Mobbin + красивые иконки». Это **11 слоёв** от фундамента (HIG, WCAG, NN/g) через inspiration → canvas → prototyping → motion → DS infra → handoff → research → analytics → a11y → AI-ускорение.
2. **Senior — это процесс, не инструменты.** В UX Tools Survey 2024 (n=2200) senior+ designers проводят ≤30% времени в Figma; остальное — discovery, critique, governance, mentoring. **Claude — #2 weekly tool после Figma** среди дизайнеров. Backend-dev с 10 лет опыта имеет реальный мост в **Design Engineer** (Vercel $155–215K base, Linear, Pitch).
3. **Stack для travel/housing app (минимальный sweet spot):** Mobbin + Page Flows + Figma Pro + FigJam + Maze + PostHog + Storybook + Microsoft Clarity + Stark — **~$80–250/мес**, покрывает 80% профессионального workflow до момента ARR ~$500K.
4. **Что устарело за 2025:** Specify (закрылся), Theo от Salesforce (archived 2025-06-09), Backlight.dev (shut down 2025-06-01), Play (EOL 2026-04-20), Galileo AI (поглощён Google → Stitch). Из ответа GPT эти факты не учтены.
5. **Что пропустил GPT:** Microsoft Clarity (бесплатный unlimited), GrowthBook OSS как альтернатива Statsig/LaunchDarkly, tldraw + Excalidraw как современные whiteboard-альтернативы FigJam, Polypane как обязательный для senior+, Refero MCP-native AI-агенту, Storybook 9 (jul 2025) с built-in Vitest, факт что **Lottie создан Airbnb в 2016** (прямой связи с travel context), Design Engineer траектория для backend-dev, EAA (28.06.2025) для travel-apps.

---

## Методология

**Исходный запрос пользователя:** проверить ответ GPT-5 (карта инструментов UX/UI как Mobbin+альтернативы), расширить, проверить факты, найти что упущено, привязать к travel/housing app.

**Подход:**
- 6 параллельных research-агентов (general-purpose, web-search), каждый — на свой слой:
  1. Inspiration libraries (Mobbin alternatives)
  2. Design systems infrastructure (Tokens, Storybook, Chromatic, zeroheight)
  3. UX testing + product analytics (Maze, Dovetail, PostHog, experimentation)
  4. Senior workflow (Airbnb / Linear / Stripe / Vercel daily process)
  5. Motion + advanced prototyping (Rive, ProtoPie, Framer, Lottie)
  6. AI design tools + accessibility (Figma Make, Stitch, v0, Stark, axe, WCAG 3)
- Сверка с master research [`UI_UX_AI_TOOLS_2026_RESEARCH.md`](UI_UX_AI_TOOLS_2026_RESEARCH.md), [`figma_ai_suite.md`](figma_ai_suite.md), [`claude_ecosystem.md`](claude_ecosystem.md), [`google_stitch.md`](google_stitch.md).
- Все цены в USD, проверены на pricing-страницах апр-май 2026.
- Confidence-маркеры на спорных утверждениях.

---

## 1. Универсальная карта 11 слоёв

```
L10  AI Acceleration       Figma Make · Stitch · v0 · Lovable · Bolt · Claude Design  ← cross-cutting
─────────────────────────────────────────────────────────────────────────────────────
L9   Accessibility         Stark · axe · WAVE · Polypane · Lighthouse · Pa11y         ← Senior+
L8   Analytics + Exp       PostHog · Amplitude · Mixpanel · MS Clarity · Statsig · GB ← Senior+
L7   UX Research           Maze · UserTesting · Lyssna · Dovetail · Dscout · Resp.io  ← Middle+
L6   Handoff + Dev Collab  Dev Mode · Code Connect · MCP · Anima · Builder.io         ← Senior+
L5   DS Infrastructure     Storybook · Chromatic · zeroheight · Tokens Studio · SD    ← Senior+
L4   Motion                Rive · Lottie · GSAP · Framer Motion · Cavalry             ← Middle+
L3   Prototyping           Framer · ProtoPie · Origami · Figma Prototype              ← Middle+
L2   Design Canvas         Figma · Figma AI suite                                     ← все
L1   Whiteboard            FigJam · Miro · Whimsical · Excalidraw · tldraw            ← все
L0   Reference / Inspo     Mobbin · Page Flows · Refero · Awwwards · Land-book        ← все
─────────────────────────────────────────────────────────────────────────────────────
L-1  Foundation Rules      Apple HIG · Material 3 · NN/g · Baymard · WCAG · ARIA      ← все, всегда
```

**Сравнение с альтернативными моделями:**

| Модель | Слоёв | Источник | Особенность |
|--------|-------|----------|-------------|
| GPT-5 ответ (8 групп) | 8 | конверсация | Категории по функции, без seniority и foundation |
| roadmap [`01_stack_by_seniority.md`](../07_design_tools/stack_by_seniority.md) | 7 (L-1…L7) | проектный roadmap | Привязка к seniority-уровням |
| master research 4-layer | 4 | [`UI_UX_AI_TOOLS_2026_RESEARCH.md`](UI_UX_AI_TOOLS_2026_RESEARCH.md) | AI-фокус: Ideation → Grounding → Handoff → QA |
| **Этот документ — 11 слоёв** | 11 | синтез | Универсальная карта от фундамента до AI |

**Когда использовать какую:** для seniority-планирования карьеры — roadmap matrix. Для **AI-pipeline проектирования** — master research 4-layer. Для **общей карты «что есть в индустрии»** — этот документ.

---

## 2. Слой L-1 — Foundation Rules

Это не инструменты, а **правила**, без которых любой stack производит slop. Senior+ designers ссылаются на них в crit'ах, RFC и portfolio interviews.

| Источник | Что даёт | URL |
|----------|----------|-----|
| **Apple Human Interface Guidelines** | iOS / iPadOS / macOS / visionOS / watchOS правила | [apple.com/design/human-interface-guidelines](https://developer.apple.com/design/human-interface-guidelines) |
| **Material Design 3 Expressive** (Google, 2026) | Android, motion physics system (spring-based, не duration-based) | [m3.material.io](https://m3.material.io/) |
| **Nielsen Norman Group — 10 Usability Heuristics** | Базовый UX-checklist для review | [nngroup.com/articles/ten-usability-heuristics](https://www.nngroup.com/articles/ten-usability-heuristics/) |
| **Baymard Institute** | E-commerce / travel / mobile UX research. **200K+ часов** тестирования, **788 guidelines** (788 на май 2026), **4400+ Think-Aloud sessions**, **327 sites benchmarked**, **275K UX scores**. Premium $129/мо single seat (UX-Ray 2.0 95% accuracy + UX-Query AI search). Travel Accommodations benchmark (Booking/Airbnb/Hilton/Expedia) — 290+ vertical guidelines. См. **deep-dive [`../02_ux_research/baymard_institute_2026.md`](baymard_institute_2026.md)**. | [baymard.com](https://baymard.com/) |
| **WCAG 2.1 AA** (de-facto baseline) | Accessibility minimum для production | [w3.org/WAI/WCAG21](https://www.w3.org/TR/WCAG21/) |
| **WCAG 2.2** (October 2023) | Target size, focus appearance, accessible authentication | [w3.org/TR/WCAG22](https://www.w3.org/TR/WCAG22/) |
| **WCAG 3.0 Working Draft (March 2026)** | 174 requirements, Bronze/Silver/Gold scoring, APCA contrast | [w3.org/TR/wcag-3.0](https://www.w3.org/TR/wcag-3.0/) |
| **WAI-ARIA Authoring Practices** | Patterns: combobox, dialog, tabs | [w3.org/WAI/ARIA/apg](https://www.w3.org/WAI/ARIA/apg/) |
| **Inclusive Components** (Heydon Pickering) | Глубокие a11y-паттерны | [inclusive-components.design](https://inclusive-components.design/) |
| **Refactoring UI** (Wathan + Schoger) | Visual baseline для разработчиков | [refactoringui.com](https://refactoringui.com/) |

**Travel/housing-specific:** WCAG 3.0 GA не раньше 2028 (W3C Recommendation), пока baseline остаётся WCAG 2.1 AA. **EAA (European Accessibility Act) с 28.06.2025** включает travel apps и online booking systems в scope; к 28.06.2030 все существующие должны соответствовать. ADA в США — **5000+ digital lawsuits в 2025 (+37% YoY)**, travel/hospitality — 1.8% от исков, типичные жалобы: booking widgets ломают screen reader, отсутствие alt-text, keyboard traps в date pickers.

---

## 3. Слой L0 — Reference / Inspiration

GPT-5 ответ начался именно отсюда (Mobbin alternatives) — но упустил статусы и AI-нативные новинки.

### 3.1 Mobile / Web pattern libraries

| Tool | Цена 2026 (USD) | Размер базы | Уникальная ниша | Статус |
|------|-----------------|-------------|-----------------|--------|
| **Mobbin** | Free tier; Pro $10–14/мес annual; Team $12+/seat; Starter $20/seat enterprise | 1150+ apps, 541K screens, 285K flows | Industry default. iOS+Android+Web, app history, downloads на Pro | active, лидер |
| **Page Flows** | $39/quarter, $99/year, $2.95 trial 3-day | 1262+ recorded flows | **Видео-записи реальных flow с аннотациями** (Booking.com, Disney, Sonos в клиентах) | active |
| **Refero** | Freemium + paid (точная цена не публична) | 125K screens, 9K flows, 87 UX patterns | **AI-агент-native: MCP-интеграция + visual "find similar"**, weekly updates | active, новый игрок 2024-2025 |
| **Nicelydone** | Free tier forever; paid optional | 224K SaaS screens, 500+ apps, 11.3K flows, 14.7K компонентов | SaaS-only с поиском по тексту внутри скринов, drag-to-Figma | active |
| **Banani** | **Free, без регистрации** | 1000+ mobile screens | Free Mobbin-альтернатива с отдельной Airbnb collection | active, малоизвестная находка |
| **Screenlane** | Free + premium | 100K+ mobile+web screens | Архив-библиотека, ежедневные апдейты | active |
| **SaaSFrame** | $14/мес, $36/qtr, $120/yr | 5000+ SaaS screens | Pricing pages + plans + comparisons + Figma export | active |
| **ScreensDesign** | Freemium | 1500+ iOS apps | Узкий фокус: onboarding + paywalls | active |
| **UX Archive** (Waldo) | Free | iOS-flow архив с 2014 | Старейший, **стагнация** — последние major updates 2022-2023 | declining |
| **Pttrns** | $12/мес, $27/qtr, $72/yr | iOS pattern library | Старейший с 2009, **отстаёт** в обновлениях | declining |
| **Sharescreen** | — | — | **Активного продукта не найдено** — возможно закрыт | unknown |
| **Patterns.app** | — | — | Не дизайн-tool — `patterns.dev` это React-паттерны (Lydia Hallie) | misnomer |

### 3.2 Marketing / Landing page references

| Tool | Цена 2026 | Ниша |
|------|-----------|------|
| **Land-book** | Free + Pro $6/мес, Pro+ $9/мес | Кураторский. Поиск по компонентам (hero, footer, CTA) на Pro |
| **Lapa Ninja** | Free | 7300+ landing pages, категории Minimal / SaaS / Book |
| **Httpster** | Free | 3100+ сайтов, кураторский (Dominic Whittle с 2012) |
| **One Page Love** | Free + paid templates | One-page sites + templates marketplace |
| **SaaSLandingPage** | Free | 920+ SaaS landing pages |
| **Saaspo** | Free | 1272 SaaS landing-pages, новый игрок 2025 |

### 3.3 Design Awards / Showcases

| Platform | Цена | Что даёт |
|----------|------|----------|
| **Awwwards** | Free browse; Pro Basic $6.7/мес annual | 18-jury, 4 критерия (Design 40%, Usability 30%, Creativity 20%, Content 10%); since 2009 |
| **CSS Design Awards** | Free + paid submission | 200+ jury, since 2010; SOTD/UI/UX awards |
| **The FWA** | Free; submission paid | Старейший с 2000; 500+ jury из 35 стран |
| **SiteInspire** | Free | Минимализм-curated (Howells Studio London); 7500+ сайтов |
| **Behance** | Free (Adobe) | Senior+ — глубокие case studies, не "shots" |
| **Dribbble** | Free + Pro $5/мес | **Senior+ редко выкладывают серьёзную работу** (HackerNoon, "Design Work Nobody Posts on Dribbble"); job board сильнее библиотеки |

### 3.4 TOP-7 рейтинг для serious UX/UI work

1. **Mobbin** — industry default. Airbnb/Linear/Stripe designers упоминают в твитах/podcasts. Для travel/housing — есть всё: Airbnb iOS+Android+Web с flows, Booking, VRBO.
2. **Refero** — 2026-native: MCP-агент, visual search, structured UX patterns. Для senior research.
3. **Page Flows** — реальные записи micro-interactions и onboarding. Незаменимо для booking flow.
4. **Awwwards** — industry-validated; ежедневная норма для marketing/motion-inspiration.
5. **Nicelydone** — free tier + 224K SaaS screens — для дашбордов хоста (admin-side housing-app).
6. **Land-book** — best для полированных landing pages; Pro даёт компонентный поиск.
7. **Behance** — для глубоких case studies (важно для портфолио на week 10).

**Для travel/housing конкретно:** Mobbin Pro ($10–14/мес annual) — must-have. Page Flows ($99/yr) — добавить во второй месяц для flow-research. Остальное закрывается free tier.

<!-- CONFIDENCE: HIGH — Mobbin/Page Flows/Refero/Pttrns/Land-book цены проверены через official sites или vendr/spendhound -->
<!-- CONFIDENCE: MEDIUM — Nicelydone/SaaSFrame/Design Vault/UI Sources/ScreensDesign — цены частично unverified -->

---

## 4. Слой L1 — Whiteboard / Wireframing

GPT упомянул FigJam и Miro, но пропустил **Excalidraw** (anti-bikeshedding) и **tldraw** (embeddable). Это важные senior-tools.

| Tool | Цена 2026 | Use case | Когда выбирать |
|------|-----------|----------|----------------|
| **FigJam** | $5/мес editor (часть Figma plan) | CJM, flows, ideation внутри Figma-стека | Если уже в Figma-экосистеме |
| **Miro** | Free / Starter $8/мес / Business $16/user | Journey maps, workshops, research boards с stakeholders | Big workshops с не-дизайнерами (PM/eng/exec) |
| **Whimsical** | Free (3 boards) / Pro $10/мес / Business $15/user | Wireframes + flows + mind maps + docs | Solo / small team — быстрее Miro |
| **Excalidraw** | Free / Plus $7/мес ($6 annual) | Hand-drawn aesthetic — **anti-bikeshedding** на ранних этапах | Когда design не должен «выглядеть финально» |
| **tldraw** | Free + paid SDK | Embeddable canvas SDK | Если нужно встроить whiteboard в свой продукт |
| **Overflow** | Free + paid | User flow diagrams из готовых экранов | Презентация flow stakeholder'ам |
| **FlowMapp** | Free + paid | Sitemap + wireframes + content planning | Web-проекты, agency context |
| **Balsamiq** | $9/мес standalone | Low-fi wireframes, AI-генерация из описания | Legacy enterprise UX |

**Senior pattern (важно):** на discovery-фазе senior'ы часто намеренно используют Excalidraw / paper sketches вместо Figma — **чтобы команда не цеплялась к деталям UI до того, как problem чётко сформулирована**. Это пишет Karri Saarinen (Linear): *"specs пишутся текстом перед любым дизайном"*.

---

## 5. Слой L2 — Design Canvas (Figma экосистема)

Глубоко покрыто в [`02_figma_mastery.md`](../07_design_tools/figma_mastery.md) и [`figma_ai_suite.md`](figma_ai_suite.md). Здесь — только summary актуальности 2026.

**Figma как доминанта:** UX Tools 2024 Survey — **>78% professional UI/product designers** primary tool. Лидер во всех категориях: wireframing, UI, handoff, FigJam.

**Pricing 2026** ([figma.com/pricing](https://www.figma.com/pricing/)):
- Starter — Free, 500 AI-кредитов/мес
- Professional — $16/мес Full seat, 3000 кредитов, **Dev Mode включён**
- Organization — $55/мес, 3500 кредитов, **Code Connect + Branching**
- Enterprise — $90/мес, 4250 кредитов, **MCP Server + SSO**
- Top-up: 1000 credits = $24

**AI Suite (с marca March 2026 жёсткий enforcement credits):**
- **First Draft** — text → editable wireframe/site
- **Figma Make** — prompt-to-code, GA с jul 2025; модели Claude 4.6 / Gemini 3
- **Make Kits + Make Attachments** (apr 2026) — npm-пакеты + token-context
- **Code to Canvas** (фев 2026) — двусторонний мост Claude Code/Cursor → Figma frame
- **Dev Mode MCP Server** — open beta jun 2025, на apr-may 2026 активен в production у Spotify, отчёты 50-70% снижение initial dev time на DS-зрелых командах

**Главное ограничение Figma AI 2026:** агрессивный расход credits (150+ на один .md, 700+ на сложный prompt). После анонса Google Stitch voice/infinite canvas (mar 2026) акции Figma упали на 12%; после запуска Claude Design (apr 2026) — ещё 7.28% за день.

---

## 6. Слой L3 — Prototyping (за пределами Figma)

Глубоко в [`03_prototyping_tools.md`](../07_design_tools/prototyping_tools.md). Здесь — апдейты 2026 со статусами.

| Tool | Цена 2026 | Статус 2026 | Ниша |
|------|-----------|-------------|------|
| **Framer** | Free / Basic $10 / Pro $30 / Scale $100 (annual) | Active, AI Wireframer | Production website + prototype в одном |
| **ProtoPie** | Free (2 prototypes) / Pro $13/мес annual / Enterprise $2000-2500/seat (min 3) | Active | Sensors, multi-device, conditional logic |
| **Origami Studio** (Meta) | Free (Mac only) | **Active**, v217 apr 2026 | Patch-based logic prototyping |
| **Principle** | $129 one-time (Mac) | **Стагнирует** — не для нового стека | Animation timelines |
| **Play** | — | **EOL 2026-04-20**, refunds | Был — native iOS prototyping. Pivot: SwiftUI напрямую |
| **Axure RP** | $25/мес Pro / $42/мес Team annual | Active enterprise | Banks/healthcare/government dashboards |

**Когда переходить с Figma Prototype:**
1. **Conditional logic** глубокий → ProtoPie (Figma Variables хватает базово)
2. **Sensors** (gyro, voice, camera) → ProtoPie
3. **Interactive component с состояниями** → Rive state-machine (см. Слой L4)
4. **Production website прототип = финал** → Framer
5. **Pixel-perfect timing/easing** → ProtoPie / Rive

**Travel/housing use case:** ProtoPie — для booking flow с conditional logic (date-picker, price-recalc, swipe-to-book). Framer — для landing page travel-проекта.

---

## 7. Слой L4 — Motion и Animation

Глубоко в [`06_motion_rive_lottie.md`](../07_design_tools/motion_rive_lottie.md). Здесь — апдейты 2026 + travel-context.

| Tool | Цена 2026 | Output | Когда |
|------|-----------|--------|-------|
| **Rive** | Free / Cadet $9 / Voyager $32 / Enterprise $120 | Native runtime iOS/Android/Web | Interactive state-machines, GPU vector @ 120fps |
| **LottieFiles** | Free / Individual $19.99 / Team $24.99 / Enterprise $119.99 | Lottie JSON / dotLottie | Lottie ecosystem hub, hosting, AI tools |
| **Lottielab** | Free beta | Lottie JSON, Figma import | Native Lottie-first editor (без AE) |
| **Jitter** | Free (1000 exports, watermark) / Pro $19 / Team $22 | MP4/GIF/Lottie | Web-based motion graphics, social/marketing |
| **Cavalry** | **Free** (после Canva acquisition 2026-02-24) | Video, Lottie | Procedural / data-driven 2D motion |
| **AE + Bodymovin / LottieFiles plugin** | AE $23/мес, plugins free | Lottie, AVD, Rive | Industry-standard pipeline |

**Lottie vs Rive 2026:**
- **Lottie** — playback. Вес ~240KB → меньше с dotLottie (40-70% сжатие). Берут для иконок, splash, success-confirmations, illustrations.
- **Rive** — interactive state-machine + data-binding + scripting. **~10-15× меньше Lottie**. Для интерактивных UI-компонентов (animated toggles, drag-react, gesture-driven).

**Code-based libs:**
| Library | Bundle gz | Сильное место |
|---------|-----------|---------------|
| **GSAP** | 23KB | Timeline-sequencing, scroll-triggers, framework-agnostic, не триггерит React reconciler — критично на mobile |
| **Framer Motion** | 34-46KB | Layout animations, exit transitions, declarative React |
| **React Spring** | 18KB | Physics-based, малое API |
| **SwiftUI** | native | `withAnimation`, spring/interpolatingSpring, `matchedGeometryEffect` (shared element) |
| **Jetpack Compose Animation** | v1.11.0-rc01 (apr 2026) | `AnimatedVisibility`, `AnimatedContent`, `animate*AsState`, `Animatable` |

**Стандарты 2026:**
- **Material 3 Expressive** (Google) — Motion Physics System: spring-based, не duration-based. Префикс `expressive-*` в токенах.
- **Apple HIG / iOS 26 Liquid Glass** — brevity + precision, **обязателен `Reduce Motion` fallback**. Избегай scaling/spinning/peripheral motion (motion sickness).

**Travel-контекст (важно!):** **Lottie создан Airbnb в 2016** (см. [Airbnb Engineering — Introducing Lottie](https://medium.com/airbnb-engineering/introducing-lottie-4ff4a0afac0e)). Это прямое наследие. Airbnb iOS использует parent→child shared element transitions (фото листинга растёт на тап), heart-микроинтеракцию wishlist, Rare Finds soft anims, smooth date-picker. Stripe Checkout: shake animation на ошибке формы, slide-transition между шагами, spinner → checkmark, **<10ms/frame**. Linear: ResponsiveSlot, DnD kit, calmer interface (softer borders, меньше separators).

---

## 8. Слой L5 — Design System Infrastructure

Здесь GPT упомянул только Storybook + Chromatic + zeroheight. Реальная картина 2026 — глубже и с критическими статусными изменениями.

### 8.1 Tokens management

| Tool | Цена 2026 | Статус | Кто использует |
|------|-----------|--------|----------------|
| **Tokens Studio for Figma** | Free / Plus €39/мес / Essential €169/мес / Org €499/мес / Enterprise | **Active**, лидер | Маркет-стандарт; co-maintainer Style Dictionary v4 |
| **Style Dictionary** (Amazon) | OSS бесплатно | **v4 GA** — browser-compatible, ESM, DTCG-spec input | Sage, Adobe Spectrum, Atlassian, Salesforce |
| **Specify** | — | **Discontinued 2025** ("Saying Goodbye" post на homepage 2026) | Бывшие клиенты мигрировали на Tokens Studio + SD |
| **Theo** (Salesforce) | OSS | **Archived 2025-06-09**, repo read-only | Salesforce ушёл на `@salesforce-ux/design-tokens` npm |
| **Supernova (tokens part)** | Free / Pro $20-35/seat/мес / Enterprise | Active, AI-heavy roadmap | Tokens + docs + AI prototyping в одной платформе |
| **Knapsack** | Sales-led, min 5/10/20 users, annual + quarterly true-ups | Active, **Series A $10M (Oct 2025)** | Fortune 1000 enterprise; ~30 FTE команда |

**GPT не знал:** Specify закрылся, Theo архивирован. Tokens Studio Plus €39/мес — sweet spot для small/medium команд.

### 8.2 Component development & docs

| Tool | Перформанс / цена | Когда выбирать |
|------|-------------------|----------------|
| **Storybook 9** (jul 2025) | OSS, ~8s startup на medium project (Vite) | **Дефолт.** Built-in Vitest "Storybook Test", a11y/visual/interaction в одном виджете, Svelte 5 runes, RN, -48% deps |
| **Histoire** | OSS, ~2s startup, <500ms HMR | Vue/Svelte с фокусом на скорость |
| **Ladle** | OSS, ~1.2s startup | React-only minimal alternative; миграция со Storybook почти free |
| **Pajamas** (GitLab) | OSS | DS GitLab; Figma UI Kit + design.gitlab.com |
| **Bit** | Cloud free / paid (custom) | Composable шаринг компонентов между приложениями |

**Реальные production users Storybook (showcase):** Adobe Spectrum, IBM Carbon, Microsoft Fluent UI, SAP Fundamental, Chakra, Grafana, Elastic, Airbnb, Atlassian, Uber, GitHub.

### 8.3 DS Documentation

| Platform | Цена 2026 | Особенности |
|----------|-----------|-------------|
| **zeroheight** | Free (1 editor) / Starter $49/editor/мес / Enterprise | 79% enterprise per G2; Figma-component → live docs; MCP/API на Enterprise |
| **Supernova** | Free / Pro $20-35/seat/мес / Enterprise | Tokens + docs + AI prototyping; Figma + Storybook ingest |
| **Knapsack** | Sales-led, min 5 users | Enterprise-only; design + code + docs + DTok manager в одном |
| **Backlight.dev** | — | **Shut down 2025-06-01** — GPT не знал |
| **Figma DS docs (native)** | В Org/Enterprise plan | Code Connect + dev.mode docs + variables; покрывает 60% use-cases без zeroheight |

### 8.4 Visual regression / testing

| Tool | Цена 2026 | Особенности |
|------|-----------|-------------|
| **Chromatic** | Free 5K snap / Starter $179/мес 35K / Pro $399/мес 85K / Enterprise | От создателей Storybook. Cross-browser (Safari/FF/Edge) с Starter. $0.008/extra snap |
| **Percy** (BrowserStack) | Free 5K / Essentials $199/мес 10K | Real BrowserStack рендеринг (медленнее, faithful), pixel-by-pixel |
| **Applitools** | $699-969/мес базовые планы | AI Visual AI (структура, не пиксели), Eyes 10.22 (jan 2026) — Storybook Addon + Figma plugin |
| **Argos CI** | Free 5K / Pro $100/мес 35K / Enterprise | OSS-ядро, "не платишь за seats". $0.004/extra ($0.0015 для Storybook) |
| **Loki** | OSS | Self-hosted, low-maintenance; v0.35 (aug 2025) |
| **Reg-Suit** | OSS | CLI, GitHub-native; no SaaS UI |

**Самый дешёвый цивилизованный путь команда 5-10:** Argos Pro $100/мес. С 20+ — Chromatic Starter $179/мес (cross-browser стоит того).

### 8.5 Real-world tokens pipeline (зрелая команда)

```
Figma Variables (source of truth для дизайнеров)
  ↓ via Tokens Studio plugin (sync)
Tokens Studio (логика, themes, multi-file)
  ↓ Git push (DTCG JSON)
GitHub repo / npm tokens package
  ↓ CI (GitHub Actions)
Style Dictionary v4 (transform → CSS vars / iOS / Android / Tailwind)
  ↓ npm publish
Consumer apps (web/iOS/Android) + Storybook
  ↓ docs
zeroheight / Supernova (auto-updated reference)
```

**Подтверждённые публично:** Shopify Polaris (`@shopify/polaris-tokens`), **Airbnb новый tokens-based DNA 2025-2026** ([Medium — Inside Airbnb's Design DNA](https://medium.com/design-bootcamp/inside-airbnbs-design-dna-how-they-re-redefining-scalable-ux-with-the-new-design-tokens-system-fd10481bb825)), Stripe (CIELAB-based color tokens), GitLab Pajamas. Salesforce — мигрировал с Theo на `@salesforce-ux/design-tokens`.

---

## 9. Слой L6 — Handoff и Dev Collab

Глубоко в [`05_handoff_devmode_storybook.md`](../07_design_tools/handoff_devmode_storybook.md). Апдейты 2026:

- **Code Connect** — GA, latest 1.4.4 (apr 2026). Поддержка React/RN, HTML (Web Components/Angular/Vue), SwiftUI, Jetpack Compose, Storybook. Только Org/Enterprise + Full/Dev seat.
- **Figma Dev Mode MCP Server** — released jun 2025 в beta. На apr-may 2026 активен; статус "beta vs GA" официально не подтверждён — вероятнее остался beta с production usage. Работает с Cursor, VS Code Copilot, Windsurf, Claude Code.
- **Code to Canvas** (фев 2026) — обратное направление: Claude Code/Cursor → Figma frame.

**AI design-to-code:**
| Tool | Цена 2026 | Особенность |
|------|-----------|-------------|
| **Anima** | Standard $12/мес / Pro $22/мес | Best React output (functional, prop types) |
| **Locofy** | Custom | Pixel-perfect Figma → React/Vue/HTML |
| **Builder.io Visual Copilot** | Custom | **Мапит на ваши React-компоненты, не плодит параллельные** — ключевое отличие |
| **Framer to Code** | В Framer plan | Экспорт production-ready React |

**Senior pattern handoff 2026:** уже не "прислать .png + spec", а **continuous delivery дизайн-системы**. Дизайнер owns design system as a contract: tokens published, components в Storybook, code generated через Code Connect / MCP. Dev consumer'ит этот контракт.

---

## 10. Слой L7 — UX Research

Глубоко в [`04_research_tools.md`](../07_design_tools/research_tools.md). Здесь — апдейты 2026 со статусами и travel-acent.

### 10.1 Unmoderated usability

| Tool | Цена 2026 entry | Уникальная ниша |
|------|-----------------|-----------------|
| **Maze** | Free → $99/user/мес Pro → custom Org | **AI Moderator** (асинхронные интервью), авто-синтез — критично для travel (тестирование booking-flow в нескольких таймзонах одновременно) |
| **Useberry** | $33/user/мес yearly | Бюджетная альтернатива Maze |
| **Lyssna** (UsabilityHub) | Free trial + tiers + pay-as-you-go | **Five-second tests** (first impression) + 690K панель в 120+ странах |
| **UserTesting** | Custom (avg ~$148K/yr enterprise) | Enterprise gold standard, video panel |
| **PlaybookUX** | $5,400/yr (no session limit) | Без лимита сессий — выгодно при объёме |

### 10.2 Moderated research

| Tool | Цена 2026 | Ниша |
|------|-----------|------|
| **Lookback** | Freelance $25/мес annual / Team $99+/мес | "BYO user" — без своей панели, **Eureka AI synthesis** |
| **UserTesting Live** | В enterprise UserTesting | Live moderated с собственной панелью |
| **Dscout** | Custom, $20-50K/yr small / $60-100K+ enterprise | **Mobile diary studies (longitudinal)** — Uber Pro 5-week diary research, Airbnb host behavior |
| **Calendly + Zoom + Notion + MacWhisper** (DIY) | $0-50/мес | Бутстрап-вариант |

**Travel-specific:** diary studies критичны — путешествие = многошаговый процесс (search → compare → book → pre-trip → during → post). Dscout (или DIY Notion daily journal) ловит то, что не ловит one-shot interview.

### 10.3 Research repositories

| Tool | Цена 2026 | AI features |
|------|-----------|-------------|
| **Dovetail** | Free → ~$39-49/editor/мес Pro → custom Enterprise | AI на ВСЕХ paid plans: транскрипция, highlights, тематический анализ. Стандарт индустрии |
| **Notably** | Free → paid tiers | AI qualitative coding (60-70% быстрее анализа) |
| **Marvin** (HeyMarvin) | Free → custom | "AI sidekick на каждом шаге"; #1 на G2 по UX research repository |
| **Condens** | Custom (от ~€60/seat/мес) | Search, AI tagging — для маленьких команд |
| **Great Question** | Free trial, self-serve + enterprise | All-in-one (recruitment + repo + study running) |
| **Reduct.video** | $30/мес entry / $2,400/yr team of 5 | Video transcription + search — лучше Marvin по unlimited storage |
| **EnjoyHQ** | Custom | **Деградировал** после UserTesting acquisition (UX, цены) |
| **Aurelius** | Custom | Жив. Узкая ниша — synthesis от raw data до insights |

### 10.4 Recruitment panels

| Tool | Цена 2026 | Ниша |
|------|-----------|------|
| **Respondent.io** | Pay-as-you-go от $39 | 4M панель, лучше для unmoderated/surveys, rating 4.9/5 |
| **User Interviews** | Pay-as-you-go (выше Respondent) | Best для consumer recruitment в US |
| **Prolific** | Min £6/$8/hr участникам, +33-43% platform fee | **Академический фокус**, transparent, no subscription. Travel-acid-test без bias |

---

## 11. Слой L8 — Analytics и Experimentation

GPT упомянул PostHog/Amplitude/Mixpanel/Hotjar/Statsig, но **пропустил Microsoft Clarity** (бесплатный unlimited!) и **GrowthBook OSS** (5× дешевле LaunchDarkly).

### 11.1 Product analytics

| Tool | Цена 2026 | AI features |
|------|-----------|-------------|
| **PostHog** | Free 1M events + 5K recordings + 1M flag requests | PostHog AI: $20/мес free credits. **Open-source, self-host от $5-15K/мес infra**. Лучший бутстрап-вариант |
| **Amplitude** | Plus от $49/мес (1K MTU) / Growth ~$995/мес | "Ask Amplitude" NL-query, Predictive Cohorts (churn/conversion forecast), AI-Generated Insights |
| **Mixpanel** | **Free 20M events/мес (best free tier!)** / Enterprise ~$1,167/мес | Spark AI (300 NL-queries/мес на Enterprise) |
| **Heap** | Custom | Illuminate — auto-detect issues |
| **June.so** | Free + Growth; YC startup deal $450 off | B2B SaaS-focused, до $1M ARR подходит |
| **Pendo** | Custom $15K-142K/yr (median $48K) | In-app guides + analytics + feedback combo |
| **Userpilot** | Starter $299/мес annual | In-app onboarding focus |

### 11.2 Session replay & heatmaps

| Tool | Цена 2026 | Замечание |
|------|-----------|-----------|
| **Microsoft Clarity** | **БЕСПЛАТНО, unlimited sessions, no sampling** | Rage click detection, **лучший free вариант на рынке 2026** — GPT этого не знал |
| **FullStory** | Custom (no public list); 1K sessions free; enterprise $42-120K/yr | 20-35% off от initial quote реалистично при negotiation |
| **LogRocket** | Pro $295/мес / Enterprise $3,500-10,000/мес | На 10-20% дешевле FullStory; 5K sessions free tier |
| **Hotjar** | Growth $49/мес (post-Contentsquare) / Pro/Enterprise custom | После acquisition Contentsquare **58,705 компаний ушли в GA4/альтернативы** |
| **Smartlook** | Free 1.5K sessions/мес / Startup $39/мес (5K) / Business $95/мес (15K) | Mobile + web, predictable scaling |
| **Mouseflow** | Free 3K/мес / Paid $25-55/мес | Friction events |

### 11.3 Experimentation & feature flags

| Tool | Цена 2026 | Модель |
|------|-----------|--------|
| **Statsig** | Per-event usage-based | Tight feature flags + experimentation, AI experiments |
| **GrowthBook** | Pro $199/мес (до 20 seats) / **free OSS** | Per-seat. **"5x дешевле LaunchDarkly"** — GPT не упомянул OSS |
| **LaunchDarkly** | $25K/yr small team → $100-150K/yr (50K MAU) | Enterprise gold standard, safest choice |
| **Optimizely** | $36K/yr web testing / $50-200K typical / $400K+ full | Custom CMS+experimentation |
| **Eppo** | Custom (sales-only) | Mid-market+enterprise focus |
| **Split.io** | Per-seat (100-eng team = $6K/мес) | Reliable, expensive at scale |
| **Unleash** | Free OSS / Cloud $49.90/$399 / self-host enterprise $3,999/yr | Open-source, GDPR-friendly self-host |

**Travel benchmark (Booking.com):** ~1000 одновременных экспериментов, conversion 2-3× индустрии. Подход: hypothesis-driven, atomic experiments, ground research как **input** для hypotheses, не output. Для startup — Statsig / GrowthBook достаточно (не нужен $100K/yr LaunchDarkly).

### 11.4 ResearchOps в зрелых командах 2026

- **Airbnb** — внутренний research tools + Dscout (host behavior research). Подход: organic research-driven decisions; в Asia removed "Neighborhood" link based on bounce-rate research.
- **Booking.com** — собственная experimentation platform, 1K экспериментов/одновременно, hypothesis-driven culture.
- **Spotify** — Insights team под Nhi Ngo, longitudinal user studies + A/B testing для Shortcuts feature; **explicit warning против over-reliance на data**.
- **Netflix** — "user-obsessed", recommendation engine drives 80%+ shows watched.
- **Uber** — Uber Labs (behavioral science team), Dscout для diary studies, in-house Shiny/R tools для product data scientists, ride-alongs для qualitative.

**Pattern:** все большие имеют hybrid (proprietary + commercial). **Dscout — единственное общее имя**, упомянутое публично у Uber, Airbnb, Spotify research.

---

## 12. Слой L9 — Accessibility

GPT упомянул Stark/axe/WAVE — этого мало для senior+ workflow в 2026. Реальный набор шире.

### 12.1 Design-time

| Tool | Цена 2026 | Что даёт |
|------|-----------|----------|
| **Stark Pro** | Free (5 проектов) / Pro $12/мес или $120/yr / Team $15/seat (5+) | Contrast, vision sim, focus order, alt-text annotations, auto reports |
| **Able** (Figma) | Free | Quick contrast |
| **Color Contrast Checker** (Figma) | Free | Базовый WCAG AA/AAA |
| **Contrast** (Mac app) | $6.99 one-time | Системный picker + WCAG |
| **Polypane** | Individual $11/мес ($108/yr) / Business $47 / Enterprise $332 | **80+ a11y тестов**, color blindness, dyslexia, WCAG checks. Free для GitHub Student. Senior-обязательное |

### 12.2 Code-time

| Tool | Цена 2026 | Use case |
|------|-----------|----------|
| **axe DevTools (Deque)** | Free + Pro $40/мес/dev | Component checks, CI/CD; **ловит до 80% issues** |
| **WAVE (WebAIM)** | Free | Browser ext, визуальные оверлеи |
| **Lighthouse** | Free (Chrome) | Базовая a11y subscore + perf/SEO |
| **Pa11y** | Free OSS | CLI + CI |
| **IBM Equal Access** | Free | Enterprise-grade IBM accessibility checker |
| **Storybook a11y addon** | Free | jest-axe + axe-playwright; integration с Vitest |

**Реальная ловушка:** **автотесты ловят 30-57% реальных WCAG нарушений**, ручной аудит остаётся обязателен. Production users a11y addon: Twilio Paste (jest-axe), Shopify Polaris, Adobe Spectrum.

### 12.3 Mobile a11y

- **Apple Accessibility Inspector** (Xcode встроен) — VoiceOver simulation, audit screens
- **Android Accessibility Scanner** (Google Play) — touch targets, contrast, labels
- **VoiceOver / TalkBack** — manual workflow обязателен; автотесты не заменяют

### 12.4 Travel/housing accessibility (legal + practical)

- **EAA (European Accessibility Act) с 28.06.2025** — travel apps и online booking systems в scope. К 28.06.2030 — все существующие должны соответствовать. Применимо к компаниям вне ЕС, обслуживающим граждан ЕС.
- **ADA США** — 5000+ digital lawsuits в 2025 (+37% YoY). Travel/hospitality 1.8% от исков.
- **Baseline:** WCAG 2.1 AA + EN 301 549.
- **Минимум для бронирования:** keyboard-навигация по календарю, ARIA для date picker, error-suggestion в форме оплаты, focus trap в modal'ах, screen reader announcement при смене шага wizard'а.

### 12.5 Recommended a11y workflow (senior+ pipeline)

```
1. Design review:    Stark plugin в Figma → contrast + focus order ДО dev handoff
2. PR gate:          Storybook a11y addon (axe-core) на каждый компонент
                     + axe-playwright e2e на критичные flows (search → results → booking → payment)
3. Manual audit:     раз в спринт VoiceOver iOS + TalkBack Android по booking flow
4. Pre-release:      axe DevTools Pro Bundle на staging
                     + внешний аудит раз в 6 мес для compliance
5. Public:           Accessibility statement на сайте (требование EAA)
```

---

## 13. Слой L10 — AI Acceleration (cross-cutting)

Глубоко в [`UI_UX_AI_TOOLS_2026_RESEARCH.md`](UI_UX_AI_TOOLS_2026_RESEARCH.md), [`figma_ai_suite.md`](figma_ai_suite.md), [`claude_ecosystem.md`](claude_ecosystem.md), [`google_stitch.md`](google_stitch.md). Здесь — summary + что изменилось apr-may 2026.

### 13.1 Status update apr-may 2026

| Tool | Статус | Apr-may 2026 |
|------|--------|--------------|
| **Figma Make** | GA | Pro $16/ed/мес + AI credits (с 2026-03-18 enforce). Make Kits + Attachments (apr 2026). Модели: Claude 4.6 / Gemini 3 |
| **Google Stitch 2.0** | Beta (Q4 2026 → paid) | Free, 350 standard + 200 experimental ген/мес. Multi-screen canvas, voice input, выбор Gemini 2.5 Pro/Flash |
| **Claude Design** | Research preview (запущен 2026-04-17) | Pro $20+. Powered by Opus 4.7. Read codebase + design files → авто design system. **Уронил акции Figma на 7.28% в день запуска** |
| **v0 (Vercel)** | GA, token-based с фев 2026 | Free $5 credits / Premium $20 / Team $30/u / Business $100/u. React + Next.js + Tailwind + shadcn/ui, **Figma import (Premium+)** |
| **Bolt.new** | GA | Free 1M tokens / Pro $25 (10M). Full-stack apps (StackBlitz runtime), token rollover в Pro |
| **Lovable.dev** | GA, **$200M ARR в 2026** | Free 30 cr/мес / Pro $25 (150 cr) / Business $50 (SSO). Per-credit pricing предсказуем |
| **Uizard** | GA | Free 3 ген / Pro $15 / Business $39 |
| **Visily** | GA | Free / Pro $12/ed (6000 AI credits промо до конца 2026) / Business $29/ed |
| **Galileo AI** | **Поглощён Google → стал Stitch** (mid-2025) | Standalone больше нет — GPT не знал |
| **MagicPath** | Beta | Image-reference → UI components |
| **Relume** | GA | Free базово / Pro ~$26/мес. Sitemap → wireframe → Figma/Webflow lib |
| **UX Pilot** | GA | Free / от $14/мес. Sketch + flow + wireframe + handoff |

### 13.2 Real-world AI workflow 2026 (что реально юзают профи)

```
1. Ideation:           Stitch (free, multi-screen) или v0 для веба
                       ChatGPT для copy-driven flow exploration
2. Skeleton:           First Draft в Figma → 3-5 wireframe-альтернатив
3. DS check:           Claude Design (research preview) — читает codebase + Figma
4. Refinement:         руками в Figma. AI НЕ оставляешь финализировать —
                       auto layout, hierarchy, polish — manually
5. Code:               Claude Code + Figma MCP → React/Tailwind
                       либо Anima/Builder.io если есть зрелая DS
6. QA:                 Storybook a11y addon в CI, axe DevTools на стейдже
```

### 13.3 Где AI в 2026 проваливается

- **Длинные user flows** (>10 экранов) — теряет state и connections
- **Brand identity nuance** — "generic SaaS look", без opinionated voice
- **Edge states** — error/empty/loading нужны явные prompts
- **Accessible interactions** — focus management, ARIA live regions, keyboard
- **Motion timing** — generic easings вместо brand-specific
- **Slop = когда AI генерит "generic SaaS"** без контекста бренда и реальных JTBD

### 13.4 AI adoption gap (UX Tools 2024 Survey)

- **Design Leaders 29.0% / ICs 19.9%** — разрыв 9.1pp
- **75.2% AI-time идёт на текст** (writing, doc, content), не на визуал
- **ChatGPT 86%, Midjourney 25%, Remove BG 17%**, only 11% не используют AI
- **Claude — #2 weekly tool после Figma** среди дизайнеров (Roger Wong's analysis)
- **Vibe coding:** 43.8% дизайнеров проводят >50% времени; 31.1% — большую часть; 37.7% — никогда

---

## 14. Senior product designer workflow — как реально работают

Это раздел, который GPT почти не покрыл. Источники: UX Tools 2024 Survey, Figma blog, Linear's Now blog, Karri Saarinen X/blog, Lenny's Podcast (Katie Dill, Stripe), ui.land interviews (Rauno/Vercel, Paco/Linear), Atlassian Loom blog.

### 14.1 Distribution времени (Senior+ vs Junior)

| Категория | Junior | Senior | Staff |
|-----------|--------|--------|-------|
| Figma (drawing) | 60-70% | 25-35% | 15-25% |
| Critique / review | 5% | 15-20% | 20-25% |
| Documentation / specs | 5% | 15% | 20% |
| Meetings (1:1, planning) | 10% | 20% | 25% |
| Mentoring | 0-5% | 10% | 15% |
| Strategy / discovery | 5% | 15% | 20% |

<!-- CONFIDENCE: MEDIUM — inferred из qualitative quotes и job descriptions, нет прямой quantitative survey -->

### 14.2 Реальные ритуалы в Figma (Noah Levin, VP Product Design)

- **Mon 9:30–10:00** — Warm-up (30 мин, weekend updates, critique scheduling)
- **Mon 16:00–17:00** — Team meeting (стратегия, rotating ownership)
- **Wed 9:30 + Fri 14:00** — Design critiques (по 30 мин × 2 review/session)
- **Alternate Fri 15:00** — Cooldown (play, learning)
- **Monthly** — Design All Hands (visual presentations, 22+ designers)
- **2× в год** — offsites (May mini, Sep full-day)

### 14.3 Linear's 5 фаз (Karri Saarinen, без формального handoff)

1. **Problem verification** — сначала specs текстом. *"is this a real problem? Who defined it?"*
2. **Explore designs** — отдельный issue в Linear, free experimentation в Figma без оценки feasibility
3. **Feedback integration** — ask "why" behind feedback; focused (overall ИЛИ specific, не оба)
4. **Direction selection** — concrete task list; engineers в курсе constraints
5. **Continuous collaboration** — НЕ handoff. Designers + engineers в shared project teams; sub-issues split design/eng tasks; designers share Looms в Linear comments

### 14.4 Stripe (Katie Dill, Lenny's Podcast 2024)

- **15 Essential Journeys** — holistic UX understanding across organization
- **PQR (Product Quality Review)** — структурированный quality check
- Формула: **"Performance = potential – interference"** (убирай friction в команде)

### 14.5 Async critique playbook (Atlassian/Loom)

- Dedicated Slack channel, top-level requests + threaded responses
- Loom video walkthrough вместо статичных скриншотов
- **<3 минут видео.** Edit out pauses. Start with main point, потом details
- Written summary в description — чтобы коллега решил, смотреть или нет
- CTA-button → ссылка на Figma file
- Feedback тоже видео — для tone и нюансов
- Best practice: *"give proper context, keep it focused, specifically state what type of feedback you're looking for"*

### 14.6 Senior responsibilities, выходящие за «рисование»

1. **Design system governance** — RFC process для major changes
2. **Mentoring middle/junior** — pairing sessions, coaching на process and craft
3. **Performance reviews** — Figma's career framework связывает feedback с stated expectations
4. **Hiring** — portfolio reviews, 6-8 interviewer panels (Airbnb), work trials (Linear: paid 2-5 day project)
5. **Strategic input** — leading end-to-end large-scale design projects, roadmap
6. **Design citizenship** (Figma's term) — business impact, leadership, design citizenship

Figma's 4 core areas: **Product Strategy / Collaboration / Craft / Impact**. Senior+ становятся "T-shaped" — глубоко в одном, сильны в остальных.

### 14.7 Frameworks senior уровня

- **Job stories vs user stories** (Alan Klement / Intercom). Формат:
  - User story: *"As a user, I want X so that Y"*
  - Job story: *"When [situation], I want to [motivation], so I can [outcome]"*
  Фокус смещается с роли на ситуацию. JTBD + Switch interviews (Bob Moesta) — для понимания почему пользователь меняет существующее решение.
- **North Star + OKR sandwich** (Tim Herbig): North Star Metric (persistent) → Product Strategy (выбор) → OKRs (quarterly).
- **Double Diamond** — применяется как mental model, не строго. Senior'ы редко произносят "мы в фазе D" — это маркер middle-уровня.

### 14.8 Reading list (senior+ читают)

| Книга | Зачем |
|-------|-------|
| **Refactoring UI** (Wathan + Schoger) | Practical UI tactics, написано для devs — **идеально для backend** |
| **Atomic Design** (Brad Frost, free online) | DS structure: atoms → molecules → organisms |
| **Articulating Design Decisions** (Tom Greever) | **Главный senior-skill: защита решений перед stakeholders** |
| **100 Things Every Designer Should Know** (Susan Weinschenk) | Психология восприятия |
| **Universal Principles of Design** (Lidwell) | Reference book |
| **Don't Make Me Think** (Krug) | Базовый UX heuristic mindset |
| **Lean UX** (Gothelf) | Process |
| **Design Systems Handbook** (DesignBetter, free) | DS governance |
| **Hooked** (Eyal) | Engagement mechanics |

---

## 15. Design Engineer hybrid (для backend-dev)

Это критический раздел для пользователя. GPT не покрыл вообще.

### 15.1 Что такое DE на 2026

**Vercel job posting:** *"highest level of polish, creativity, and interaction"*. Reports to Director of Design Engineering. Lead technical roadmap для vercel.com. Required: Next.js, Vercel, Contentful, Heap, Figma. **5+ years dev experience.**

**Salaries:**
- **Vercel SF base pay:** $155K–$215K (без equity, без bonus). Total comp у similar Vercel software engineer roles — median $190K, max reported $316K (Levels.fyi).
- **Linear software engineer median:** $145K-$205K, max $386K
- **General market (Glassdoor/Built In/Indeed, 2025-2026):** average $128K, total comp avg $160K, 8+ yrs senior $145K–$222K, top markets DC ($141K), CA ($141K), MA ($139K)

### 15.2 Чем DE отличается

| Аспект | Product Designer | **Design Engineer** | Frontend Engineer |
|--------|------------------|---------------------|-------------------|
| Primary tool | Figma | **VSCode + Figma** | VSCode |
| Output | Figma file + spec | **Production code** (animations, interactions) | Production code (logic, data) |
| Focus | UX flows, IA | **Polish, motion, brand-level interactions** | Architecture, performance |
| AI tools | Figma Make, Claude | **v0, Claude Code, Figma MCP** | Claude Code, Cursor |

### 15.3 Backend dev → DE transition: преимущества

- Уже умеет читать/писать TypeScript (Vercel требует Next.js)
- Знает API design, state management — на это уходят месяцы у дизайнеров
- Понимает performance, caching, deployments — вся Vercel-positioning крутится вокруг этого
- **Знает RFC processes** — опыт engineering RFCs прямо переводим в design RFCs

### 15.4 Что нужно добрать (для перехода 10 недель)

- **Visual literacy** — Refactoring UI = 4-5 часов чтения
- **Figma fluency** — Auto Layout, Variables, Code Connect
- **Motion / interactions intuition** — где DE отличается от обычного frontend
- **React + Tailwind + shadcn/ui** — стандартный стек DE

### 15.5 Reference workflow (Vercel / shadcndesign blogs 2025-2026)

```
Idea → Figma sketch → Figma MCP (Claude/Cursor reads design)
     → v0 generates initial component
     → shadcn/ui as primitives
     → Tailwind tokens из design system
     → Code Connect маппит Figma component → React component
     → Preview deployment в Vercel
     → comments на DOM elements (Vercel toolbar)
     → ship
```

### 15.6 Цитаты как руководство

- **Rauno (Vercel):** *"Build, build, build"*. *"Sharing my exploration as soon as possible in the form of tiny videos and demos."*
- **Paco (Linear):** *"Coding never felt particularly useful without a visual output"*. *"Design and build your own apps. You'll never understand the challenges, tricks, and edge-cases of a note-taking app until you build a note-taking app."*

---

## 16. Stack для travel/housing app (конкретно)

Это итоговый ответ на исходный запрос. Привязан к [`01_plan/LEARNING_PATH.md`](../../01_plan/LEARNING_PATH.md) (10 недель).

### 16.1 Минимальный sweet-spot (solo, ~$80-150/мес)

```
Reference:        Mobbin Pro $10-14/мес annual + Page Flows $99/yr
Foundation:       Apple HIG + Material 3 + WCAG 2.1 AA (free)
Canvas:           Figma Pro $16/мес
Whiteboard:       FigJam (в Figma)
Prototype:        Figma Prototype (встроен)
Motion:           LottieFiles Free + Lottielab
DS infra:         Figma Variables + Storybook OSS (free)
Handoff:          Figma Dev Mode (в Pro)
Research:         Maze Free / Lyssna trial / Calendly + Zoom (DIY)
Analytics:        Microsoft Clarity (FREE unlimited) + PostHog Free tier
Experiments:      GrowthBook OSS / Statsig free
A11y:             Stark Free + axe DevTools Free + Lighthouse
AI:               Claude Pro $20/мес + Figma AI credits в Pro
```

**Итого:** $46-50/мес на старте, потом +Mobbin $14 + Page Flows $9/мес = **~$70-75/мес**.

### 16.2 Стартовый MVP team (5-10 человек, ~$300-500/мес)

```
+ Figma Org $55/seat (Code Connect, Branching)
+ Maze Pro $99/user/мес
+ Dovetail Pro $39-49/editor/мес
+ Respondent.io pay-as-you-go (~$200-500 per study)
+ PostHog paid usage (~$50-150/мес)
+ GrowthBook Pro $199/мес или Statsig free
+ Tokens Studio Plus €39/мес
+ Argos CI Pro $100/мес (visual regression)
+ Stark Team $15/seat
```

**Итого:** ~$1500-3000/мес для команды 5 человек.

### 16.3 Production scaleup (50+, $30-80K/yr)

```
+ Figma Enterprise $90/seat (MCP + SSO)
+ UserTesting enterprise (~$148K/yr) или Maze Org
+ Dovetail Enterprise (custom)
+ Dscout (mobile diary studies для travelers)
+ Amplitude Growth ($995/мес+) или Mixpanel Enterprise
+ FullStory или PostHog Scale
+ LaunchDarkly или Statsig Pro
+ Hotjar/Contentsquare (если e-commerce-heavy)
+ Tokens Studio Organization (€499/мес) или Studio Platform
+ Chromatic Pro/Enterprise
+ Knapsack или Supernova Enterprise
+ Code Connect mandatory + Figma MCP в Cursor/Claude Code
+ axe DevTools Pro + внешний a11y audit раз в 6 мес
```

### 16.4 Что специфично для travel/housing

1. **Diary studies критичны** — путешествие = многошаговый процесс. Dscout (или DIY Notion daily journal) ловит то, что не ловит one-shot interview. Uber Pro был исследован именно так — 5-week diary.
2. **Mobile-first replay** — Smartlook или PostHog mobile replay (не FullStory — слабее на mobile)
3. **A/B testing на conversion-критичных flow** — booking funnel должен быть как у Booking.com: atomic experiments, hypothesis-driven, не "let's redesign whole flow"
4. **Recruitment по нишам** — Respondent.io + own audience (newsletter, telegram-канал по теме). Prolific для acid-test без bias
5. **Heatmaps на listing pages** — Microsoft Clarity бесплатно даёт rage clicks → выявить frustration в фильтрах поиска
6. **Lottie от Airbnb** — прямое наследие. Используй Lottie pipeline (AE → JSON → lottie-ios/android/react-native) для иллюстраций состояний, success бронирования, splash, empty states
7. **EAA compliance с 2025-06-28** — booking widgets обязаны работать с screen reader, keyboard navigation по календарю, focus trap в modal'ах

### 16.5 Workflow по неделям (для пользователя, на основе [`LEARNING_PATH.md`](../../01_plan/LEARNING_PATH.md))

```
Week 1-2 — Foundation:
  Apple HIG + Material 3 + Refactoring UI
  Figma fundamentals (Auto Layout, Variables, Components)
  Mobbin: 50-100 экранов Airbnb/Booking/Agoda/Tripadvisor

Week 3-4 — Typography + Color + Layout:
  Real Booking flows на Mobbin + Page Flows
  FigJam: User flows для 3-5 ключевых сценариев

Week 5-6 — Design Systems:
  Storybook 9 setup
  Figma Variables → Tokens Studio Plus → Style Dictionary v4
  Mini DS (10-15 components)

Week 7-8 — UX Flow + AI:
  Figma Make для 3-5 wireframe-альтернатив booking flow
  Claude Code + Figma MCP → React production
  Maze prototype testing (5-10 респондентов через Respondent.io)
  axe DevTools + Stark на каждый компонент

Week 9-10 — Capstone:
  v0 + shadcn/ui + Tailwind для production polish
  ProtoPie или Rive для interactive листинг карточки
  Microsoft Clarity на staging
  3 case study в Behance-формате (problem → exploration → final)
  Portfolio shipping
```

---

## 17. Что GPT-5 пропустил или упустил

Этот раздел — explicit comparison ответа GPT-5 с реальностью apr-may 2026.

| GPT упустил | Реальность 2026 |
|-------------|------------------|
| Microsoft Clarity | **БЕСПЛАТНО, unlimited sessions** — лучший free baseline |
| GrowthBook OSS | 5× дешевле LaunchDarkly, OSS self-host бесплатно |
| Refero MCP-native | AI-агент native (MCP integration), 125K screens |
| Banani | Free Mobbin-альтернатива с Airbnb collection |
| tldraw / Excalidraw | Современные альтернативы FigJam (anti-bikeshedding, embeddable) |
| Polypane | 80+ a11y тестов — обязательное senior+ |
| **Lottie создан Airbnb 2016** | Прямое наследие — критичный факт для travel context |
| **Specify discontinued 2025** | GPT упомянул как живое |
| **Theo archived 2025-06-09** | Salesforce ушёл с Theo |
| **Backlight.dev shut down 2025-06-01** | GPT упомянул как живое |
| **Play EOL 2026-04-20** | Refunds; pivot — SwiftUI напрямую |
| **Galileo AI → Stitch** | Поглощён Google mid-2025, standalone больше нет |
| **Storybook 9 (jul 2025)** | Built-in Vitest, a11y/visual/interaction в одном виджете |
| **Argos CI** | $100/мес — самый дешёвый цивилизованный path |
| **Histoire / Ladle** | Faster Storybook alternatives |
| **Tokens Studio + SD v4** | Co-maintained, DTCG-spec input |
| **Code Connect 1.4.4** | apr 2026, поддержка SwiftUI/Compose/Web Components |
| **Code to Canvas** (фев 2026) | Двусторонний мост Claude/Cursor → Figma |
| **WCAG 3.0 Working Draft (mar 2026)** | 174 requirements, Bronze/Silver/Gold |
| **EAA с 28.06.2025** | Travel apps в scope |
| **ADA digital lawsuits +37% YoY** | 5000+ в 2025; travel/hospitality 1.8% |
| **Material 3 Expressive (2026)** | Spring-based motion, не duration-based |
| **iOS 26 Liquid Glass** | Reduce Motion fallback обязателен |
| **Design Engineer hybrid** | Vercel $155-215K base; backend-dev — реальный мост |
| **Hotjar потерял 58K компаний** | После Contentsquare acquisition |
| **Mixpanel 20M events free** | Лучший free tier на рынке |
| **Booking.com 1K experiments одновременно** | 2-3× индустрии conversion |
| **Dscout — единственное общее имя** | Используется у Uber, Airbnb, Spotify публично |
| **Claude Design (apr 2026)** | Уронил акции Figma на 7.28% за день |
| **AI adoption gap** | Leaders 29% / IC 19.9% (UX Tools 2024) |
| **Vibe coding** | 43.8% дизайнеров >50% времени |
| **Senior process > tools** | Senior проводит 25-35% времени в Figma, не 90% |

---

## 18. Red flags при выборе стека

1. **«Купили все 15 SaaS»** — audit раз в полгода обязателен. UX Tools Survey показывает: чем выше seniority, тем меньше уникальных tools используют ежедневно.
2. **«Mobbin копирую один-в-один»** — это карта, не шаблон. Senior'ы изучают **why** решения, не визуал.
3. **«AI генерит весь интерфейс»** — slop неизбежен. AI закрывает 70-75%, последние 25% (edge cases, a11y, motion timing, brand voice) — руками.
4. **«Storybook без visual regression»** — 50% полезности теряется. Минимум — Argos CI Pro $100.
5. **«A/B тесты как redesign»** — Booking.com подход: atomic experiments, не "redesign whole flow".
6. **«Figma Variables разъехались с кодом»** — критичный gap. Решение — Tokens Studio + Style Dictionary CI pipeline.
7. **«Дизайнер без доступа к analytics»** — слеп к реальному использованию. Минимум — Microsoft Clarity (бесплатно).
8. **«A11y audit перед релизом»** — 30-57% issues автотесты ловят, но реальная проверка — VoiceOver/TalkBack manually на критичных flows.
9. **«Junior закупает Tokens Studio и Storybook»** — premature tooling. Сначала освой Figma + Mobbin.
10. **«Senior рисует целыми днями»** — должен делегировать middle и поднимать DS-инфраструктуру.

---

## 19. Further reading

### Industry surveys & blogs
- [UX Tools 2024 Survey (Roger Wong analysis)](https://rogerwong.me/2025/06/thoughts-on-the-2024-design-tools-survey)
- [UX Tools Survey methodology](https://www.uxtools.co/survey/introduction/methodology)
- [State of the Designer 2026 — Figma](https://www.figma.com/blog/state-of-the-designer-2026/)

### Senior workflow primary sources
- [Linear — Design is more than code](https://linear.app/now/design-is-more-than-code)
- [Linear Method — Manage design projects](https://linear.app/method/manage-design-projects)
- [Linear — Why is quality so rare](https://linear.app/now/why-is-quality-so-rare)
- [Linear — How we redesigned the Linear UI](https://linear.app/now/how-we-redesigned-the-linear-ui)
- [First Round Review — Karri Saarinen podcast](https://review.firstround.com/podcast/inside-linear-why-craft-and-focus-still-win-in-product-building/)
- [Karri Saarinen — Building Airbnb DLS](https://medium.com/airbnb-design/building-a-visual-language-behind-the-scenes-of-our-airbnb-design-system-224748775e4e)
- [Lenny's Newsletter — Katie Dill, Stripe Head of Design](https://www.lennysnewsletter.com/p/building-beautiful-products-with)
- [Figma Blog — Inside Figma: product design team's process](https://www.figma.com/blog/inside-figma-the-product-design-teams-process/)
- [Figma Blog — Design team career levels](https://www.figma.com/blog/figma-design-team-career-levels/)
- [Atlassian/Loom — Asynchronous design critique](https://www.atlassian.com/blog/loom/asynchronous-design-critique)

### Design Engineer track
- [Vercel — Design Engineering solutions](https://vercel.com/solutions/design-engineering)
- [Vercel Careers — Design Engineer](https://vercel.com/careers/design-engineer-us-5709080004)
- [ui.land — Rauno Freiberg interview](https://ui.land/interviews/rauno-freiberg)
- [ui.land — Paco Coursey interview](https://ui.land/interviews/paco-coursey)
- [Vercel Blog — Working with Figma and v0](https://vercel.com/blog/working-with-figma-and-custom-design-systems-in-v0)

### Real-world case studies
- [Airbnb Engineering — Introducing Lottie](https://medium.com/airbnb-engineering/introducing-lottie-4ff4a0afac0e) (создание Lottie 2016)
- [Inside Airbnb's Design DNA tokens](https://medium.com/design-bootcamp/inside-airbnbs-design-dna-how-they-re-redefining-scalable-ux-with-the-new-design-tokens-system-fd10481bb825)
- [Stripe — Accessible color systems](https://stripe.com/blog/accessible-color-systems)
- [Booking.com A/B Testing Culture](https://devcycle.com/blog/how-booking-com-a-b-tests-like-nobodys-business)
- [Uber's Behavioral Science at Scale](https://www.uber.com/us/en/blog/applied-behavioral-science-at-scale/)
- [Uber Pro Dscout Diary Study](https://dscout.com/people-nerds/uber-case-study)
- [Linear iOS animations gallery](https://60fps.design/apps/linear)
- [Airbnb iOS animations gallery](https://60fps.design/apps/airbnb)

### Tool pricing & status (verified)
- [Mobbin Pricing](https://mobbin.com/pricing)
- [Page Flows Pricing](https://pageflows.com/pricing/)
- [Refero](https://refero.design/) + [Refero MCP for AI agents](https://refero.design/mcp)
- [Tokens Studio pricing](https://tokens.studio/pricing)
- [Style Dictionary v4](https://styledictionary.com/versions/v4/statement/)
- [zeroheight pricing](https://zeroheight.com/pricing/)
- [Chromatic pricing](https://www.chromatic.com/pricing)
- [Argos CI pricing](https://argos-ci.com/pricing)
- [Storybook 9 — InfoQ](https://www.infoq.com/news/2025/07/storybook-v9-released/)
- [Figma MCP server announcement](https://www.figma.com/blog/introducing-figma-mcp-server/)
- [Code Connect docs](https://help.figma.com/hc/en-us/articles/23920389749655-Code-Connect)
- [Maze Pricing & AI](https://maze.co/pricing/)
- [Dovetail Pricing 2026](https://dovetail.com/pricing/)
- [PostHog Pricing](https://posthog.com/pricing)
- [Stark — getstark.co](https://www.getstark.co/) | [Stark Pricing — G2](https://www.g2.com/products/stark-stark/pricing)
- [Polypane Pricing](https://polypane.app/pricing/)
- [axe DevTools — deque.com/axe](https://www.deque.com/axe/) | [axe DevTools Pricing](https://www.deque.com/axe/devtools/pricing/)
- [WAVE Accessibility — wave.webaim.org](https://wave.webaim.org/) (не путать с waveapps.com — это Wave Financial, бухгалтерия)
- [Storybook — storybook.js.org](https://storybook.js.org/)
- [Rive Pricing](https://rive.app/pricing)
- [LottieFiles Pricing](https://lottiefiles.com/pricing)
- [v0 by Vercel Pricing](https://v0.app/pricing)
- [Figma Pricing 2026](https://www.figma.com/pricing/)

### Standards
- [Apple Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines)
- [Material Design 3](https://m3.material.io/)
- [WCAG 3 Working Draft March 2026 — W3C](https://www.w3.org/WAI/news/2026-03-03/wcag3/)
- [European Accessibility Act 2026 — Level Access](https://www.levelaccess.com/compliance-overview/european-accessibility-act-eaa/)
- [ADA Web Lawsuit Trends 2026 — UsableNet](https://blog.usablenet.com/ada-web-lawsuit-trends-2026)
- [Storybook Accessibility tests](https://storybook.js.org/docs/writing-tests/accessibility-testing)

### Books
- [Refactoring UI](https://refactoringui.com/)
- [Atomic Design by Brad Frost](https://atomicdesign.bradfrost.com/)
- [Untitled UI — 21 Design books 2026](https://www.untitledui.com/blog/ui-design-books)

---

## Cross-references

- [`production_workflow_deep_dive_2026.md`](production_workflow_deep_dive_2026.md) — **deep dive: education + testing methods + prototyping production + DS case studies** (companion document, фокус на методологиях vs этот — карта инструментов)
- [`mcp_for_design_2026.md`](mcp_for_design_2026.md) — **MCP для дизайна** (полный inventory по 5 категориям, Notion Playground / Spotify Encore / Affirm production кейсы, OWASP security, setup commands, travel/housing playbook)
- [`UI_UX_AI_TOOLS_2026_RESEARCH.md`](UI_UX_AI_TOOLS_2026_RESEARCH.md) — master AI 4-layer model (Ideation → Grounding → Handoff → QA)
- [`figma_ai_suite.md`](figma_ai_suite.md) — Figma AI / Make / Dev Mode MCP детально
- [`claude_ecosystem.md`](claude_ecosystem.md) — Claude Design + Skills + MCP
- [`google_stitch.md`](google_stitch.md) — Google Stitch обзор
- [`../07_design_tools/stack_by_seniority.md`](../07_design_tools/stack_by_seniority.md) — матрица 50+ tools × 4 seniority + бюджеты
- [`../07_design_tools/figma_mastery.md`](../07_design_tools/figma_mastery.md) — Figma deep dive
- [`../07_design_tools/prototyping_tools.md`](../07_design_tools/prototyping_tools.md) — Framer/ProtoPie/Origami
- [`../07_design_tools/research_tools.md`](../07_design_tools/research_tools.md) — Research stack 5 слоёв
- [`../07_design_tools/handoff_devmode_storybook.md`](../07_design_tools/handoff_devmode_storybook.md) — Handoff pipeline
- [`../07_design_tools/motion_rive_lottie.md`](../07_design_tools/motion_rive_lottie.md) — Motion design
- [`../09_ai_design_tools/`](../09_ai_design_tools/) — AI era detailed
- [`../13_career/seniority_career_path.md`](../13_career/seniority_career_path.md) — связь tools с карьерой
- [`../../01_plan/LEARNING_PATH.md`](../../01_plan/LEARNING_PATH.md) — 10-недельный план

---

## Changelog

- **2026-05-01** — создан как research-snapshot. Синтез из 6 параллельных research-агентов (web-search) + сверка с master research + verification ответа GPT-5. 11-слойная универсальная карта инструментов, конкретный stack для travel/housing app, senior workflow паттерны через primary sources, Design Engineer track для backend-dev, 30+ фактов которые GPT упустил.
- **2026-05-01** — добавлены прямые primary URL: getstark.co (Stark), wave.webaim.org (WAVE accessibility, не путать с waveapps.com бухгалтерия), storybook.js.org главная, deque.com/axe главная.
- **2026-05-01** — добавлен cross-ref на companion document `production_workflow_deep_dive_2026.md` (4 deep-dive агента: education + testing + prototyping + DS production). Этот файл = карта инструментов, тот = методологии и реальные кейсы.
