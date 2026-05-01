# 04 — Stakeholder communication: PM, eng, leadership, client

## TL;DR

Senior designer — interface между design и rest of org. Каждая роль stakeholder говорит на своём языке: **PM** — partnership про user/business outcomes; **eng** — early involvement, не «я нарисовал, ты имплементь»; **leadership** — language of metrics and business impact, не process; **client/agency** — expectations management, scope creep. Universal toolkit: **defending decisions** = data + user evidence + design principle (3 ножки штатива). Working backwards (Amazon PR/FAQ), RICE prioritization, trade-off matrix, «No» как полное предложение, «disagree and commit». Managing up — твоя ответственность, не manager's. Backend-dev mindset: think contracts. Каждый stakeholder — different contract: SLA, expectations, escalation path.

---

## 1. Базовая mental model для backend-dev

Backend-dev знает service contracts: каждый downstream service expects конкретный API, retries, error format. **Stakeholder = downstream service**:

- **PM contract**: roadmap input, decision rationale, ETA estimates.
- **Eng contract**: design specs, edge cases, handoff format.
- **Leadership contract**: outcome metrics, risks, ROI.
- **Client contract**: deliverables, milestones, scope boundary.

Каждый contract имеет:
- **Format expectations** (Notion vs Slack vs slide deck)
- **Cadence** (daily / weekly / quarterly)
- **Escalation path** (что делать когда контракт нарушен)

Designer без map of contracts → constant frustration. Designer с map → smooth org-fit.

---

## 2. Working with PM (Product Manager)

PM — **главный** stakeholder для большинства middle/senior designers.

### 2.1. Partnership, не executor

Anti-pattern: «PM пишет ticket → designer выполняет». Working pattern: PM + designer + tech lead = **product trio** (Marty Cagan term, см. [SVPG](https://www.svpg.com/articles/)).

Trio together:
- Решает что строить (priority).
- Discovery (research, interviews, prototypes).
- Validates с users.
- Scopes для delivery.

Designer's voice equal к PM's. Если company treats designer как «executor» — это junior org (или wrong company для middle/senior).

### 2.2. Что обсуждать с PM

| Topic | Frequency | Format |
|---|---|---|
| Roadmap planning | Quarterly | Slide deck / Notion doc |
| Sprint priorities | Weekly | 30-min sync |
| User research insights | As-arises | Notion / Loom video |
| Design exploration alternatives | Per project | Figma walkthrough |
| Trade-off decisions | Per project | Decision doc |
| Metrics review | Monthly | Dashboard share |

### 2.3. Push back правильно

Когда PM приносит «дизайн готовый» (sketch на bar napkin):

- ❌ Just implement to spec — устаревает quickly, теряешь leverage.
- ❌ «Я не делаю по чужим скетчам» — burns relationship.
- ✅ «Интересно, давайте проговорим user need за этим — может найдём better solution». Treat as first iteration on shared problem.

### 2.4. Provide options

Senior designer brings 2–3 alternatives с trade-offs:

```
Option A — Conservative
  - Less dev effort (S)
  - Lower risk
  - Smaller user impact

Option B — Reorganized
  - Medium effort (M)
  - Medium risk
  - Solves 80% pain

Option C — Bold redesign
  - Large effort (L)
  - Higher risk
  - Foundation for future features

Recommendation: Option B because [user evidence + business reason].
```

Это даёт PM choice без вынуждать «yes/no» decision.

### 2.5. PM smell tests

Знаки good PM:
- Asks «what do users say?» before features.
- Has metrics in head.
- Invites design к discovery, не just delivery.
- Actively partners, не only assigns.

Знаки problematic PM:
- Solution-first, не problem-first.
- «Just need a design for this» (no context).
- Hides metrics или makes them up.
- Surprises с deadlines.
- Measures по «количество ticket'ов».

С problematic PM — escalate сначала к manager, потом if no change — вопрос re-team / leave.

См. [`02_agile_scrum_for_designers.md`](02_agile_scrum_for_designers.md) для product trio в process.

---

## 3. Working with engineers

### 3.1. Early involvement (foundational principle)

Eng в design process **до handoff**, не после:

- **Project kickoff** — eng tech lead присутствует. Discusses feasibility, alternative approaches, hidden complexity.
- **Mid-design check-in** (1–2 раза за project) — show draft, ask «что бы было tricky to build?».
- **Pre-handoff review** — final mockup eng просматривает за 1–2 дня до handoff.

Без early involvement:
- Eng surprised в handoff («это не реализуемо»).
- Designer rework неделями.
- Trust erodes.

### 3.2. Speaking eng language

Не нужно учиться React, но **basic vocabulary** обязательно для middle/senior:

- Component, prop, state — fundamental.
- Breakpoint, viewport — responsive.
- Token, theme, variant — design system.
- API, endpoint, schema — что данные приходят как.
- LCP, INP, bundle size — performance.

См. [`../08_ai_era/04_design_engineer_future.md`](../08_ai_era/04_design_engineer_future.md) — где это глубже.

### 3.3. Handoff (link)

Подробно в [`05_dev_handoff_qa.md`](05_dev_handoff_qa.md).

### 3.4. Design QA (continuous responsibility)

Designer ревьюит implementation на staging — **по каждому feature**, не «когда time появится».

Format:
- Eng deploys to staging
- Designer opens staging URL
- Compares к Figma (or written spec)
- Comments в Linear/Jira issue: list of fixes
- Severity: blocker (ship-stopping), high, low

См. [`05_dev_handoff_qa.md`](05_dev_handoff_qa.md) section 8.

### 3.5. Pairing (high-leverage)

Best for:
- Complex motion / interactions.
- New shared component (designer + DE shape API together).
- Bug fixes на UI side.
- Onboarding new eng to design conventions.

30–60 min pair session часто saves 3+ hours back-and-forth.

### 3.6. Anti-pattern «throw over the fence»

«Я нарисовал в Figma, теперь это твоя problem». Eng implements best guess, дизайн ломается, designer complains. Spiral of distrust.

Fix: continuous involvement (см. § 3.1).

### 3.7. Anti-pattern «designer as detective»

Designer не знает, что shipped. Discovers через user complaints. Fix — staging access + automated screenshot diff (Chromatic / Percy).

См. [`../07_tools_stack/05_handoff_devmode_storybook.md`](../07_tools_stack/05_handoff_devmode_storybook.md).

---

## 4. Working with leadership (director / VP / CEO)

Different language. Leadership reads first 100 words. Decisions based на metrics, not process.

### 4.1. What they care about

- **Outcomes** (metrics moved): retention, conversion, NPS, churn, revenue.
- **Risk**: что can break, what's the blast radius.
- **Trade-offs**: time vs scope vs quality.
- **Strategic fit**: does this advance company goals.
- **Resource cost**: how many people-weeks.

### 4.2. What they don't care about

- Process detail («Double Diamond...»).
- Pixel-level decisions.
- Internal team drama.
- Competing tools used.

### 4.3. Format: TL;DR-first

Email / Slack / doc для leadership:

```
TL;DR: [Outcome / decision / ask in 1–2 sentences]

Context (1 paragraph)
Recommendation
Risks / trade-offs
Cost / timeline
Ask: [decision needed by when]
```

If they want detail, they'll ask. Don't dump 5 paragraphs.

### 4.4. Bring receipts

Defending design decision к VP без receipts = guess vs guess. With receipts:
- **User data**: «Из 12 user interviews, 9 cite X as pain».
- **Metric data**: «Onboarding completion is 47%, industry benchmark 68%.»
- **Comp analysis**: «Linear, Notion, Stripe all do X.»
- **Principle**: «Hick's law — too many choices reduces selection.» (см. [`../01_foundation/03_laws_of_ux.md`](../01_foundation/03_laws_of_ux.md))

### 4.5. Skip-level meetings

Senior+ designer сometimes meets с manager-of-manager (skip-level) quarterly. Use:
- Show outcomes (work shipped, metrics moved).
- Surface concerns (что blocking, что worried about).
- Get strategic context (where company headed).
- НЕ complain about manager.

### 4.6. Quarterly Business Review (QBR)

Many companies have QBR — design team's review с CEO/VP. 30 min slide deck:

```
Slide 1: Theme of quarter
Slide 2: Top 3 wins (metrics)
Slide 3: Top 3 challenges
Slide 4: Q+1 priorities
Slide 5: Asks (resources, decisions)
```

Practice. Don't wing it. Это твоя most-leveraged 30 minutes того quarter'а.

### 4.7. Anti-pattern «defending design taste»

«Это наш standard», «designer team feels strongly» — без data — leadership ignore.

Fix: ground в user/metric/principle.

---

## 5. Working with client (agency / freelance)

Different game. Client управляет budget, не co-worker.

### 5.1. Expectations management (foundational)

**Statement of Work (SOW)** в начале:
- Deliverables list (specific, e.g., «5 high-fidelity screens, 1 prototype, 1 handoff doc»)
- Out-of-scope explicit (e.g., «brand identity not included»)
- Revision limit («2 rounds of revision included»)
- Timeline milestones
- Payment schedule

Без SOW — every conversation re-negotiation.

### 5.2. Scope creep

«Можно ещё» — client default. Scope creep is the #1 killer of agency profit.

Tactics:
- Reference SOW: «Sure, let's discuss — it's outside scope, will need a change order».
- Time-box exploration: «I can spend 2 hours on this; if it requires more, change order».
- Bundle: «Add 3 minor changes for $X, save vs individual».

### 5.3. Communication cadence

- **Weekly status** email (Friday) — что shipped, что next, blockers.
- **Mid-project review** — show direction, get sign-off before continuing.
- **Final delivery** — handoff doc + walkthrough video + 30-day support window.

### 5.4. Defending vs accommodating

Client sometimes wants generic «make it pop». 70% time — push back с principle. 30% time (when not core) — accommodate (it's their site, не yours).

Rule: hill to die on = user safety / accessibility / brand consistency. Hill to compromise = subjective taste.

### 5.5. Anti-pattern «agree to everything»

Client respects expert. Yes-man designer = no value over freelancer.

### 5.6. Anti-pattern «ignore client business»

Designer ignoring business reality — «but my taste» — gets fired.

### 5.7. Contracts

Always written. Tools: HelloSign, Bonsai, And.co, hand-rolled MS Word + PDF + DocuSign. Не handshake.

---

## 6. Universal toolkit (works для all stakeholders)

### 6.1. Defending decisions: 3-legged stool

```
        DECISION
       /    |    \
   DATA  USERS  PRINCIPLES
```

Strong defense touches all 3:
- **Data**: «Conversion rate dropped 12% on previous design».
- **Users**: «User research показывает X cite Y pain».
- **Principles**: «Fitt's law — larger target reduces error» / «Jakob's law — match user mental model».

If decision rests на 1 leg — wobbly. 2 legs — defensible. 3 legs — bulletproof.

### 6.2. Working Backwards (Amazon PR/FAQ)

Amazon's mechanism: write press release **before** building.

Format:
1. **Press Release** (1 page) — imagine product launched. What's headline, customer benefit, key features?
2. **FAQ** (1–2 pages) — anticipate questions: Why? How does it work? What's tech? What's risk?

Forces clarity вtotal design. Если PR sounds boring — feature isn't worth building.

См. [Working Backwards book](https://www.workingbackwards.com/) by Colin Bryar & Bill Carr.

### 6.3. RICE prioritization

For multi-feature decisions:
- **Reach** — how many users affected (per quarter)?
- **Impact** — how much per user (massive=3, high=2, med=1, low=0.5, minimal=0.25)?
- **Confidence** — how sure about R+I (high=100%, med=80%, low=50%)?
- **Effort** — person-weeks?

```
Score = (R × I × C) / E
```

Higher = priority. Used by Intercom, others. Useful framework для cross-functional convos.

См. [Intercom RICE explanation](https://www.intercom.com/blog/rice-simple-prioritization-for-product-managers/).

### 6.4. Trade-off matrix

Когда defending recommendation, show trade-offs explicitly:

```
            | Speed | Quality | Cost  | Risk
Option A    |   ✓✓✓ |   ✓     |   $   |  Low
Option B    |   ✓   |   ✓✓✓   |   $$  |  Med
Option C    |   ✓✓  |   ✓✓    |   $$$ |  High

Recommendation: B because [Quality matters most for retention].
```

Forces stakeholder choice in same vocabulary.

### 6.5. «No» как полное предложение

Когда asked для что не стоит делать:
- «No» (period). Не «no, but maybe...».
- Clear, short, не apologetic.
- Then optionally: «Here's what we should do instead [alternative]».

Junior designer says «yes» к everything → over-commits, ships poorly. Senior says «no» tactfully.

См. [Greg McKeown «Essentialism»](https://gregmckeown.com/book/essentialism/).

### 6.6. «Disagree and commit»

Бесcus's principle. After hearing all sides, decision made (often by leadership):
- If you agreed — execute.
- If you disagreed — say so on record, then commit fully to execute.
- НЕ passive-aggressive («I told you so» when fails).
- НЕ undermine in implementation.

Это about productive disagreement, not consensus-paralysis. Bezos formalized в Amazon ([2017 letter](https://www.aboutamazon.com/news/company-news/2016-letter-to-shareholders)).

### 6.7. Managing up (your responsibility)

Manager не auto-magically knows что you need. Your job:
- Weekly status update (3 things shipped, 2 priorities next, 1 ask).
- Surface blockers EARLY.
- Bring solutions, не only problems.
- Provide context for promo (don't wait для performance review).

См. [Camille Fournier's «The Manager's Path»](https://www.amazon.com/Managers-Path-Leaders-Navigating-Growth/dp/1491973897) (для understanding managers).

---

## 7. Communication по format'у

### 7.1. Slack (high-volume, low-formality)

- DMs: confidential / 1:1 quick.
- Public channels: anything else.
- Threads: detailed discussion (don't pollute main channel).
- @mention only when reply needed.
- No 1-line followups: combine.
- Async expectation: response within 24h not 24 min.

### 7.2. Email (low-volume, formal)

- For external (client, vendor, recruiter).
- Internal: rare.
- Subject line: action expected.
- TL;DR-first.

### 7.3. Notion / Confluence (long-form, persistent)

- Decision docs.
- Project briefs.
- Research synthesis.
- Onboarding.

### 7.4. Loom (async video)

- Walkthrough Figma file.
- Critique deliverable.
- Onboarding training.
- Replace 30-min meeting often.

### 7.5. Synchronous meeting

- High-stakes decisions.
- Brainstorming.
- 1:1s.
- Critique sessions.

Default: **async**. Sync only when specifically needed.

См. [`01_daily_process.md`](01_daily_process.md) для time budgeting.

---

## 8. Difficult conversations

### 8.1. «Your design is wrong» (from PM/leadership)

Steps:
1. **Listen fully** — don't defend immediately.
2. **Restate** — «Let me make sure I understand: you're saying X».
3. **Ask why** — «What's driving this concern?».
4. **Differentiate** — preference vs principle vs constraint.
5. **Propose path** — «I'd want to validate с users before changing» / «Let me think and respond tomorrow».

Не cave immediately. Не defensive immediately. Calibrated middle.

### 8.2. «We need to ship faster» (timeline pressure)

Reframe в trade-off:
- «We can ship in N days if we cut X scope».
- «We can ship feature complete in N days, but a11y / edge cases в follow-up».
- «We can ship as currently designed — known risk: Y».

Force decision in language of trade-offs.

### 8.3. Eng пушит back на design

Steps:
1. **Understand technical constraint** (ask «what's hard about it?»).
2. **Find creative middle**: «Что если вместо drag-drop — buttons reorder?».
3. **If genuinely impossible** — accept, document why, find alternative.
4. **If laziness disguised as «hard»** — escalate к eng manager.

### 8.4. Politely declining

«Can you just make this small change?»

- ✅ «Sure, that'll fit в next sprint — adding to backlog now».
- ✅ «That's larger than it looks — let me get back to you with rough estimate».
- ✅ «I'd rather not — it conflicts с DS direction. Here's alternative.»

Не «yes» under pressure when you mean «no».

### 8.5. Bad feedback от leadership

VP says «make it more bold». You think it's already bold.

- ❌ Just do it.
- ❌ Argue principle.
- ✅ «Interesting — can you point me к example of "bold" you have in mind? I want to make sure we align on direction».

Get them grounded в specifics.

### 8.6. Ego-clash с another designer

Other designer rejects your work in crit с personal tone.

- Don't escalate в crit (it's not place).
- Address 1:1 after: «I felt X comment was personal — was it intentional?».
- If pattern — manager involve.

См. [`03_design_critique.md`](03_design_critique.md) для psychological safety.

---

## 9. Anti-patterns

### 9.1. Yes-man

Saying yes к everything → over-commit, miss deadlines, ship sloppy.

### 9.2. Hero mode

«I'll work weekends to ship» — sometimes occasionally OK, never sustainable. Burns out, sets bad precedent.

### 9.3. Solo designer

Don't loop в PM/eng/research. Build something nobody asked for.

### 9.4. Defensive in critique

«It's because you don't understand». Burns trust, kills critique culture.

### 9.5. Passive-aggressive

«Sure, that's totally what I'd do» (with eye roll). Toxic. Just say no clearly.

### 9.6. Public disagreement, private agreement

Argue в meeting, then complain in DM. Confuses team, undermines.

### 9.7. Not managing up

Wait for manager to «notice your work». They won't. Surface explicitly.

### 9.8. Skip 1:1s

Cancelling 1:1 reglarly = signal of lower priority. Reschedule, не skip.

### 9.9. Communication через Slack-only

Some decisions need doc / sync. Slack alone не sufficient.

### 9.10. Skip QBR / planning meetings

«I'm IC, don't care about strategy». Senior IC participate в strategy. Otherwise career ceiling.

---

## 10. By stakeholder type — quick reference

| Stakeholder | What they want | Format | Frequency | Anti-pattern |
|---|---|---|---|---|
| PM | Partnership, options, decisions | Sync + decision doc | Weekly + ad-hoc | Order-taker mode |
| Eng | Early involvement, clear handoff, QA | Pair sessions, PR review | Per project | Throw over fence |
| Tech Lead | Feasibility input, performance constraints | Sync at kickoff | Per project | Assume yes |
| Product Director | Outcomes, risks, strategy fit | Slide deck, doc | Monthly + QBR | Process talk |
| VP / CEO | Metrics, ROI, business impact | TL;DR, slides | Quarterly | Pixel detail |
| Other Designer | Crit, calibration, support | Crit, async Figma | Weekly | Ego conflict |
| Client | Deliverables, milestones, ROI | SOW, weekly status | Weekly + checkpoints | Scope creep |
| Marketing | Brand consistency, asset specs | Async + monthly sync | Monthly | Ignore |
| CX / Support | User feedback, common issues | Monthly review | Monthly | Defensive |
| Sales | Demo flows, objection handling | Per demo | Ad-hoc | Last-minute |
| Compliance/Legal | Edge cases, copy review | Pre-launch review | Per launch | Skip |
| Recruiting | Future-team capacity needs | Quarterly | Quarterly | Ignore |

---

## 11. Tools (2026)

| Use case | Tool |
|---|---|
| Async writing | Notion, Linear, GitLab |
| Slack hygiene | Slack DND, status, scheduled send |
| Async video | Loom, Cleanshot X, Tella |
| Decision docs | Notion templates, ADR-style markdown |
| Slide deck (leadership) | Pitch, Keynote, Canva |
| Project plan | Linear projects, Notion timeline, Asana |
| 1:1 notes | Notion 1:1 template, Reflect |
| Calendar booking | Cal.com, Calendly |
| Client comms | Loops, Front, Superhuman |
| Contracts | HelloSign, DocuSign, Bonsai |
| Stakeholder map | Whimsical, FigJam |

---

## 12. Working examples

### 12.1. Linear (designer + PM + eng = trio)
Founders write public о practice. Each project — designer + 1–2 eng + PM. Async docs heavy. Decision logs в Notion.
[Linear blog](https://linear.app/blog).

### 12.2. Stripe (formal stakeholder map)
Stripe known для documentation discipline. Every project — written brief, decision log. Less Slack, more docs.

### 12.3. Basecamp (Shape Up + light comms)
6-week cycles, minimal stakeholder noise. Hill chart как primary update. Less standup, more async.

### 12.4. Vercel (DE blurs roles)
DE owns design + code → fewer handoff stakeholders. PM more strategy, less detail.

### 12.5. Amazon (PR/FAQ)
Working Backwards built into culture. Every feature starts с press release.

См. [Working Backwards book](https://www.workingbackwards.com/).

---

## 13. Further reading

- [Marty Cagan «Inspired»](https://www.svpg.com/books/inspired/) — product trio, partnership
- [Marty Cagan blog (SVPG)](https://www.svpg.com/articles/) — articles weekly
- [«Working Backwards» — Colin Bryar, Bill Carr](https://www.workingbackwards.com/) — Amazon PR/FAQ
- [«Crucial Conversations» — Patterson et al.](https://cruciallearning.com/crucial-conversations-book/) — difficult conversations
- [«Essentialism» — Greg McKeown](https://gregmckeown.com/book/essentialism/) — saying no
- [«The Manager's Path» — Camille Fournier](https://www.amazon.com/Managers-Path-Leaders-Navigating-Growth/dp/1491973897) — understanding management
- [Jeff Bezos 2016 shareholder letter](https://www.aboutamazon.com/news/company-news/2016-letter-to-shareholders) — disagree and commit
- [Lara Hogan «Resilient Management»](https://larahogan.me/management/) — practical playbook
- [Julie Zhuo «The Making of a Manager»](https://www.juliezhuo.com/book/manager.html) — designer turned manager perspective

---

## Cross-references

- [`01_daily_process.md`](01_daily_process.md) — meeting time budget
- [`02_agile_scrum_for_designers.md`](02_agile_scrum_for_designers.md) — process integration
- [`03_design_critique.md`](03_design_critique.md) — feedback culture
- [`05_dev_handoff_qa.md`](05_dev_handoff_qa.md) — eng partnership
- [`../01_foundation/03_laws_of_ux.md`](../01_foundation/03_laws_of_ux.md) — principles for citation
- [`../02_ux_research/`](../02_ux_research/) — bringing user data to convo
- [`../11_career/04_seniority_career_path.md`](../11_career/04_seniority_career_path.md) — stakeholder mgmt по уровням

---

## Changelog

- **2026-04-20** — создан. Структура: stakeholder map, PM/eng/leadership/client разделы, universal toolkit (3-legged stool, Working Backwards, RICE, trade-off, «No» как полное предложение, disagree-and-commit), difficult conversations, by-stakeholder reference table.
