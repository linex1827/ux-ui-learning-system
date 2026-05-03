# GOV.UK Design System: government services, accessibility-first

## TL;DR

GOV.UK Design System — публичный DS для UK central government services, поддерживается Government Digital Service (GDS) с командой ~ 15 человек. Основан на progressive enhancement (HTML/CSS/JS), Nunjucks templates, Sass styling, **WCAG 2.1 AA по умолчанию**. Уникальный для DS-индустрии: **patterns вынесены equal с components** — 30+ service patterns (ask user for address, name, NIN; help users to verify email, recover from errors). Federated governance — cross-government Working Group, public RFC через GitHub. Бренд июнь 2025 refresh — серия releases GOV.UK Frontend. Используется в 1000+ central government services + multiple devolved (Scottish/Welsh) governments. Tech stack: GOV.UK Frontend npm package (HTML/CSS/JS, Nunjucks templates), GOV.UK Prototype Kit (для prototyping). Open Government Licence v3.0. Backend-параллель: GOV.UK DS = OpenAPI specification + reference implementation для public-sector services — стандарт contract, который любая команда может implement в своём stack.

---

## 1. История и mission

### 1.1 Хронология

| Год | Событие |
|-----|---------|
| 2011 | Government Digital Service (GDS) создан under Cabinet Office |
| 2012 | GOV.UK launches — единый портал замещает 100+ government sites |
| 2013-2015 | Design Principles + Service Manual published |
| 2016 (oct) | **GOV.UK Frontend Alpha** — первая попытка унификации UI components |
| 2017 (oct) | «Building the GOV.UK Design System» — official blog post about plans |
| 2018 (jun) | **GOV.UK Design System launched** — beta release |
| 2018 (sep) | Opened to community contributions |
| 2019-2021 | Active growth, добавлены patterns + components |
| 2022 (mar) | «GOV.UK Design System is now live» — exit beta, official live status |
| 2023 (jan) | New accessibility strategy published |
| 2025 (jun) | GOV.UK brand refresh — series releases of GOV.UK Frontend |
| 2026 (apr) | DS активно maintained, used by central + devolved governments |

### 1.2 Mission

Из официальных целей GDS: «make government services so good people prefer to use them». GOV.UK DS обслуживает это через:

1. **Consistency across services** — пользователь видит familiar patterns в любом UK gov service (passport, tax, benefits)
2. **Accessibility built-in** — каждый компонент проходит WCAG 2.1 AA, screen-reader tested
3. **Reduce duplication** — service teams не reinvent address-entry form
4. **Enable smaller departments** — small councils get same quality UX as HMRC

### 1.3 Зачем существует

UK government — ~ 100+ central departments + ~ 400+ local councils. Без unified DS:
- Каждый department строит own UI с varying quality
- Accessibility — inconsistent (some services excellent, some terrible)
- Pattern fragmentation: «enter address» implemented 50 different ways
- New service — months of design from scratch

GOV.UK DS = **public good infrastructure**: одни tested components/patterns, accessible by default, free для use.

### 1.4 Adoption stats

<!-- CONFIDENCE: MEDIUM — точные numbers vary, оценки basaon GDS blog posts -->

- 1000+ central government services используют (HMRC, DWP, DVSA, NHS Digital partial)
- Multiple devolved governments (Scottish Government, Welsh Government adopted partial/full)
- Other public sector orgs (universities, councils) inspired/adapted
- Internationally: many other countries' design systems forked or inspired (US Web Design System, Australian DTA, Canada.ca)

---

## 2. Архитектура (tokens / components / patterns)

### 2.1 GOV.UK Frontend (technical foundation)

`alphagov/govuk-frontend` — npm package, contains:

```
govuk-frontend/
├── src/
│   └── govuk/
│       ├── settings/      ← Sass settings (colors, breakpoints)
│       ├── tools/         ← Sass mixins, functions
│       ├── helpers/       ← Sass helpers
│       ├── core/          ← Core styles (typography, lists, links)
│       ├── objects/       ← Layout objects (grid, width-container)
│       ├── components/    ← All components (button, input, accordion, etc.)
│       │   ├── button/
│       │   │   ├── _index.scss           ← styles
│       │   │   ├── button.njk            ← Nunjucks template
│       │   │   ├── button.test.js        ← tests
│       │   │   └── button.yaml           ← metadata
│       │   ├── input/
│       │   ├── accordion/
│       │   └── ...
│       └── overrides/     ← Utility classes
└── package.json
```

ITCSS-like architecture (Inverted Triangle CSS): settings → tools → core → objects → components → overrides. BEM-style class names: `.govuk-button`, `.govuk-button--secondary`, `.govuk-input__error-message`.

### 2.2 Components

~ 40+ components, examples:

```
Form components
├── Button, Input, Textarea, Select
├── Radios, Checkboxes
├── DateInput, FileUpload, PasswordInput
├── ErrorSummary, ErrorMessage
└── CharacterCount

Navigation
├── Header, Footer
├── Breadcrumbs, BackLink
├── Tabs, NavigationMenu
└── Pagination, ServiceNavigation

Content
├── Accordion, Details, Inset Text
├── NotificationBanner, Panel
├── SummaryList, Table
└── Tag, WarningText

Layout
├── PhaseBanner (alpha/beta tags)
├── Cookie Banner
└── SkipLink
```

Each component:
- HTML structure (Nunjucks template)
- SCSS styles
- JavaScript behavior (where needed, progressive enhancement)
- Accessibility tests (manual + automated)
- Documentation на GOV.UK Design System site

### 2.3 Patterns (the unique edge)

GOV.UK DS treats **patterns as first-class citizens, equal to components**. Это отличает его от большинства DS (где patterns — afterthought).

**Pattern categories:**

```
Ask users for…
├── addresses
├── bank details
├── dates
├── email addresses
├── equality information
├── National Insurance numbers
├── names
├── passwords
├── payment card details
└── telephone numbers

Help users to…
├── check before submission
├── confirm an email address
├── confirm a phone number
├── create accounts
├── recover from validation errors
├── sign in
└── verify their identity (limited)

Pages
├── confirmation pages
├── error pages
├── exit a service (interrupted)
└── start pages
```

Каждый pattern содержит:
1. **When to use** — UX guidance
2. **How it works** — flow + component composition
3. **Research findings** — какие user research informed pattern
4. **Code example** — реальный template для use
5. **Variations** — accepted variants

Это **operationalized UX research**: patterns не из guidelines или intuition, а из живых user-tests.

### 2.4 Governance: cross-government Working Group

**GOV.UK Design System team:** ~ 15 people в GDS (designers, content designers, frontend devs, content strategists, accessibility specialists)

**Working Group:** cross-government multidisciplinary group, новый формирует twice per year. Members:
- HMRC (tax authority — большой user)
- DWP (Department for Work and Pensions)
- DVSA (Driving and Vehicle Standards)
- NHS Digital, Home Office
- Various local councils

**Цель WG:** ensure components/patterns published в DS — high quality, meet user needs, представляют опыт всего government, не одного department.

**Contribution flow:**

```
[Service team has need]
      ↓
[Discuss on cross-government Slack #govuk-design-system]
      ↓
[Open GitHub issue]
      ↓
[Working Group review]
      ↓
   ┌──┴───┐
   │      │
"Upstream  "Reject /
existing"  refactor"
   │      │
   ▼      ▼
[Merge into govuk-frontend]
      ↓
[Publish to npm + docs site]
```

«Upstream» = take what service team built and merge into central DS. «Federated» model: develop locally, contribute back.

### 2.5 Releases & versioning

GOV.UK Frontend follows SemVer:
- Major (e.g., v5.0.0) — breaking changes, ~ every 1-2 years
- Minor — new components/patterns, weekly/monthly
- Patch — bug fixes, accessibility improvements

Release notes на github.com/alphagov/govuk-frontend/releases. Migration guides published parallel.

---

## 3. Технический стек

### 3.1 GOV.UK Frontend (HTML/CSS/JS)

- **HTML** — semantic, no framework lock
- **Sass** — для styling (BEM naming, ITCSS architecture)
- **Vanilla JS** — minimal, only progressive enhancement (no React/Vue)
- **Nunjucks** — templating language (Mozilla, similar to Jinja2 для Python devs)

```html
{# Nunjucks template для button component #}
{% from "govuk/components/button/macro.njk" import govukButton %}

{{ govukButton({
  text: "Continue",
  href: "/next-page"
}) }}
```

Renders to:

```html
<a href="/next-page" role="button" draggable="false" class="govuk-button" data-module="govuk-button">
  Continue
</a>
```

### 3.2 Прогрессивное улучшение (progressive enhancement)

Foundational principle:
1. **Layer 1: HTML works without CSS** — semantic markup, screen readers OK
2. **Layer 2: CSS adds visual** — design polish
3. **Layer 3: JS enhances behavior** — accordion, autocomplete, etc.

Если JS broken — service still works (degraded). Если CSS broken — service still readable.

Это **противоположность** SPA (React/Vue), где без JS app не работает. GOV.UK DS принципиально не SPA.

### 3.3 GOV.UK Prototype Kit

Отдельный repo `alphagov/govuk-prototype-kit` — для quick prototyping:

```bash
npx govuk-prototype-kit create my-prototype
cd my-prototype
npm start
```

Получаешь Express.js приложение с GOV.UK Frontend готовым, Nunjucks templates, fake data, hot reload. Designer/researcher может build clickable prototype без waiting на dev team.

Используется extensively в discovery + alpha phases of GOV.UK Service Standard.

### 3.4 Hosting & build

- **Documentation site** (design-system.service.gov.uk) — Middleman (Ruby static site generator) historically
- **Components** — built and published к npm (`govuk-frontend`)
- **CI/CD** — GitHub Actions
- **A11y testing** — pa11y + manual testing с screen readers

### 3.5 Accessibility tech stack

- **WCAG 2.1 AA** — baseline для каждого component
- **Axe-core** — automated a11y tests
- **Pa11y** — accessibility command-line tool
- **Manual testing** — JAWS, NVDA, VoiceOver, screen magnifiers
- **Cognitive accessibility** — plain English, max 60 chars per line

---

## 4. Ключевые принципы

### 4.1 Accessibility-first, не accessibility-after

WCAG 2.1 AA — НЕ optional layer. Component не релизится, пока не passes a11y review. Это **regulatory requirement** в UK Public Sector (Public Sector Bodies Accessibility Regulations 2018).

### 4.2 Content-first

GOV.UK DS пишет: «If a component or pattern can't be done accessibly with plain HTML and good content, it shouldn't be done at all».

Plain English priority. Average reading age 9. Sentences max 25 words. Lists prefer bullet points over prose. No jargon. Это design constraint, не editorial preference.

### 4.3 Progressive enhancement

HTML works without CSS or JS. Это accessibility и resilience: low-bandwidth users (rural UK), accessibility tools, devices без modern JS — все работают.

### 4.4 Service patterns > component patterns

Большинство DS focus на components (Button, Modal, Card). GOV.UK focuses на **service patterns**: «как пользователь правильно вводит address», «как сервис handles validation errors». Это user-task-centric, не UI-element-centric.

### 4.5 Federated, not centralized

DS team curates, but не gatekeeps. Service teams build patterns locally, contribute back. Working Group ensures quality. Это масштабируется across 100+ departments.

### 4.6 Public by default

Open Government Licence v3.0 — anyone can use, modify, redistribute. Government work paid by taxpayer money — output belongs к public.

### 4.7 Research-driven

Every pattern includes «User research findings» section. Patterns не из intuition, а из real user-testing (often with vulnerable users, non-native English speakers, low-digital-literacy people).

---

## 5. Notable patterns (5 уникальных)

### 5.1 Question-per-page (one thing at a time)

GOV.UK service flows используют **one question per page**. Не «multi-step form с 20 fields на page», а каждый вопрос — отдельная page.

```
Page 1:  What is your name?
         [Continue]
Page 2:  What is your date of birth?
         [Continue]
Page 3:  What is your address?
         [Continue]
...
```

**Зачем:** cognitive load reduction, clearer error states, easier для accessibility tools, granular analytics. Trade-off: more pages, more clicks. UX research показывает: для public services с casual users — wins.

Backend-аналогия: REST endpoints с granular semantics vs «one big PUT». Полная аналогия.

### 5.2 Error summary + inline errors

При validation errors:

```
[Error Summary at top of page]
There is a problem
- Enter your full name
- Enter your date of birth in the correct format

[Form fields below]
Full name [error: Enter your full name]
[input field with red border]
```

**Two-place errors:**
1. Summary at top — anchor links к каждому broken field (важно для screen readers)
2. Inline message under each field — context

Both required by WCAG, но GOV.UK канонизировал как pattern.

### 5.3 Progress indicator с phase banner

Top of every gov service page — Phase Banner:

```
[ALPHA]  This is a new service - your feedback will help us improve it.
[BETA]   This is a new service - your feedback will help us improve it.
```

Indicates phase в GOV.UK Service Standard (Discovery → Alpha → Beta → Live → Retirement). Sets expectations: alpha = WIP, может ломаться. User informed.

Это transparency-by-design. Не каждый DS encourages «we're not done» messaging.

### 5.4 Service navigation pattern

Header с service name + nav specific к service (отделён от GOV.UK header):

```
┌────────────────────────────────────────┐
│ GOV.UK                       [Sign out] │
├────────────────────────────────────────┤
│ My Tax Account                          │
│ Home  Payments  Statements  Help        │
└────────────────────────────────────────┘
```

Двухуровневый: «GOV.UK level» (gov-wide nav) + «service level» (specific app). Не commingled. Это **architectural decision** для federated services.

### 5.5 Date input как 3 separate fields

`<DateInput>` rendered as three fields:

```
Day    Month   Year
[ ]    [  ]    [    ]
```

Не single `<input type="date">`. Why:
- Better для screen readers
- Clear formatting expectations (no «MM/DD vs DD/MM» confusion)
- Works without JS (native date picker requires JS in many browsers)
- Easier для validation errors («enter month between 1-12»)

Это accessibility-driven design choice. Many services copy этот pattern.

---

## 6. Что брать в свой проект (lessons)

### 6.1 Accessibility-first, не -after

Если ваш product не **starts** с WCAG 2.1 AA, retrofit стоит 5-10x. GOV.UK подход: каждый component blocked until a11y verified. Дороже upfront, дешевле total.

### 6.2 Content design parallel UI design

GOV.UK имеет content designers как separate role (равноправны UI designers). Они owns:
- Microcopy (button labels, error messages, headings)
- Reading age, plain English
- Tone of voice consistency

Большинство product teams treats content как «designer добавит lorem ipsum». GOV.UK shows: content design — отдельная skill, скейлится отдельно.

### 6.3 Service patterns library

Если ваш product — service-oriented (forms, workflows, registration, payment), build pattern library equal к component library. Components — bricks; patterns — walls. Без patterns каждая команда переизобретает «how to ask address».

### 6.4 Question-per-page для casual users

Для consumer/citizen-facing services: question-per-page wins UX studies. Для power-users (admin tools): aggregated forms лучше. Знай аудиторию.

### 6.5 Progressive enhancement = resilience

Если ваш product critical (gov, healthcare, finance), используй progressive enhancement. JS error в SPA = total breakage. PE = degraded but functional.

Это не подходит для апп с heavy interactivity (Figma, Linear). Подходит для form-driven services.

### 6.6 Phase banner / honest WIP messaging

«We're in beta, things may change» — не embarrasment, а accountability. Sets correct expectations, opens feedback channel. Не скрывай WIP behind «launched» labels.

### 6.7 Federated governance для multi-team orgs

Не пытайся центрально control everything. Set quality bar (Working Group review), let teams contribute. Это scales до 100+ teams (как UK government), strict gatekeeping максимум до 5-10.

### 6.8 Open-source the design system

GOV.UK DS под Open Government Licence — **anyone** can use. UK government получает: external feedback, talent recruitment, brand association, influence на other governments. Same logic applies to private organizations при правильных conditions (non-secret-sauce DS).

---

## 7. Documentation site walkthrough

`design-system.service.gov.uk`:

```
Home (overview)
├── Get started
│   ├── Production (use в live service)
│   ├── Prototyping (use Prototype Kit)
│   └── Updating frontend
├── Styles
│   ├── Colour, Typography, Layout
│   ├── Page template, Spacing
│   └── Images
├── Components (40+)
│   ├── Accordion, BackLink, Breadcrumbs, Button
│   ├── CharacterCount, Checkboxes
│   ├── DateInput, Details, ErrorMessage, ErrorSummary
│   ├── FileUpload, Footer, Header, Hint
│   ├── Input, InsetText, NotificationBanner
│   ├── Pagination, Panel, PasswordInput
│   ├── PhaseBanner, Radios, Select
│   ├── ServiceNavigation, SkipLink, SummaryList
│   ├── Table, Tabs, Tag, Textarea
│   └── WarningText
├── Patterns (30+)
│   ├── Ask users for…
│   ├── Help users to…
│   └── Pages
├── Accessibility (separate hub)
│   ├── Accessibility strategy
│   ├── Testing, Compliance
│   └── Audits
├── Community
│   ├── Working Group
│   ├── Slack #govuk-design-system
│   ├── GitHub discussions
│   └── Contributing
├── Design System Team (about)
└── Contact
```

**Каждая component / pattern страница:**

1. **Overview** — что это, when to use
2. **How it works** — examples (live + code)
3. **When to use this** + **When not to use this**
4. **How it works** (detailed flow)
5. **Research** — user research findings
6. **Discuss this** — link to GitHub issue для feedback
7. **Help improve this** — contribution call

Это самая robust documentation в DS world по research transparency.

---

## 8. Сравнение с другими DS

| Параметр | GOV.UK DS | Carbon (IBM) | US Web DS (USWDS) | NHS DS (UK) |
|----------|-----------|--------------|-------------------|-------------|
| **Целевая аудитория** | UK central + devolved gov services | IBM products + open enterprise | US federal gov agencies | NHS healthcare services |
| **Лицензия** | Open Government Licence v3.0 | Apache 2.0 | Public domain (CC0) | MIT |
| **Стек** | HTML/CSS/JS + Nunjucks | React + Web Components + SCSS | HTML/CSS/JS + Twig + Sass | HTML/CSS/JS + Nunjucks (NHS Frontend) |
| **Accessibility** | WCAG 2.1 AA enforced | WCAG 2.1 AA | WCAG 2.1 AA, Section 508 | WCAG 2.1 AA |
| **Patterns library** | 30+, equal к components | Pattern guidance | 20+ design patterns | NHS-specific patterns |
| **Progressive enhancement** | Required | Optional | Encouraged | Required |
| **JavaScript framework** | Vanilla JS only | React first-class | Vanilla JS | Vanilla JS |
| **Maintained by** | GDS team (~ 15) + WG | IBM Carbon team (~ 20) | GSA Tech Transformation Services | NHS Digital |
| **Service patterns** | First-class | Limited (Carbon for IBM Products) | Limited | First-class |

### Когда GOV.UK DS > альтернатив

- UK central government service (обязательно по policy)
- Public sector adjacent (university, council, NHS partial)
- Highly regulated accessibility requirements
- Form-heavy / workflow apps where progressive enhancement matters
- Need pattern guidance (не just components) для service design

### Когда GOV.UK DS ≠ выбор

- Consumer SaaS (visual aesthetic too utilitarian)
- Heavy SPA / interactive app (no React-first support)
- Brand-driven product (DS is government-branded)
- Mobile-first apps (web-first design)

### Когда «вдохновляться»

- **Service patterns library** — если у тебя form/workflow product
- **Question-per-page** для casual users
- **Error summary + inline errors** для accessibility
- **Progressive enhancement** для resilience
- **Content design** as separate role
- **Phase banner** для transparent WIP messaging
- **DateInput as 3 separate fields** для accessibility
- **Federated governance** + Working Group для multi-team orgs

---

## Further reading

- [GOV.UK Design System (design-system.service.gov.uk)](https://design-system.service.gov.uk) — официальный сайт.
- [GOV.UK Design System team](https://design-system.service.gov.uk/design-system-team/) — about team.
- [GOV.UK Design System Working Group](https://design-system.service.gov.uk/community/design-system-working-group/) — federated governance.
- [GOV.UK Frontend GitHub (alphagov/govuk-frontend)](https://github.com/alphagov/govuk-frontend) — npm package source.
- [GOV.UK Design System GitHub (alphagov/govuk-design-system)](https://github.com/alphagov/govuk-design-system) — docs site source.
- [GOV.UK Prototype Kit (alphagov/govuk-prototype-kit)](https://github.com/alphagov/govuk-prototype-kit) — prototyping tool.
- [Government Design Principles](https://www.gov.uk/guidance/government-design-principles) — 10 принципов lеjащих в основе.
- [Building the GOV.UK Design System (GDS Blog 2017)](https://gds.blog.gov.uk/2017/10/30/building-the-gov-uk-design-system/) — origin story.
- [Introducing the GOV.UK Design System (GDS Blog 2018)](https://gds.blog.gov.uk/2018/06/22/introducing-the-gov-uk-design-system/) — launch.
- [GOV.UK Service Manual](https://www.gov.uk/service-manual) — broader context (Service Standard, design phases).
- [Accessibility strategy (2023)](https://design-system.service.gov.uk/accessibility/accessibility-strategy/) — формальная стратегия.
- [Patterns: Ask users for…](https://design-system.service.gov.uk/patterns/) — full patterns library.

---

## Cross-references

- [`atomic_design.md`](atomic_design.md) — GOV.UK service patterns как «patterns over components» extension.
- [`design_tokens.md`](design_tokens.md) — Sass-based tokens vs JSON DTCG approach.
- [`component_architecture.md`](component_architecture.md) — vanilla JS + progressive enhancement vs React-first.
- [`documentation_governance.md`](documentation_governance.md) — federated governance + Working Group model.
- [`ibm_carbon_design_system.md`](ibm_carbon_design_system.md) — другой open-source DS, контраст stack (React vs HTML).
- [`atlassian_design_system.md`](atlassian_design_system.md) — лесс centralized vs centralized governance.
- [`../06_accessibility/wcag_principles.md`](../06_accessibility/wcag_principles.md) — WCAG 2.1 AA как baseline.
- [`../06_accessibility/inclusive_design.md`](../06_accessibility/inclusive_design.md) — content design + plain English.
- [`../11_practice_workflow/production_workflow_deep_dive_2026.md`](../11_practice_workflow/production_workflow_deep_dive_2026.md) — service design workflow.

---

## Changelog

- 2026-05-03 — создан. Покрывает GOV.UK DS history (GDS 2011 → DS 2018), GOV.UK Frontend tech stack (Nunjucks/Sass/vanilla JS), service patterns library (30+), Working Group governance, progressive enhancement principle, accessibility-first culture, lessons для service-design teams.
