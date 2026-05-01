# 05 — Branding и Identity

## TL;DR

Brand ≠ logo. Brand = система: logo + wordmark + color + type + voice + motion + imagery + behavior + values. Логотип — самый видимый артефакт, не самый важный. Brand guidelines (Mailchimp, Slack, Figma — публичные эталоны) описывают use rules + don'ts. Логодизайн — не специальность Product Designer, но базовые принципы (mark, wordmark, typography logo) знать обязательно. Brand voice — voice chart (formal-casual, serious-playful, etc). В product UI brand виден на onboarding / marketing / empty states; уходит на задний план в repeated use. Rebrand оправдан при positioning shift, M&A, scaling beyond founders, или когда brand не масштабируется. Tobias van Schneider, Michael Johnson — современные референсы.

---

## 1. Что такое brand (полный объём)

Brand — это **обещание** компании пользователю, выраженное всеми точками контакта.

Marty Neumeier (The Brand Gap, 2003): «A brand is a person's gut feeling about a product, service, or company.»

### 1.1 Из чего brand состоит

```
Strategic level (invisible)
├── Mission, vision, values
├── Positioning (vs competitors)
├── Audience (who, what they care about)
├── Personality (если бы brand был человеком)
└── Promise (что обещаем delivered consistently)

Verbal identity
├── Name (chosen / coined)
├── Tagline / slogan
├── Voice (tone of writing)
├── Vocabulary (what words to use / avoid)
└── Stories (origin, customer)

Visual identity (most visible)
├── Logo (mark + wordmark)
├── Color palette (primary + secondary + neutrals)
├── Typography (display + body + system)
├── Imagery (photography style, illustration)
├── Iconography
├── Motion principles
├── Layout / grid principles
└── 3D / spatial (если applicable)

Experience identity
├── Product UI behavior
├── Service touchpoints
├── Customer support tone
├── Onboarding patterns
├── Notifications style
└── Office / packaging / merch (если physical)
```

### 1.2 Backend-параллель

Brand как API contract. Logo = endpoint URL (visible). Voice = response format. Color/type = response headers. Strategy = SLA. Поменяешь contract без notice — клиенты сломаются. Поменяешь implementation тихо — никто не заметит.

---

## 2. Brand vs identity vs logo

Эти термины путают. Различие:

- **Brand** — gut feeling, perception, всё что в уме клиента
- **Identity** — visible artifacts, designed expression of brand (logo, color, type, etc.)
- **Logo** — один artifact internal to identity

Brand → Identity → Logo (matryoshka, от широкого к узкому).

Когда говорят «нужен новый brand» — обычно нужен новый logo (косметический). Когда говорят «давайте сделаем rebrand» — может потребоваться от нового logo до полной reposition.

---

## 3. Brand system

Современная brand identity — не один лист с логотипом, а **система**.

### 3.1 Logo

- **Wordmark** — текст-only logo (Coca-Cola, Google, FedEx)
- **Lettermark / monogram** — initials (HBO, IBM, NASA)
- **Pictorial mark / icon** — recognizable symbol (Apple, Twitter bird, Nike swoosh)
- **Abstract mark** — non-representational (Adidas, Nike swoosh — debate)
- **Combination mark** — logo + wordmark (most companies)
- **Emblem** — text внутри symbol (Starbucks, Harley-Davidson)
- **Mascot** — character (KFC Colonel, Pringles)

**Modern trend (2010+):** geometric simplification — Airbnb, Slack, Pinterest все делали редизайн в сторону simpler. Reason: scales — favicon (16px) до billboard.

### 3.2 Color system

Brand colors — три слоя:
- **Primary**: 1–2 цвета, главный brand association
- **Secondary**: 2–4 цвета, поддерживают
- **Neutrals**: greys + black + white
- **Functional / semantic**: success / warning / error / info — могут переопределять brand colors в product UI

Цветов лучше меньше (Slack: ~3 brand + neutrals; Figma: red + black + white до недавнего, теперь палитра шире).

См. [`../04_ui_design/02_color_theory.md`](../04_ui_design/02_color_theory.md).

### 3.3 Typography

- **Display / brand typeface**: для logo, headlines, marketing — distinctive
- **Body typeface**: для long-form text — readable
- **System / mono**: для code, data — Fira Code, JetBrains Mono
- **Web font** vs **system font**: trade-off identity vs performance

Часто компании используют **custom typeface** (Apple SF, Google Product Sans, Airbnb Cereal, Spotify Circular, Stripe Sohne) — strong identity differentiator.

См. [`../04_ui_design/01_typography.md`](../04_ui_design/01_typography.md).

### 3.4 Voice

Voice — не «как говорим», а «как звучим». Часть brand, не tactical copywriting.

Mailchimp дал термин **voice chart** mainstream. Структура:

```
| Attribute       | This       | Not that      |
|-----------------|------------|---------------|
| Sense of humor  | Dry, witty | Slapstick     |
| Formality       | Casual     | Stuffy / corp |
| Authority       | Confident  | Bossy         |
| Inclusivity     | Welcoming  | Cliquey       |
```

Plus do's and don'ts examples per attribute.

### 3.5 Motion

Brand motion principles — как elements двигаются. Часто игнорируется.

- **Easing**: linear vs ease-in-out vs custom cubic-bezier
- **Duration**: fast (100ms) vs leisurely (400ms)
- **Choreography**: что появляется первым, что последним
- **Personality**: bouncy vs smooth vs sharp

Apple, Google Material 3 имеют specific motion specs. Smaller brands часто без motion guidance — проблема.

### 3.6 Imagery

- **Photography style**: studio vs candid, natural light, color grading, subject diversity, framing rules
- **Illustration style**: flat, isometric, hand-drawn, abstract — consistent
- **Stock vs custom**: stock OK для startup, custom для scale
- **Diversity guidelines**: representation matters — explicit rules в guidelines

### 3.7 Iconography

- **Custom set** vs **library** (Lucide, Phosphor, Iconoir, Heroicons)
- **Style**: outlined vs filled, weight, corner radius
- **Grid**: 24px / 20px / 16px sizes
- **Naming**: predictable patterns

См. [`../04_ui_design/05_iconography_imagery.md`](../04_ui_design/05_iconography_imagery.md).

---

## 4. Brand guidelines / brand book

Артефакт, документирующий brand system. Audience: внутренние teams + external partners (agencies, vendors).

### 4.1 Структура (стандартная)

1. **Brand strategy**: mission, values, positioning, audience
2. **Verbal identity**: voice, tone, vocabulary, examples
3. **Logo**: variants, sizing, clear space, do/don'ts
4. **Color**: palette, hex/rgb/cmyk/pantone, usage, ratios
5. **Typography**: typefaces, hierarchy, sizes, web fallbacks
6. **Imagery**: photography, illustration rules, examples
7. **Iconography**: set, sizes, usage
8. **Motion**: principles, easing, durations, examples
9. **Layout**: grids, spacing, composition rules
10. **Applications**: web, mobile, print, packaging, social, advertising
11. **Don'ts gallery**: misuse examples to avoid

### 4.2 Format

- **PDF** — традиционно (corporate)
- **Microsite** — modern (Mailchimp, Slack, Figma делают public)
- **Notion** — internal common
- **zeroheight** — связан с design system (см. [`../05_design_systems/04_documentation_governance.md`](../05_design_systems/04_documentation_governance.md))
- **Figma file** — for designers internal

### 4.3 Публичные эталоны для изучения

- **Mailchimp Content Style Guide** — [styleguide.mailchimp.com](https://styleguide.mailchimp.com) — caнинская работа в области voice
- **Slack Brand Guidelines** — [slack.com/media-kit](https://slack.com/media-kit)
- **Figma Brand** — [figma.com/community/file/1132495945544102567](https://www.figma.com/community/) (Figma's brand kit)
- **Atlassian Design** — [atlassian.design/foundations/brand](https://atlassian.design/) — brand + design system together
- **GitHub Logos** — [github.com/logos](https://github.com/logos)
- **Stripe Brand** — [stripe.com/newsroom/brand-and-trademarks](https://stripe.com/about/brand)
- **NASA Graphics Standards Manual (1976)** — historic, classic, [nasa.gov/wp-content/uploads/2023/09/nasa-graphics-manual-nhb-1430-2-jan-1976.pdf]
- **MIT Identity** — academic example

---

## 5. Logo design — basics для Product Designer

Это не специальность Product Designer, но базовое понимание обязательно (defending design, briefing logo designer, evaluating proposals).

### 5.1 Хороший logo

- **Simple** — works at 16px favicon и на billboard
- **Memorable** — после 3 секунд forgettable = fail
- **Timeless** — не обязательно trendy (no Comic Sans)
- **Versatile** — works в color и monochrome, на light и dark backgrounds
- **Appropriate** — fits industry / audience (юрфирма ≠ детский магазин)
- **Original** — distinct from competitors (research existing marks)

### 5.2 Process

1. **Discovery**: brand strategy, audience, competitors
2. **Sketching**: 50–100 idea sketches на бумаге (быстро, dirty)
3. **Refinement**: 5–10 vector concepts (Illustrator / Figma)
4. **Presentation**: 2–3 to client с rationale
5. **Refinement**: based on feedback
6. **Variants**: horizontal, stacked, mark-only, monochrome, inverse
7. **Delivery**: SVG, PNG@1x/2x/3x, PDF, EPS, ICO favicon

### 5.3 Logo file deliverables

- SVG — primary, scalable, web
- PDF — print
- PNG — raster fallback (3 sizes)
- ICO / Apple Touch Icon — favicon
- EPS — legacy print partners
- Source AI / FIG — editable original

### 5.4 Naming convention

```
brand-logo-primary.svg
brand-logo-stacked.svg
brand-logo-mark.svg
brand-logo-mono-light.svg  (white, для dark bg)
brand-logo-mono-dark.svg   (black, для light bg)
brand-logo-on-image.svg    (special variant)
```

---

## 6. Brand voice — глубже

Voice — продолжение personality. Tone — модуляция voice в situation.

### 6.1 Voice chart (Mailchimp pattern)

```
| Attribute        | Brand voice       |
|------------------|-------------------|
| Personality      | Friendly expert   |
| Sense of humor   | Wry, occasional   |
| Formality        | Casual but capable|
| Authority        | Earned, not loud  |
```

### 6.2 Tone modulation

Same brand, different situations:
- Marketing email — energetic
- Product onboarding — supportive
- Error message — apologetic + helpful
- Documentation — neutral, precise
- Customer support response — empathetic
- Sales pitch — confident

Brand voice constant; tone adapts.

### 6.3 Microcopy = brand expression

UI text — не просто labels. Brand живёт в каждом empty state, error, button label.

«Submit» vs «Get started» vs «Let's go» — все три могут быть «correct», но один соответствует brand voice.

См. [`../03_ux_design/05_forms_inputs.md`](../03_ux_design/05_forms_inputs.md) и [`../03_ux_design/06_empty_error_loading_states.md`](../03_ux_design/06_empty_error_loading_states.md).

### 6.4 Examples

- **Mailchimp**: friendly, witty («Send a campaign» с confetti)
- **Slack**: casual, helpful («Knock knock! …»)
- **Stripe**: precise, professional («Charge created. View receipt.»)
- **Notion**: minimalist, neutral («Untitled»)
- **Linear**: direct, confident, no fluff
- **Discord**: playful, internet-savvy

---

## 7. Brand в product UI

Когда brand виден vs когда уходит на задний план.

### 7.1 Brand-forward moments

- **Marketing pages** — full brand expression (color, type, imagery, voice)
- **Auth screens** (login, signup) — first impression, brand visible
- **Onboarding** — guided experience, brand voice + visual
- **Empty states** — opportunity для personality
- **Loading screens / splash** — branded
- **Notifications** — voice expression
- **Help / support** — voice + (often) brand mascot/illustration

### 7.2 Brand-backgrounded moments

- **Daily-use product UI** — content > brand chrome
- **Tables, dashboards** — функциональность > decoration
- **Forms** — clarity > brand
- **Settings** — utilitarian
- **Error / debug** — neutral, не cute

### 7.3 Правило

- High-frequency UI = brand minimal (chrome subtle, content focus)
- Low-frequency or first-time UI = brand maximal (impression, affinity)

Notion отлично делает: workspace UI — brand-light (черное на белом, минимум). Marketing — brand-heavy (illustrations, colors).

---

## 8. Rebrand — когда оправдан

Rebrand — expensive, risky. Делать, когда:

### 8.1 Valid reasons

- **Strategic positioning shift** — компания таргетируется на другой сегмент / vertical
- **M&A** — merger требует unified brand
- **Audience evolution** — original audience grew, brand чувствуется outdated
- **Visual identity не масштабируется** — logo не работает digitally / multi-product
- **Negative association** — bad PR, scandal, recovery
- **Internal misalignment** — old brand не отражает кто компания now (10x growth, new culture)
- **Tech/category shift** — был print, стал digital (или mobile, or AI)

### 8.2 Bad reasons

- «Чувствую, что нужен refresh» — без strategic basis
- New CEO wants signature
- Конкурент redesigned
- Trends (cycle: Gilroy ↔ serif ↔ wordmark)

### 8.3 Levels of rebrand

- **Refresh**: minor logo cleanup, palette tune, type update — quarterly normal
- **Evolution**: same essence, modernized — every 5–10 years
- **Revolution**: new name, new everything — rare, traumatic

### 8.4 Famous rebrands

- **Slack 2019** — old colorful pinwheel → restrained primary mark (modernization)
- **Airbnb 2014** — Bélo symbol launch (positioning)
- **Pepsi 2008** — circle redesign ($1M, mocked publicly)
- **Mastercard 2016** — minimalist iteration
- **Burberry 2018 → 2023** — sans-serif → back to serif (course correction)
- **Twitter → X 2023** — high-risk rebrand, debated outcomes
- **Pinterest 2017** — script wordmark refinement
- **Gap 2010** — week-long disaster, reverted

### 8.5 Rebrand process

1. **Discovery / audit**: current state, where breaks
2. **Strategy**: positioning, audience, attributes
3. **Identity exploration**: 3–5 directions
4. **Refinement**: chosen direction → full system
5. **Rollout planning**: phased (web first, app, print, signage)
6. **Internal launch**: train teams, distribute assets
7. **External launch**: announcement, press, customer comms
8. **Adoption monitoring**: 6–12 months feedback

---

## 9. Tools

| Задача | Tool |
|--------|------|
| **Logo / vector** | Adobe Illustrator, Figma, Affinity Designer, Sketch |
| **Brand book authoring** | Figma + Notion / zeroheight |
| **Color exploration** | Coolors, Color.adobe, Khroma (AI-based) |
| **Type pairing** | FontPair, Typewolf, Google Fonts |
| **Mood boards** | Figma, Milanote, Pinterest, Are.na |
| **Logo presentation mockups** | Mockup World, Anthony Boyd Graphics, Mr Mockup |
| **Brand guidelines hosting** | Frontify, Brandfolder, Notion, custom site |
| **Asset DAM** | Bynder, Frontify, Brandfolder, Google Drive (small teams) |

---

## 10. Red flags

1. **«Brand = logo»** — клиент платит $10k за logo и считает done
2. **Trends-driven design** — Gotham → Inter → Söhne — copy текущей моды без strategy
3. **Cleverness over clarity** — символ «понятен только дизайнеру» (юзер видит fork в circle, не понимает that's a "f")
4. **Inconsistent application** — guidelines написаны, не следуются
5. **No motion principles** — brand visual ok, но animation хаотична
6. **Stock photography в premium brand** — instant cheapness
7. **Voice chart есть, copy не следует** — content team не знает / не уважает
8. **Логотип в 12 вариантах без правил** — каждая команда выбирает свой
9. **Color palette из 25 цветов** — нет hierarchy, любой можно использовать
10. **«Modernize»» = sans-serif всё** — потеря identity ради trend
11. **Rebrand без user research** — ребрендим то, что users любили
12. **Гайдлайны не updateются** — outdated год, новый designer добавляет своё
13. **No accessibility в brand colors** — primary brand cannot meet contrast 4.5:1
14. **Brand designer и Product designer не общаются** — UI не отражает brand

---

## 11. Карьера в branding

Branding — обычно отдельная роль (Brand Designer, Identity Designer) или специализация Studio (Pentagram, Collins, COLLINS, Wolff Olins, Landor, Interbrand).

### 11.1 Pure branding career

- Studios: Pentagram, Wolff Olins, Collins, Mucho, &Walsh, Bond, Mucca
- In-house brand teams: Apple, Google, Spotify, Airbnb
- Freelance: один из самых fragmented design markets

### 11.2 Product Designer + brand awareness

Хороший Product Designer:
- Знает brand guidelines своей компании
- Применяет voice в microcopy
- Работает с brand designer для onboarding / marketing surfaces
- Не делает brand work в одиночку — collaborates

См. [`../11_career/04_seniority_career_path.md`](../11_career/04_seniority_career_path.md).

---

## 12. Further reading

- [Marty Neumeier — The Brand Gap](https://www.amazon.com/Brand-Gap-Distance-Strategy-Design/dp/0321348109) — каноничная книга, тонкая
- [Michael Johnson — Branding: In Five and a Half Steps](https://thamesandhudson.com/branding-9780500518960) — practical process
- [Tobias van Schneider — DESK magazine](https://www.vanschneider.com/) — современный дизайнер, образовательный контент
- [Mailchimp Content Style Guide](https://styleguide.mailchimp.com) — voice-chart источник
- [Slack Brand Guidelines](https://slack.com/media-kit)
- [Atlassian Design Brand](https://atlassian.design/foundations/brand)
- [Brand New (Underconsideration)](https://www.underconsideration.com/brandnew/) — daily logo redesign critique
- [Logo Design Love — David Airey](https://www.logodesignlove.com/) — blog + book
- [Creative Review](https://www.creativereview.co.uk/) — UK design magazine
- [It's Nice That](https://www.itsnicethat.com/) — visual identity inspiration
- [Eye Magazine](https://www.eyemagazine.com/) — graphic design serious
- [Print Magazine — Brand Identity](https://www.printmag.com/category/branding/)
- [BP&O (Brand New Project)](https://bpando.org/) — brand process showcases
- [Airbnb Design (Medium)](https://medium.com/airbnb-design) — in-house perspective
- [Spotify Design](https://spotify.design/) — brand + product

---

## Cross-references

- [`../04_ui_design/01_typography.md`](../04_ui_design/01_typography.md) — type as identity
- [`../04_ui_design/02_color_theory.md`](../04_ui_design/02_color_theory.md) — palette construction
- [`../04_ui_design/05_iconography_imagery.md`](../04_ui_design/05_iconography_imagery.md) — icon systems, photography
- [`../04_ui_design/06_design_principles.md`](../04_ui_design/06_design_principles.md) — visual principles intersect brand
- [`../05_design_systems/04_documentation_governance.md`](../05_design_systems/04_documentation_governance.md) — brand book + DS docs together
- [`../03_ux_design/05_forms_inputs.md`](../03_ux_design/05_forms_inputs.md) — voice in microcopy
- [`../03_ux_design/06_empty_error_loading_states.md`](../03_ux_design/06_empty_error_loading_states.md) — voice in edge states

---

## Changelog

- **2026-04-20** — создан как часть roadmap/10_specializations. Структура: brand vs identity vs logo, brand system (logo/color/type/voice/motion/imagery), guidelines, logo basics, voice chart, brand в product UI, rebrand criteria, tools, references.
