# 04 — Journey Mapping: CJM, Service Blueprint, Experience Map

## TL;DR

Journey map визуализирует опыт юзера во времени: stages × actions × thoughts × emotions × touchpoints × pain points × opportunities. 3 близких артефакта: **Customer Journey Map** (focus на user-facing experience), **Service Blueprint** (добавляет backstage — system, processes, employees), **Experience Map** (cross-product, generic journey без single product). CJM строится на research data (5+ интервью + analytics + support data). Не на assumptions. Output — actionable backlog с pain points → opportunities → tasks. Tools 2026: FigJam, Miro, Smaply, Lucidchart, Custellence. Самый частый анти-паттерн: «нарисовать красиво» без validation, hangs на стене как trophy без impact.

---

## 1. Зачем journey map

### 1.1 Что отвечает

- **Где** в опыте юзер испытывает frustration
- **Когда** случается hard moment (timing matter)
- **Что** юзер делает между обратными точками с продуктом
- **Кто** ещё участвует (other people, other systems)
- **Почему** drop-off в conversion funnel
- **Где** opportunities для improvement / new feature

### 1.2 Почему это shared artifact

- **Cross-functional alignment** — PM, eng, marketing, support видят одно и то же
- **Outsider view** — leadership видит «end-to-end» experience впервые
- **Edge case visibility** — между happy path stages обычно hidden frustrations
- **Pain point prioritization** — visual ranking high-impact moments
- **Onboarding artifact** — новый team member читает за час

### 1.3 Когда **не** нужно

- Single screen / micro-feature (overkill)
- Уже есть свежий journey map (<6 мес), нет major change
- Нет research data — будет fiction map
- Нет stakeholder buy-in для использования (станет artifact на стене)

---

## 2. Customer Journey Map (CJM)

### 2.1 Anatomy — 7 layers

```
┌─────────────────────────────────────────────────────────────┐
│  Persona/Job: Sergey hires Claude Code for migration project │
└─────────────────────────────────────────────────────────────┘
┌──────────┬──────────┬──────────┬──────────┬──────────┬─────┐
│ STAGES   │ Discover │ Evaluate │ Onboard  │ First    │ ... │
│          │          │          │          │ value    │     │
├──────────┼──────────┼──────────┼──────────┼──────────┼─────┤
│ ACTIONS  │ Reads    │ Watches  │ Installs │ First    │ ... │
│          │ HN post, │ demo,    │ CLI,     │ refactor │     │
│          │ asks     │ compares │ sets up  │ task     │     │
│          │ team     │ pricing  │ keys     │          │     │
├──────────┼──────────┼──────────┼──────────┼──────────┼─────┤
│ THOUGHTS │ "Worth   │ "$200/mo │ "Will    │ "It      │ ... │
│          │ trying?" │ ?"       │ this     │ actually │     │
│          │          │          │ work?"   │ works"   │     │
├──────────┼──────────┼──────────┼──────────┼──────────┼─────┤
│ EMOTIONS │ 😐 ──────► 😟 ─────► 😡 ─────► 😄 ────────► ...│
│ (graph)  │ neutral  │ doubt    │ frustr.  │ delight  │     │
├──────────┼──────────┼──────────┼──────────┼──────────┼─────┤
│ TOUCH-   │ HN, Twit-│ landing, │ docs,    │ CLI,     │ ... │
│ POINTS   │ ter      │ pricing  │ install  │ Claude   │     │
├──────────┼──────────┼──────────┼──────────┼──────────┼─────┤
│ PAIN     │ —        │ Pricing  │ Setup    │ —        │ ... │
│ POINTS   │          │ unclear  │ unclear  │          │     │
├──────────┼──────────┼──────────┼──────────┼──────────┼─────┤
│ OPPORT.  │ —        │ Add      │ Quickstart│ Capture │ ... │
│          │          │ TCO calc │ video    │ wow case │     │
└──────────┴──────────┴──────────┴──────────┴──────────┴─────┘
```

### 2.2 7 standard layers

| Layer | Что |
|-------|-----|
| **Stages** | High-level phases: Discover → Evaluate → Onboard → First Value → Habit → Advocacy |
| **Actions** | Specific things user does at this stage |
| **Thoughts** | What user thinks (от interviews, не assumed) |
| **Emotions** | Emotional curve (graph) |
| **Touchpoints** | Channels / surfaces / people interacted |
| **Pain Points** | Frustrations / blockers / dropouts |
| **Opportunities** | Design / product opportunities to address pain |

### 2.3 Optional extra layers

- **Quotes** — direct juзер quotes by stage
- **Metrics** — current data (drop-off %, time, NPS by stage)
- **Devices** — which device/context
- **Internal teams** — кто owner experience на этой стадии
- **Tools / systems** — что user использует
- **Goals** — что юзер пытается achieve (per stage)

### 2.4 Stages — typical patterns

#### Consumer / SaaS lifecycle

`Awareness → Consideration → Onboarding → Activation → Habit → Expansion → Advocacy → Churn`

#### Single feature usage

`Trigger → Find → Setup → First use → Integrate → Share`

#### Service experience

`Pre-service → Entry → Wait → Service → Exit → Post-service`

#### Complex B2B sale

`Trigger → Research → Vendor selection → Trial → Pilot → Procurement → Deploy → Adopt → Renew`

---

## 3. Service Blueprint (Lynn Shostack, 1984)

CJM + **everything backstage**. Используется в service design (банки, healthcare, hospitality) и в digital products с heavy backend / human elements (support, fulfillment).

### 3.1 Layers (extension CJM)

```
┌──────────────────────────────────────────────────────┐
│ CUSTOMER JOURNEY        (Stages, Actions)             │
├──────────────────────────────────────────────────────┤
│ FRONTSTAGE              (visible to user)             │
│ - Touchpoints (UI screens, support agents)            │
├──────────────────────────────────────────────────────┤
│ ─── Line of Visibility ───                            │
├──────────────────────────────────────────────────────┤
│ BACKSTAGE               (employee actions, hidden)    │
│ - Internal processes triggered                        │
├──────────────────────────────────────────────────────┤
│ ─── Line of Internal Interaction ───                  │
├──────────────────────────────────────────────────────┤
│ SUPPORT PROCESSES       (systems, third-parties)      │
│ - Database calls, ML models, vendor APIs              │
└──────────────────────────────────────────────────────┘
```

### 3.2 Lines

- **Line of interaction** — между user actions и frontstage
- **Line of visibility** — между frontstage и backstage
- **Line of internal interaction** — между backstage и support
- **Time line** — слева направо, время progresses

### 3.3 Когда нужен blueprint vs CJM

| Контекст | Choose |
|----------|--------|
| Pure digital product | CJM |
| Product + human support | Blueprint |
| Service business (bank, hotel) | Blueprint always |
| Multi-system orchestration (e-commerce: order → fulfill → ship → return) | Blueprint |
| Dependency analysis (когда backend lag impacts UX) | Blueprint |
| Внутренний tool с employee actors | Blueprint |

### 3.4 Example: e-commerce return blueprint

```
USER ACTION:    Initiate return request via app
  ↓ (line of interaction)
FRONTSTAGE:     Returns form UI, automated email confirmation
  ↓ (line of visibility)
BACKSTAGE:      CS agent reviews case, ops team notified for label
  ↓ (line of internal interaction)
SUPPORT:        Order DB, label printer API, courier API,
                refund processor (Stripe), CRM notification
```

### 3.5 Output benefits

- Видно где **bottleneck** (e.g., refund delay = вендор Stripe webhook)
- Видно cross-functional ownership (CS vs Ops vs Product)
- Outage в одной системе → видно impact на user-facing layers
- Onboard new ops/support fast — they see end-to-end

---

## 4. Experience Map

CJM specific к одному продукту. **Experience Map** = generic для domain, не привязана к компании.

### 4.1 Когда

- Pre-product research (понять space до выбора positioning)
- Whitespace analysis (где нет solutions в общем journey)
- Industry-level analysis (как люди банкуют overall, не «как используют наш банк»)

### 4.2 Difference

| Аспект | CJM | Experience Map |
|--------|-----|----------------|
| Scope | Один продукт | Domain / industry |
| Tied to brand | Yes | No |
| Use | Improve product | Identify opportunity |
| Granularity | Detailed UI | High-level concepts |

### 4.3 Example: Experience Map для «getting AI coding help»

Generic stages:
- Encounter problem → Decide to ask AI → Choose tool → Frame query → Get response → Validate → Apply → Iterate

Без mention специфической tool (Claude / Cursor / Copilot). Используется для new product positioning.

---

## 5. Process: как построить journey map (workshop format)

### 5.1 Pre-work (1–2 weeks)

1. **Define scope** — какой juзер segment / job / period
2. **Gather research** — 5–8 user interviews, support data, analytics, sales calls
3. **Recruit stakeholders** — PM, design, eng, support, sales (5–8 people)
4. **Pre-circulate persona / JTBD** — base context

### 5.2 Workshop (4–6 hours)

#### Block 1 (45 мин): Context + persona alignment

- Re-introduce target persona / job
- Each participant shares 1 quote / observation from research
- Agree on scope (start of journey, end of journey)

#### Block 2 (60 мин): Stages

- Brainstorm stages (sticky notes)
- Cluster и agree on 5–7 stages
- Linear timeline на board

#### Block 3 (90 мин): Actions + Thoughts

- For each stage: list actions (one per sticky), based on research
- Thoughts layer — direct quotes preferred
- Critique: «Это assumption или из data?»

#### Block 4 (45 мин): Emotional curve

- For each stage: emotion (1–5 scale)
- Draw curve
- Identify peaks и valleys (Peak-End — см. `../01_foundation/03_laws_of_ux.md`)

#### Block 5 (60 мин): Pain points + opportunities

- For each stage: pain points
- Vote (dot voting) на top 3 pain points overall
- For top pains: brainstorm opportunities

#### Block 6 (30 мин): Wrap

- Owner для cleanup и formalization
- Next steps: validate → backlog → ship

### 5.3 Post-workshop (1 week)

- Designer cleans up в FigJam / dedicated tool
- Adds quotes, metrics, photos
- Reviews с участниками — corrections
- Publishes в Notion / Confluence + Slack

---

## 6. Pain points → opportunities → backlog

### 6.1 Process

```
PAIN POINT (observation)
   "5 of 8 users abandon onboarding at API key step"
   ↓
INSIGHT (why)
   "Users don't have key handy when starting; copy-paste from
    settings page is friction"
   ↓
OPPORTUNITY (what to design)
   "Auto-generate trial key; allow setup later"
   ↓
TASKS (Jira / Linear)
   1. Auto-generate sandbox key on signup
   2. Add 'skip for now' button to API key step
   3. Email reminder if не setup в 24h
   4. Track: % completing onboarding ↑
```

### 6.2 Prioritization matrix

```
                  IMPACT (на user / business)
                         ▲
              HIGH       │       HIGH
              EFFORT     │       VALUE
              ───────────┼───────────  ► EFFORT
              LOW        │       QUICK
              EFFORT     │       WINS
              LOW VALUE  │
```

Quick wins (low effort + high value) — first sprint.

### 6.3 Метрики для tracking

Each opportunity → metric. Иначе нет proof of impact.

Examples:
- Drop-off % at stage X (analytics)
- Time-to-value (custom event)
- NPS / SUS for stage (post-task survey)
- Support tickets re: stage (support data)

---

## 7. Tools (2026)

### 7.1 General-purpose collab

- **FigJam** — most flexible, integrates с Figma, free tier good
- **Miro** — alternative, more enterprise features
- **Mural** — workshop-focused, good templates
- **Lucidchart** — diagram-strong, persistent docs

### 7.2 Dedicated journey mapping

- **Smaply** — built specifically for service design / blueprints
- **Custellence** — journey-specific, Excel-friendly export
- **UXPressia** — templates, persona integration
- **Mindmiizer / TheyDo** — newer, AI-assisted (2026)

### 7.3 Hybrid с research data

- **Dovetail** — link CJM to actual research clips
- **Notably** — AI-suggested journey stages from interviews

### 7.4 Recommendation

Start: FigJam (zero learning curve, shared in design team).

Scale: dedicated tool (Smaply/TheyDo) если 5+ journey maps maintained ongoing.

---

## 8. Templates (sample structure)

### 8.1 CJM template (FigJam-friendly)

```
Title: [Persona] — [Job/Goal] — Journey Map
Date: [YYYY-MM-DD]
Owner: [Name]
Source data: [N interviews, M support tickets, analytics period]

Persona summary block (top-left)
Job statement (top-center)

Grid: 7 rows × 5–7 columns
Row 1: Stages
Row 2: Actions
Row 3: Thoughts (quotes)
Row 4: Emotions (sparkline)
Row 5: Touchpoints
Row 6: Pain points (red sticky)
Row 7: Opportunities (green sticky)

Footer:
- Top 3 pain points (voted)
- Top 5 opportunities → linked Jira/Linear
- Validation status per opportunity
```

### 8.2 Service Blueprint template

CJM template + 3 extra rows:
```
Row: Frontstage (visible UI / human actions)
Row: Line of visibility
Row: Backstage (internal employees / processes)
Row: Line of internal interaction
Row: Support systems (DB, APIs, vendors)
```

---

## 9. Validation: avoid fiction maps

### 9.1 Validation checklist

Each cell должна иметь source:
- Action — from interview transcript / observation / analytics
- Thought — direct quote (cite source)
- Emotion — supported by self-report / observed reaction
- Pain point — from research, не assumed
- Touchpoint — verified в product / actually used

### 9.2 Validation methods

- **Diary studies** — ongoing user log validates timeline
- **Re-interview** — show map to research participant, ask «правильно?»
- **Analytics overlay** — actual drop-off % aligns with assumed pain
- **Support data correlation** — tickets cluster around pain stages
- **Quant follow-up** — survey 50+ users with multi-choice based на map

### 9.3 Refresh schedule

| Trigger | Refresh? |
|---------|----------|
| Major product change | Yes |
| New persona | New CJM |
| Annual cycle (no big change) | Light review |
| Market shift | Yes |
| Research finding contradicts map | Update relevant section |

---

## 10. Common formats / outputs

### 10.1 Wall poster (workshop)

Large physical/digital poster. Used in workshops, leadership reviews. Best for **awareness** stage.

### 10.2 Interactive doc

Notion / Confluence page с links to research, metrics, related Jira. Best for **ongoing reference**.

### 10.3 Slide presentation

Linear walk-through stages. Best for **executive presentation**.

### 10.4 Embedded in design briefs

Excerpt of CJM in каждый design brief — reminds team of broader context.

---

## 11. Examples из real companies

### 11.1 Lego Service Blueprint (classic, 2009)

В кризис компании, blueprint показал, что customer experience suffered не из-за продуктов, а из-за post-sale support gap. Drove turnaround.

### 11.2 Adaptive Path / Capital One

Adaptive Path сделал banking journey maps, идentified «opening account» как 17-step process с многими drop-offs. Reduced до 5 steps.

### 11.3 Airbnb storyboards (2012)

Brian Chesky сделал «Snow White» — visual storyboards experience guest и host. Эволюция в современные journey maps. Drove design culture.

---

## 12. Red flags / частые ошибки

1. **Fiction map** — без research data, made-up
2. **Trophy on wall** — beautiful but не используется в decisions
3. **Too many stages** (>10) — granular = unreadable
4. **Только happy path** — нет error/edge stages
5. **Без emotions layer** — упускаешь Peak-End opportunities
6. **No pain points specifics** — generic «slow», not «3 sec delay at step X»
7. **Opportunity = solution** — leap прямо к UI design, не think alternatives
8. **No validation** — workshop output frozen as truth
9. **No metrics** — нельзя measure improvement
10. **One-time artifact** — не refreshed, обsoletes
11. **Service blueprint без backstage data** — angles missing
12. **Multiple personas merged** — не CJM а chaos
13. **No ownership** — кто maintain? Без owner — die в Notion
14. **Only designer-led** — without PM/eng/support участия — myopic
15. **Decoration vs decision tool** — sticker-art vs source of priorities

---

## 13. Practical: 1st CJM as junior/middle

### 13.1 Beginner-safe scope

- Single persona, single job
- 4–6 stages, не 12
- Source: 5 interviews + analytics review
- Output: FigJam board + 1-page Notion summary
- Time: 1–2 weeks total (research + workshop + cleanup)

### 13.2 Mistakes ожидать

- Слишком много detail в каждой клетке
- Pain points формулируешь как solutions
- Stage boundaries unclear (overlap)
- Emotions assumed without quotes

Все нормально на первом — iterate.

### 13.3 Win condition

«Был ли решён хотя бы 1 pain point на основании map?» — если да, CJM сработала.

---

## 14. Further reading

### Книги
- **Jim Kalbach — *Mapping Experiences*** (2nd ed, 2020, O'Reilly, ISBN 978-1492076636) — bible of journey mapping & blueprints.
- **Andy Polaine et al. — *Service Design: From Insight to Implementation*** (2013, Rosenfeld, ISBN 978-1933820330) — service design context.
- **Marc Stickdorn et al. — *This Is Service Design Doing*** (2018, O'Reilly, ISBN 978-1491927182) — comprehensive method book.
- **Kim Goodwin — *Designing for the Digital Age*** (2009, ISBN 978-0470229101) — Cooper-style scenarios + journeys.
- **James Kalbach — *The Jobs To Be Done Playbook*** (2020, ISBN 978-1933820682) — JTBD + journey mapping integration.

### Статьи
- [NN/g — Journey Mapping 101](https://www.nngroup.com/articles/journey-mapping-101/) — base intro.
- [NN/g — Service Blueprints: Definition](https://www.nngroup.com/articles/service-blueprints-definition/).
- [NN/g — Customer Journey vs Experience vs Service Blueprint](https://www.nngroup.com/articles/journey-mapping-vs-experience-mapping-vs-service-blueprint/).
- [Smashing Magazine — *A Beginner's Guide To User Journey Mapping*](https://www.smashingmagazine.com/2020/04/user-journey-mapping/).
- [Adaptive Path Guide to Experience Mapping](https://mappingexperiences.com/) — historical free guide (Kalbach).
- [Smaply blog](https://www.smaply.com/blog) — examples от tool vendor.

### Видео
- [IDEO — Service Design Workshop talks (YouTube)](https://www.youtube.com/@ideo) — example workshops.
- [Jim Kalbach talks on YouTube](https://www.youtube.com/@JimKalbach) — autor's talks.

---

## Cross-references

- [`02_user_interviews.md`](02_user_interviews.md) — source data для journey
- [`03_personas_jtbd.md`](03_personas_jtbd.md) — persona/JTBD as journey driver
- [`05_usability_testing.md`](05_usability_testing.md) — validation method
- [`01_methods_overview.md`](01_methods_overview.md) — где journey mapping в process
- [`../01_foundation/02_design_thinking_frameworks.md`](../01_foundation/02_design_thinking_frameworks.md) — Define-фаза artifact
- [`../01_foundation/03_laws_of_ux.md`](../01_foundation/03_laws_of_ux.md) — Peak-End rule для emotional curve
- [`../03_ux_design/02_user_flows.md`](../03_ux_design/02_user_flows.md) — flow diagrams (детальнее CJM на specific path)
- [`../03_ux_design/07_onboarding_user_success.md`](../03_ux_design/07_onboarding_user_success.md) — onboarding stage оптимизация

---

## Changelog

- **2026-04-20** — initial. CJM 7-layer anatomy, Service Blueprint with 3 lines, Experience Map, workshop process, validation, tools 2026, real examples.
