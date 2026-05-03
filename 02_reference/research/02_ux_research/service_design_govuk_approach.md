# Service Design — GOV.UK approach (2026-05-03)

> Snapshot май 2026. **GOV.UK Service Manual** — единственный публично доступный, production-проверенный systematic подход к service design в масштабе государства (130M+ users UK). Покрывает: 14-point Service Standard, lifecycle Discovery → Alpha → Beta → Live, naming/scoping/structuring сервисов, prototyping methodology, design patterns.
> Применимо для travel/housing capstone — service design не = product design (broader scope: end-to-end user journey across channels, touchpoints, internal teams).
> Дополняет [`journey_mapping.md`](journey_mapping.md) (mapping technique) и [`methods_overview.md`](methods_overview.md) (research methods catalog).

## TL;DR

1. **Service design ≠ product design.** Product = «приложение, которое user use». Service = «весь end-to-end путь user'a получения ценности», включая offline touchpoints (call center, mail, in-person), internal team operations, политики. Booking.com — product. «Spend a 5-day vacation in Italy with family» — service (хотя 80% via Booking.com app).
2. **GOV.UK Service Manual** ([gov.uk/service-manual](https://www.gov.uk/service-manual)) — best public reference. Создан Government Digital Service (GDS) с 2012, доказан на 1000+ сервисах (HM Revenue, NHS, DVLA). Ключевая идея: **service standard как gate для каждой фазы** (Discovery → Alpha → Beta → Live), не «design once-and-done».
3. **14-point Service Standard** ([gov.uk/service-manual/service-standard](https://www.gov.uk/service-manual/service-standard)) — 3 группы: User-Centered Design (1–5), Team & Process (6–8), Technical & Operational Excellence (9–14). Defra (Apr 2026) добавили 15-й point: Sustainability — пока pilot.
4. **Lifecycle phases:**
   - **Discovery** (4–8 нед) — research, no solution, just understand problem
   - **Alpha** (4–12 нед) — multiple prototypes, test risky assumptions
   - **Beta** (private → public, weeks–months) — built version, real users, iteration
   - **Live** (ongoing) — operations, continuous improvement
   Каждая фаза имеет **Service Assessment** (peer review) — нельзя перейти без passing.
5. **Travel/housing application:** GOV.UK's service mindset (вся journey, не только product) поможет capstone выйти за «just a Figma file» — нужна end-to-end service blueprint включая customer support, refunds, edge cases (illness, missed flight, cancellation). Service standard как self-check checklist.

---

## 1. История GOV.UK / GDS

### 1.1 Контекст и timeline

- **2010** — UK government cost £14.7B/year на digital services, fragmented (1000+ separate websites, не accessible, дорого).
- **2011** — создан Government Digital Service (GDS). Mission: «government as a platform».
- **2012** — gov.uk launched, replacing 1700+ government sites.
- **2013** — Service Manual + Service Standard первая версия (8 points).
- **2014–2018** — расширен до 14 points, Design System (`design-system.service.gov.uk`).
- **2019–2023** — adopted by Australia (`design-system.gov.au`), New Zealand (`design-system.govt.nz`), USA (`designsystem.digital.gov`), Канада, Сингапур.
- **2024–2026** — refinement, AI ethics added к standards, sustainability point предлагается (Defra Apr 2026 pilot).

### 1.2 Почему GOV.UK reference

- **Public, free, production-tested** — единственный government design system такого масштаба.
- **Cross-org adoption** — NHS, HM Revenue, DVLA, Land Registry — все следуют.
- **Hard problems** — government services включают edge cases (death registration, asylum, disability claims) — testing methodology жёстче чем e-commerce.
- **Quality bar high** — Service Assessments — peer review с независимыми judges.
- **Open source** — code, content, patterns — все на GitHub.

---

## 2. Service Standard — 14 points детально

### 2.1 Группа 1: User-Centered Design (Points 1–5)

#### Point 1 — Understand users and their needs

**Что:** не **«**заказчик хочет**»**, а user research как фундамент. Каждый сервис должен:
- Identify primary user groups
- Conduct generative research (interviews, observations) — minimum 5 users per group
- Document user needs in standardized format
- Update needs continuously (не один раз и забыли)

**Format user need (GOV.UK):**

```
As a ___ (user role, not persona),
I need to ___ (action),
So that ___ (outcome / value).
```

Пример: *«As a person who has lost their passport abroad, I need to apply for emergency travel document, so I can return home safely.»*

#### Point 2 — Solve a whole problem for users

Сервис должен решать end-to-end проблему, не fragment:
- Map full user journey (often crosses multiple government departments)
- Identify «orchestration» needed (e.g., apply for benefit → automatically check for related benefits)
- Coordinate with other services that touch user

**Anti-pattern:** «Apply for marriage certificate» отдельно от «Change name on passport» отдельно от «Update driving license» — пользователь должен делать 3 раза. **Правильно:** «Got married — what next?» orchestrated service.

#### Point 3 — Provide a joined-up experience across all channels

User не различает каналы (web / mobile / call / mail / in-person). Service должен быть consistent:
- Same content across channels
- Можно switch channels mid-journey (start online, finish on phone)
- Internal team имеет single view of user state

#### Point 4 — Make the service simple to use

- Plain language (Hemingway grade 8 or below)
- Progressive disclosure (don't ask for info you don't need yet)
- One thing per page (известный GOV.UK pattern)
- Skip unnecessary steps

#### Point 5 — Make sure everyone can use the service

- WCAG 2.1 AA minimum, AAA aspirational
- Test with users who have access needs (screen readers, low vision, motor disability, cognitive)
- Provide non-digital channels (post, phone, in-person) для those who need it
- Translate to relevant languages

### 2.2 Группа 2: Team & Process (Points 6–8)

#### Point 6 — Have a multidisciplinary team

Каждая phase требует team с:
- **Product Manager** — owner of vision and prioritization
- **Service Designer** — end-to-end journey, cross-channel
- **Interaction Designer** — UI flows, screens
- **Content Designer** — words, microcopy, plain English
- **User Researcher** — recruitment, sessions, synthesis
- **Tech Lead / Developers** — feasibility input
- **Performance Analyst** — metrics, dashboards
- **Delivery Manager** — agile facilitation

**Не junior:** mid–senior level в каждой role. Service Assessment проверяет состав team.

#### Point 7 — Use agile ways of working

- 2-week sprints (most teams)
- Daily standups
- Sprint reviews / retros
- User stories backed by research (не «PM said so»)
- Working software over comprehensive documentation

#### Point 8 — Iterate and improve frequently

- Continuous deployment (multiple times per day after Beta)
- A/B testing для major changes
- User research ongoing (не «one-shot at start»)
- Retrospectives → action items → measurable improvements

### 2.3 Группа 3: Technical & Operational Excellence (Points 9–14)

#### Point 9 — Create a secure service which protects users' privacy

- Data minimization (collect only what needed)
- GDPR compliance (UK adapted post-Brexit)
- Threat modeling
- Penetration testing pre-launch
- Privacy impact assessment

#### Point 10 — Define what success looks like and publish performance data

- 4 mandatory KPIs (GOV.UK Performance Platform):
  - **Cost per transaction** (£)
  - **User satisfaction** (% satisfied / very satisfied)
  - **Completion rate** (% who finish service successfully)
  - **Digital take-up** (% choosing digital vs other channels)
- Public dashboard ([performance.gov.uk](https://www.gov.uk/performance))
- Monthly reporting

#### Point 11 — Choose the right tools and technology

- Open source preferred where possible
- Cloud-first (G-Cloud framework)
- Avoid vendor lock-in
- Document decisions (Architectural Decision Records)

#### Point 12 — Make new source code open

- All government code → GitHub by default
- Public, MIT/Apache licensed
- Exceptions: security-critical components, sensitive personal data handling

#### Point 13 — Use and contribute to open standards, common components and patterns

- Use GOV.UK Design System components (don't reinvent)
- Use NHS / Cross-Gov shared services где возможно
- Contribute back patterns to community
- Adopt open standards (OpenAPI, OAuth, FHIR for health)

#### Point 14 — Operate a reliable service

- 24/7 support tier (depending on critical nature)
- 99.9% uptime SLA для critical services
- Incident response plan
- Disaster recovery / business continuity
- Security monitoring

### 2.4 Proposed Point 15 (Defra Apr 2026): Sustainability

[Defra blog Apr 2026](https://defradigital.blog.gov.uk/2026/04/21/making-digital-services-more-sustainable-introducing-a-15th-service-standard-point/) предложил 15-й point:

- **Make the service environmentally sustainable**
- Carbon footprint measurement
- Energy-efficient hosting
- Reduce data transfer (image optimization, lazy loading)
- Hardware longevity (support older devices)

**Status (May 2026):** Pilot в Defra, ещё не cross-government standard.

---

## 3. Lifecycle: Discovery → Alpha → Beta → Live

### 3.1 Discovery (4–8 weeks)

**Цель:** Understand the problem. **NOT** design solution.

**Activities:**
- 20–40 user interviews
- Stakeholder interviews
- Existing data analysis
- Competitor / equivalent service review
- Identify user needs (Point 1)
- Map user journey (current state)
- Identify constraints (legal, technical, policy)

**Outputs:**
- User needs document
- As-is journey map
- Stakeholder map
- Discovery report (recommendations: should we proceed? if so, what scope?)

**Service Assessment (gate to Alpha):**
- Did you talk to enough users (different segments)?
- Do you understand the problem deeply?
- Are user needs clear and prioritized?
- Have you identified key constraints?

### 3.2 Alpha (4–12 weeks)

**Цель:** Test risky assumptions through prototypes. **Multiple prototypes**, not one.

**Activities:**
- Generate 3–5 different solution approaches
- Build low-fi prototypes (paper, Figma, GOV.UK Prototype Kit)
- Usability testing each prototype (5 users)
- Identify which approach works best
- Refine winning approach
- Plan Beta build

**GOV.UK Prototype Kit ([prototype-kit.service.gov.uk](https://prototype-kit.service.gov.uk/)):**
- Node.js + Nunjucks templates
- Pre-built GOV.UK Design System components
- Allows realistic prototypes with form data, conditional flows
- Used by 90%+ government teams

**Service Assessment (gate to Beta):**
- Have you tested multiple approaches?
- Do you know which approach to build?
- Have you addressed accessibility from the start?
- Is your team complete (Point 6)?

### 3.3 Beta — Private → Public

**Private Beta (6–16 weeks):**
- Build minimal viable service
- Invite small group of real users (~100s)
- Real transactions (not test data)
- Iterate continuously
- Monitor metrics

**Public Beta (months):**
- Open to all users
- Still labelled "Beta" in UI (managing expectations)
- Continued iteration based on data
- Plan Live transition

**Service Assessment (gate to Live):**
- Are you meeting all 14 points?
- Performance KPIs trending positive?
- Are you ready for full operational responsibility?
- Have you planned ongoing iteration?

### 3.4 Live (ongoing)

**Activities:**
- Operations (monitoring, support, incident response)
- Continuous research (don't stop user research after launch)
- Iteration (regular releases)
- Performance reporting (Point 10)
- Annual review

**Decommission criteria** (eventually retire):
- User need disappears (regulation change, etc.)
- Replaced by better service
- Not used (low completion / low traffic)

---

## 4. Naming, structuring, scoping services

### 4.1 Naming a service ([gov.uk/service-manual/design/naming-your-service](https://www.gov.uk/service-manual/design/naming-your-service))

**Principles:**
- **Action verb + noun** в task user wants to do, not government department.
- Examples:
  - ✓ "Apply for a passport"
  - ✓ "Register a death"
  - ✓ "Pay your road tax"
  - ❌ "HMRC Online Services"
  - ❌ "Driver and Vehicle Licensing Agency Portal"
  - ❌ "GOV.UK Verify" (abstract — bad)

- Plain language (not legalese)
- Avoid acronyms in name
- Test with users (do they understand without explanation?)

### 4.2 Scoping a service ([gov.uk/service-manual/design/getting-the-scope-of-your-transaction-right](https://www.gov.uk/service-manual/design/getting-the-scope-of-your-transaction-right))

**Avoid:**
- **Too narrow** — «Apply for student loan, but only undergraduate, not postgraduate» — fragmented, user has to find another service for related need.
- **Too broad** — «Apply for any government benefit» — confusing, not focused.

**Right scope:**
- Solves a complete user job (related to JTBD)
- Single service for related actions if user expects them together
- Separate services if user mental model separates them

### 4.3 Structuring a service

**Pattern: 1-thing-per-page** ([design-system.service.gov.uk/patterns/](https://design-system.service.gov.uk/patterns/))

GOV.UK research разработали: **one question per page** outperforms multi-question pages because:
- Reduces cognitive load
- Easier to scan
- Better for screen readers
- Easier to validate
- Better mobile (short scroll)

**Counter-intuitive but data-backed.** Designers often want to «save space» with multi-column forms — testing showed completion rate drops 20%+.

**Exception:** address fields (postcode + lookup), date (DD MM YYYY) — closely related fields can be on same page.

### 4.4 Designing forms

[Specific GOV.UK pattern: Structuring forms](https://www.gov.uk/service-manual/design/structuring-forms):

- **Sequence:** start with easy questions (build momentum), put hardest at end (when user committed).
- **Optional questions:** rare. Mark as «(Optional)» — but if не нужно, удалить.
- **Conditional logic:** hide irrelevant questions based on earlier answers (don't ask «pregnancy week» if «male» was selected).
- **Save and return:** for long services, allow save progress.
- **Check answers page:** before submission, summary of all answers с edit links.

---

## 5. Prototyping methodology

### 5.1 Прототипирование как central activity

GOV.UK treats prototyping не как Figma click-through, а как **functional code prototype** с form handling, conditional logic, real text.

**Reason:** Figma prototypes don't reveal:
- Field validation issues
- Conditional flow complexity
- Cognitive load of long forms
- Screen reader behaviour
- Page weight / performance

### 5.2 GOV.UK Prototype Kit

```bash
# Install (Node.js required)
npx govuk-prototype-kit create my-prototype
cd my-prototype
npm start
# Visit http://localhost:3000
```

**Что ты получаешь:**
- All GOV.UK Design System components
- Nunjucks templating
- Form data passing (session)
- Conditional routing
- Pre-built page templates (start page, question page, check answers, confirmation)

**Workflow:**
1. Designer creates Figma sketches
2. Designer + dev (or designer with code skills) build Nunjucks prototype
3. User testing on functional prototype
4. Iterate
5. Hand off prototype as spec to development team for production build

### 5.3 «Hi-fi» prototype standards

Prototype must:
- Use real content (not Lorem ipsum)
- Pass through user-realistic flow
- Handle edge cases (errors, empty states, accessibility)
- Mobile-responsive
- Tested in Chrome / Firefox / Safari + screen reader

---

## 6. Design Patterns ([design-system.service.gov.uk/patterns/](https://design-system.service.gov.uk/patterns/))

### 6.1 Pattern catalog

GOV.UK Design System includes 30+ documented patterns:

**Help users to:**
- Add multiple things (e.g., add multiple addresses)
- Ask users for: address, age, bank details, dates, email, gender, name, NI number, password, payment, postal address, security code, telephone number
- Check answers before submission
- Confirm an email address
- Recover from errors (error summary, inline errors)
- Find user account (email or other identifier)
- Pay (GOV.UK Pay integration)
- Request access codes (2FA)
- Sign in / sign out
- Start pages (intro page before service)
- Step-by-step navigation (multi-page journey)
- Task list pages (large multi-task services)
- Upload a file
- Wait while content is processed

### 6.2 Pattern documentation format

Each pattern includes:
- **Title** + when to use
- **How it works** (UI examples, screenshots)
- **Variants** (different scenarios)
- **Research** (links to user research that informed pattern)
- **Discussion / change log** (community-contributed updates)

### 6.3 Reuse vs invent

**GOV.UK rule:** if a pattern exists, use it. Only invent new pattern if:
- No existing pattern fits
- You've researched alternatives
- Your evidence shows existing pattern fails for your case
- You contribute new pattern back to community

**Process to add new pattern:**
1. Discuss in cross-government Slack
2. Build prototype
3. Test with users (multiple departments)
4. Submit RFC to GOV.UK Design System team
5. Approval → added to pattern library

---

## 7. Service blueprint vs Journey map

### 7.1 Разница

**Journey map** — что **user видит и чувствует**. Sequence of touchpoints from user perspective.

**Service blueprint** — что **происходит за сценой** (employee actions, systems, policies) PLUS user-side. Включает «line of visibility» (что user видит) и «backstage» (что нет).

```
SERVICE BLUEPRINT — STRUCTURE
─────────────────────────────────────────────────────────

CUSTOMER ACTIONS         | search | book   | check-in | ...
─────────────────────────|        |        |          |
LINE OF INTERACTION  ────|────────|────────|──────────|────
─────────────────────────|        |        |          |
FRONT-STAGE EMPLOYEE     | host   | host   | reception| ...
ACTIONS                  |        |        |          |
─────────────────────────|        |        |          |
LINE OF VISIBILITY   ────|────────|────────|──────────|────
─────────────────────────|        |        |          |
BACK-STAGE EMPLOYEE      |dispatcher|finance|cleaning| ...
ACTIONS                  |        |        |          |
─────────────────────────|        |        |          |
LINE OF INTERNAL     ────|────────|────────|──────────|────
INTERACTION              |        |        |          |
─────────────────────────|        |        |          |
SUPPORT PROCESSES        |inventory|payment|maintenance| ...
                         |  API   | gateway| schedule  |
```

### 7.2 Когда использовать

- **Journey map** — early discovery, stakeholder alignment, user empathy
- **Service blueprint** — после journey map, для operational planning, identifying back-stage problems

GOV.UK guidance: **build both**. Journey first, blueprint when you start designing operational processes.

---

## 8. Application для travel/housing capstone

### 8.1 Service vs Product mindset

**❌ Product mindset (typical capstone trap):**
- Дизайнить только Figma screens
- Booking flow, payment, confirmation
- Stop at «booking confirmed»

**✓ Service mindset (что делает capstone seniorлевельным):**
- End-to-end journey: travel inspiration → planning → booking → pre-trip prep → during trip → post-trip review
- Включить customer support touchpoints (chat, email, phone)
- Refund flow (что если плохо?)
- Edge cases (cancellation due to illness, missed flight, hotel oversold)
- Internal team views (host dashboard, customer support agent screen)

### 8.2 Apply 14-point Service Standard как self-checklist

| Point | Application для capstone |
|-------|--------------------------|
| 1. Understand users | 5 Switch interviews + journey map |
| 2. Solve whole problem | Service blueprint covering inspiration → review |
| 3. Joined-up channels | Mobile + web + email + customer support consistent |
| 4. Simple to use | Apply 1-thing-per-page для booking form |
| 5. Everyone can use | WCAG 2.1 AA в design system |
| 6. Multidisciplinary team | Solo project, but document «who would be needed» |
| 7. Agile | Weekly iteration on Figma + prototype |
| 8. Iterate | A/B test 2 onboarding flows in unmoderated test |
| 9. Secure | Plan PCI-DSS for payment, GDPR for data |
| 10. Define success | 4 KPIs: completion rate, satisfaction, support volume, repeat usage |
| 11. Right tech | Justify Figma + design tokens + Storybook stack |
| 12. Open code | If portfolio includes design system code, GitHub it |
| 13. Open patterns | Use shadcn/Radix base, not invent |
| 14. Reliable | Document SLA / on-call story for production |

### 8.3 GOV.UK patterns adoptable для travel

- **Start page** ([pattern](https://design-system.service.gov.uk/patterns/start-pages/)) — landing before service starts. Adopt for «Plan your trip» entry.
- **One thing per page** — booking form (date → guests → location → preferences, не all at once).
- **Check answers** — before payment, summary of all booking details with edit links.
- **Recover from errors** ([pattern](https://design-system.service.gov.uk/patterns/recover-from-errors/)) — error summary at top of page + inline messages.
- **Step-by-step navigation** — multi-city trip planning.
- **Task list pages** — pre-trip checklist (passport valid? visa needed? insurance?).

### 8.4 Service blueprint exercise (1 day)

Build service blueprint для 1 user journey: «Family books week in Italy via your app»:

```
PHASE 1: INSPIRATION (week before booking)
- Customer: Browses social media, friends mention Italy
- Front-stage: Recommendation feed, destination guides
- Back-stage: Content team curating, ML model surfacing
- Support: API to social platforms

PHASE 2: PLANNING (days before booking)
- Customer: Compares 3 hotels, reads reviews
- Front-stage: Comparison view, reviews UI
- Back-stage: Reviews moderation, hotel data API
- Support: Stripe payment ready, customer support standby

PHASE 3: BOOKING
- Customer: Books hotel + flights
- Front-stage: Booking flow, payment
- Back-stage: Booking sent to hotel API, payment processed
- Support: Confirmation email queue, SMS notification

PHASE 4: PRE-TRIP (week before trip)
- Customer: Checks itinerary, downloads tickets
- Front-stage: Trip dashboard, mobile boarding pass
- Back-stage: Reminder email schedule, weather alerts
- Support: 24/7 chat available

PHASE 5: DURING TRIP
- Customer: Check-in, asks for help with restaurant
- Front-stage: Mobile concierge chat, booking modifications
- Back-stage: Local team partnerships, real-time inventory
- Support: 24/7 phone for emergencies

PHASE 6: POST-TRIP
- Customer: Writes review, shares photos
- Front-stage: Review form, photo upload
- Back-stage: Review moderation, ML for fake detection
- Support: Loyalty program engagement
```

**Output:** 1-page blueprint that shows you think beyond Figma. **This is what makes capstone middle/senior**.

---

## Further reading

### Official GOV.UK / Government Design

- **[GOV.UK Service Manual](https://www.gov.uk/service-manual)** — primary reference, 14 points + lifecycle.
- **[GOV.UK Service Standard (14 points)](https://www.gov.uk/service-manual/service-standard)** — checklist каждого point.
- **[GOV.UK Design System](https://design-system.service.gov.uk/)** — components, patterns, styles.
- **[GOV.UK Prototype Kit](https://prototype-kit.service.gov.uk/)** — Node.js prototyping framework.
- **[Government Design Principles](https://www.gov.uk/guidance/government-design-principles)** — 10 principles ("Start with needs, do less, design with data" etc.).
- **[GDS blog](https://gds.blog.gov.uk/)** — ongoing posts about service design lessons.
- **[Defra: 15th sustainability point proposal](https://defradigital.blog.gov.uk/2026/04/21/making-digital-services-more-sustainable-introducing-a-15th-service-standard-point/)** — Apr 2026.

### Adjacent government design systems

- **[NHS Service Manual](https://service-manual.nhs.uk/)** — health-specific adaptation.
- **[USA: Digital.gov / U.S. Web Design System](https://designsystem.digital.gov/)** — federal US.
- **[Australian Government Design System](https://design-system.gov.au/)**
- **[Canada.ca Design System](https://design.canada.ca/)**

### Books

- **[Service Design — Tim Brown / IDEO](https://www.ideo.com/post/the-field-guide-to-human-centered-design)** — IDEO Field Guide (free PDF).
- **[This is Service Design Doing — Marc Stickdorn (2018)](https://www.thisisservicedesigndoing.com/)** — comprehensive 569-page methods reference.
- **[Service Design for Business — Ben Reason, Lavrans Løvlie (2016)](https://www.amazon.com/Service-Design-Business-Practical-Customer/dp/1118988922)** — business-side framing.
- **[Designing Services with Innovative Methods — Satu Miettinen (2009)](https://shop.taik.fi/products/designing-services-with-innovative-methods)** — academic.

### Articles

- **[NN/g: Service Blueprints](https://www.nngroup.com/articles/service-blueprints-definition/)** — Service blueprint methodology.
- **[NN/g: Service Design 101](https://www.nngroup.com/articles/service-design-101/)** — definitive intro.
- **[A brief history of the GOV.UK Service Standard](https://www.vickyteinaki.com/blog/a-brief-history-of-the-service-standard/)** — context.
- **[IDEO: Designing for Public Services](https://www.ideo.org/perspective/case-study-public-services)** — non-government public service.

### Communities

- **[UK Government Digital Slack](https://www.gov.uk/service-manual/communities/design-community)** — cross-government designers (request access if relevant).
- **[Service Design Network](https://www.service-design-network.org/)** — global community, conferences.

---

## Cross-references

- [`journey_mapping.md`](journey_mapping.md) — journey map technique (more detailed than service blueprint comparison)
- [`methods_overview.md`](methods_overview.md) — research methods (Discovery activities draw from this)
- [`personas_jtbd.md`](personas_jtbd.md) — persona vs JTBD (GOV.UK uses «user roles» — closer to JTBD)
- [`jtbd_framework_deep.md`](jtbd_framework_deep.md) — JTBD interviews methodology, complementary to service Discovery
- [`baymard_institute_2026.md`](baymard_institute_2026.md) — alternate reference (e-commerce-focused vs gov-focused)
- [`../11_practice_workflow/production_workflow_deep_dive_2026.md`](../11_practice_workflow/production_workflow_deep_dive_2026.md) — Linear / Stripe production process (private sector parallels)

---

## Changelog

- 2026-05-03 — создан. WebSearch + WebFetch на GOV.UK Service Manual, Service Standard, Design System, Defra blog Apr 2026 (15th sustainability point proposal). Снапшот май 2026.
