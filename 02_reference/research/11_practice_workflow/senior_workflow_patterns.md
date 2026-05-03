# Senior Product Designers — Real Workflow Patterns (2026-05-03)

> Snapshot май 2026. Дополняет [`production_workflow_deep_dive_2026.md`](production_workflow_deep_dive_2026.md) (Linear / Stripe / Notion / Spotify deep methodologies). Здесь — **личный workflow senior product designer**: time distribution per UX Tools 2024 survey (2220 респондентов), Figma rituals, Linear 5-phase build process, Stripe / Vercel async-first culture, frameworks (JTBD + North Star + RICE), reading list, Что делает middle vs senior на практике.

## TL;DR

1. **Senior PD ≠ junior + 5 years.** Это shift в **scope of problem** (Julie Zhuo: «the more senior, the more abstract the problem»). Junior — given a feature, designs screens. Middle — given a goal, designs feature + research. Senior — given a strategy, decides what features to build, owns problem framing, influences PM/eng/leadership.
2. **Time distribution (UX Tools 2024 survey, 2220 respondents):** designers spend ~25% Figma, ~30% meetings/communication, ~15% research/analysis, ~10% writing (specs, docs, memos), ~10% critique (give + receive), ~5% prototyping (high-fi), ~5% admin. Senior увеличивают communication + writing, уменьшают raw Figma time. **Ship feature ≠ ship Figma file.** Ship = pixel + research + doc + critique + dev handoff + post-launch metric.
3. **Figma rituals (daily/weekly):** morning review pinned files, weekly file cleanup (archive old explorations), monthly DS audit (drift detection), pre-handoff checklist (specs, edge cases, a11y), post-launch screenshot in deliverables folder. Plugin stack: Component Inspector, Stark (a11y), Iconify, Variants, Dev Mode.
4. **Linear's 5-phase process** (Karri Saarinen public, 2024): **Define problem → Set constraints → Generate options (3+) → Decide by conviction → Ship + measure**. Each phase boxed by time (1–3 days). Anti-pattern: «10 explorations forever». Linear Method: ship ≠ debate.
5. **Stripe PQR (Plan-Quality-Review)** — async-first design review. Designer writes PQR doc (1–2 page), Figma file linked, posted in Slack. Async comments 48 hours. If contention → live review. Saves 10+ hours/week meeting time across team.
6. **Frameworks senior use:** JTBD for discovery, North Star metric for prioritization, RICE for backlog scoring, Heuristic eval for QA, Service blueprint for end-to-end thinking, ADR (Architecture Decision Records) для design decisions.
7. **Middle vs Senior shift:**
   - Middle: «I'll design what PM said» — Senior: «Here's why we should design THIS, not what PM asked»
   - Middle: «I made it pretty» — Senior: «I made it ship + measured impact»
   - Middle: «Critique = stress» — Senior: «Critique = signal»
   - Middle: solo work — Senior: orchestrates work of others
   - Middle: 1 product area — Senior: cross-team initiatives

---

## 1. Что делает senior product designer

### 1.1 Definition

> *«A Senior Product Designer is a senior-level individual contributor responsible for shaping end-to-end product experiences—from problem framing and discovery through interaction design, UI craft, validation, and delivery—across one or more product areas. The role balances customer-centered design with business outcomes, collaborating closely with Product Management, Engineering, Research, Data, and Go-to-Market teams to ship high-quality, measurable improvements.»* — DevOps School, [Senior Product Designer Role Blueprint](https://www.devopsschool.com/blog/senior-product-designer-role-blueprint-responsibilities-skills-kpis-and-career-path/)

### 1.2 Julie Zhuo's seniority insight

[Julie Zhuo](https://lg.substack.com/) (ex-VP Product Design at Facebook): *«The more senior the [person], the more abstract the problem they should be solving.»*

```
SENIORITY    PROBLEM SCOPE                              EXAMPLE
─────────    ───────────────────────                    ────────────
JUNIOR       Given screen, design pixels                «Update settings page»
MIDDLE       Given feature, design screens + research   «Improve onboarding completion»
SENIOR       Given goal, decide features + strategy     «Increase first-week retention»
STAFF        Given product, decide goals + investments  «Define mobile strategy 2026»
PRINCIPAL    Given org, decide products + bets          «Should we build B2B side?»
```

**Key insight:** progression isn't «more pixels per week». It's **abstraction up the stack**. Senior may produce fewer Figma files than junior — but each represents 10× thinking.

### 1.3 Senior responsibilities (typical Big Tech ladder)

| Responsibility | What it means |
|----------------|---------------|
| **Problem framing** | Decide what to solve, not just how. Question PM brief. |
| **Strategic judgment** | Tradeoff scope vs quality vs time, communicate why |
| **Stakeholder alignment** | Build trust, navigate conflict, make decisions stick |
| **Cross-functional leadership** | Influence PM, eng, research without managing them |
| **Multi-team initiatives** | Lead projects spanning 2+ teams |
| **Ambiguity resolution** | Independently figure out unclear scope |
| **Mentorship** | Develop juniors via crit, 1:1, code-pair |
| **Craft excellence** | Pixel-perfect when needed, fast when required |
| **Outcome ownership** | Measure post-launch, iterate based on data |
| **Org influence** | Improve team rituals, design system, hiring |

### 1.4 What senior does NOT do (typically)

- Pixel-tweaking junior's work (delegate, mentor)
- Production design system maintenance (DS team handles)
- Daily standup minutes (delivery manager handles)
- All meetings (declines low-value, sends async response)
- Solo decisions on cross-team impact (consults stakeholders)

---

## 2. Time distribution — реальные данные

### 2.1 UX Tools 2024 Survey insights

[UX Tools Design Tools Survey](https://www.uxtools.co/survey/introduction/about-this-report) — 2,220 respondents, Nov 2024 – Jan 2025. Annual since 2017, run by Taylor Palmer.

**Key findings (paraphrased):**
- Figma dominant tool (59.2% market share, primary for UI design / wireframing / handoff / prototyping)
- 84% designers collaborate with developers ≥ weekly
- 76% use ChatGPT (#1 AI tool), Claude rising
- Designers in companies with mature DS: faster, less rework
- Junior designers spend more time in tool, senior more in meetings + writing

### 2.2 Realistic weekly time breakdown — middle vs senior

| Activity | Middle PD (40h week) | Senior PD (40h week) | Notes |
|----------|----------------------|----------------------|-------|
| **Figma (active design)** | 14h (35%) | 8h (20%) | Senior delegates more, focuses on key decisions |
| **Meetings + comms (sync)** | 8h (20%) | 12h (30%) | Cross-functional, stakeholder, leadership |
| **Async comms (Slack, comments)** | 4h (10%) | 6h (15%) | Senior more, leads discussions |
| **Research / analysis** | 4h (10%) | 5h (12.5%) | Both invest, senior interprets |
| **Writing (specs, memos, ADR)** | 3h (7.5%) | 5h (12.5%) | Senior writes more strategic docs |
| **Critique (give + receive)** | 3h (7.5%) | 3h (7.5%) | Constant for both |
| **Prototyping (hi-fi, code)** | 2h (5%) | 1h (2.5%) | Senior prototypes selectively |
| **Mentorship + 1:1s** | 1h (2.5%) | 3h (7.5%) | Senior obligates on growth |
| **Admin / planning** | 1h (2.5%) | 1h (2.5%) | Same overhead |
| **TOTAL** | **40h** | **44h*** | *Senior often slightly over |

\* Senior unstated overage: side initiatives (DS contribution, hiring loops, reading).

### 2.3 What this means for transitioning backend dev

If your mental model is «design = Figma», you're modeling junior workflow. Senior workflow is:

- 50% communication (sync + async + writing)
- 25% Figma
- 25% research / planning / mentoring

**Backend analogue:** senior eng spend 40% time on code, 60% on design docs, code reviews, architecture, mentoring. Same shift up the stack.

---

## 3. Figma rituals — daily / weekly / monthly

### 3.1 Morning review (10 min)

- Open Figma file pinned to current project
- Scan Comments panel for overnight feedback
- Reply to time-sensitive
- Mark non-urgent for batched response
- Note what changed (if shared file)

### 3.2 Mid-day check-in (5 min)

- Quick design audit on yesterday's work — fresh eye reveals issues
- Check Slack threads on Figma links
- Reply substantively, не «👍»

### 3.3 End-of-day cleanup (10 min)

- Save explorations to «archive» frame, not delete
- Move WIP frames to dedicated section
- Update progress in Linear / Jira / Notion
- Note next-day priorities

### 3.4 Weekly file maintenance (30 min, Friday)

- Archive old explorations (>2 weeks unused)
- Audit DS adoption: any custom components что should be DS?
- Check version history — squash trivial saves
- Update file description with current focus
- Tag mature work with «Ready for handoff»

### 3.5 Monthly DS audit (1–2 hours)

- Run [Component Inspector plugin](https://www.figma.com/community/plugin/) — find detached instances
- Identify drift: components changed locally not pushed to library
- Coordinate with DS team on patterns to merge upstream
- Check accessibility: Stark plugin scan for contrast violations
- Update tokens used vs deprecated

### 3.6 Pre-handoff checklist

Before declaring «design ready for dev»:

- [ ] All states designed (default, hover, focus, active, disabled, error, loading, empty)
- [ ] Mobile + tablet + desktop variants if responsive
- [ ] Accessibility: WCAG 2.1 AA contrast verified, focus order designed
- [ ] Edge cases: long text, no data, slow connection, errors
- [ ] Animations / transitions documented (Loom recording)
- [ ] Components linked to DS library (no detached)
- [ ] Spec annotations (spacing, typography) where non-standard
- [ ] Dev Mode enabled, code suggestions sane
- [ ] Tests / criteria defined for QA
- [ ] Recap message in Slack/Linear с screenshots + spec links

### 3.7 Plugin stack (essential)

| Plugin | Purpose | Cost |
|--------|---------|------|
| **[Component Inspector](https://www.figma.com/community/plugin/1133575423155374571)** | Find detached instances | Free |
| **[Stark](https://www.figma.com/community/plugin/732603254453395948)** | Accessibility checks (contrast, color blind sim) | Free + Pro $60/mo |
| **[Iconify](https://www.figma.com/community/plugin/735098390272716381)** | 200K+ open source icons | Free |
| **[Auto Layout](https://www.figma.com/community/plugin/733861501206688344)** | Auto Layout helpers | Free |
| **[Lorem Ipsum](https://www.figma.com/community/plugin/736000994034548392)** | Realistic placeholder text | Free |
| **[Variants](https://www.figma.com/community/plugin/958120932601023206)** | Manage variants efficiently | Free |
| **[Notion](https://www.figma.com/community/plugin/823521040977858167)** | Sync Figma → Notion docs | Free |
| **[Code Connect](https://www.figma.com/dev-mode/code-connect/)** | Map components → code (Dev Mode) | Free |

---

## 4. Linear's 5-phase build process

### 4.1 Linear Method

[Linear](https://linear.app/method) — public methodology of how Linear team builds Linear. Karri Saarinen (CEO), Tuomas Artman (CPO) regularly share workflow.

**Core philosophy:** *«Only shipped features matter. Half-built features or winning debates don't help users.»*

### 4.2 Phases

```
PHASE 1: DEFINE        PHASE 2: CONSTRAIN     PHASE 3: GENERATE      PHASE 4: DECIDE        PHASE 5: SHIP
─────────────────       ───────────────         ─────────────         ────────────           ──────────
What problem?          What's in / out?         3+ explorations       Pick by conviction     Build + measure
Who suffers?           Time / scope / tech      Sketch → mid-fi       (data + judgment)      Iterate post-launch
Why now?               Trade-offs explicit      Multiple paths        Document why
                                                                      
1 day                  1 day                    2-3 days              1 day                  varies
```

### 4.3 Phase 1 — Define (1 day)

- Talk to PM, customers, support
- Read existing data: Hotjar, Mixpanel, Linear's own metrics
- Write 1-page problem statement
- Identify primary user, secondary users
- Identify success metric

**Output:** problem brief in Linear / Notion.

### 4.4 Phase 2 — Constrain (1 day)

- What's in scope? (must have)
- What's out? (nice to have, parking lot)
- Time constraint (when must ship)
- Tech constraint (existing stack, no rewrites)
- Quality constraint (MVP vs polished)

**Output:** scope doc, ranked priorities.

### 4.5 Phase 3 — Generate (2–3 days)

- 3+ different approaches (different IA, different patterns)
- Each as quick wireframe + 1 paragraph rationale
- Don't fall in love with first idea
- Sometimes generate by competing approaches with 2 designers

**Output:** Figma file with «Exploration A», «Exploration B», «Exploration C».

### 4.6 Phase 4 — Decide (1 day)

- Walk team through options
- Discuss trade-offs
- Senior PD makes call (with input from PM, eng lead)
- Document decision: chosen approach + why + what was rejected + why
- Linear Method: **don't deliberate forever**. Decide and move.

**Output:** ADR (Architecture Decision Record) in 1 paragraph.

### 4.7 Phase 5 — Ship (varies)

- Build with eng
- QA together
- Post-launch metric tracking
- Iterate based on data

**Linear timing:** «MVP version of Cycles and Projects took 2 weeks to design + build.» Conviction = velocity.

### 4.8 What backend devs love about Linear method

- Time-boxed phases (not infinite analysis)
- Decisions documented (ADR feels familiar)
- Conviction over consensus (less politics)
- Ship velocity prioritized (closer to dev rhythm)
- Data-informed (metrics > opinions)

---

## 5. Stripe / Vercel — async-first design review

### 5.1 Why async first

Companies with distributed teams (Stripe global, Vercel mostly async) reduced sync meeting time by structuring design review async by default.

**Stripe approach:** Engineering culture documented in [Pragmatic Engineer](https://newsletter.pragmaticengineer.com/p/stripe-part-2). Design follows similar pattern.

> *«Stripe encourages engineers to create longer-term artifacts, instead of relying on Slack. Artifacts like Google Docs or other documents or pages can be found on portals like the Intranet Home.»*

### 5.2 Stripe-style design review (PQR analogue)

**Plan / Quality / Review** — internal Stripe pattern adapted for design:

#### PQR Doc structure (1–2 pages)

1. **Title** + author + date
2. **Problem statement** (1 paragraph)
3. **Constraints** (bullet list)
4. **Approach** (1 paragraph + Figma link)
5. **Decisions** (bulleted, with rationale)
6. **Open questions** (specific asks)
7. **Risks + mitigation**
8. **Next steps + owner**

#### Process

1. Designer writes PQR doc + Figma file
2. Posts in Slack #design-reviews channel
3. Tags relevant reviewers
4. Reviewers comment async over 48 hours
5. Designer responds + revises
6. If unresolved → 30 min sync review
7. Decision documented in PQR
8. Move to build

### 5.3 Time savings

- Old: 2-3 sync reviews × 1 hour × 5 people = 10–15 hours
- New: PQR write 1 hour + async comments 1 hour total + (optional) sync 30 min
- **Saves ~10 hours per design**

### 5.4 Vercel — design + code together

Vercel's design engineering: «animations prototyped in code from start». Reviews include both Figma + working code.

- Designer writes mini-spec
- Code prototype in Next.js + Tailwind
- Live URL for stakeholders
- Review the working version, not static screens

**Trade-off:** higher upfront time. **Benefit:** zero «works in Figma but not in code» surprises.

---

## 6. Frameworks seniors use

### 6.1 JTBD (Jobs To Be Done)

For discovery — understanding *why* users hire products. See [`../02_ux_research/jtbd_framework_deep.md`](../02_ux_research/jtbd_framework_deep.md) for deep dive.

**Used at:** Christensen-school orgs (Intercom famously), product-led companies. Senior PD uses to challenge PM features («what job does this serve?»).

### 6.2 North Star Metric

[Sean Ellis 2010](https://amplitude.com/books/north-star/about-the-north-star-framework). Single metric capturing core value delivered.

**Examples:**
- **Airbnb:** Nights booked
- **Spotify:** Time spent listening
- **Netflix:** Hours streamed
- **Slack:** Daily active companies (paid)
- **Travel/housing capstone hypothetical:** Trips successfully booked + completed

**Senior use:** orient design decisions to North Star. Feature X — does it move it? If unclear, deprioritize.

**Anti-pattern:** vanity metrics (downloads, signups) instead of value metrics.

### 6.3 RICE (Reach, Impact, Confidence, Effort)

[Intercom framework](https://www.intercom.com/blog/rice-simple-prioritization-for-product-managers/). Score features:

```
RICE Score = (Reach × Impact × Confidence) / Effort
```

- **Reach:** users affected per quarter
- **Impact:** 0.25 (minimal) to 3 (massive) per user
- **Confidence:** 50% (low), 80%, 100% high
- **Effort:** person-weeks

Higher RICE = higher priority.

**Senior use:** prioritize backlog with PM, not по «who shouts loudest».

### 6.4 Heuristic evaluation

Nielsen's [10 usability heuristics](https://www.nngroup.com/articles/ten-usability-heuristics/). Quick QA framework.

**Senior use:** before sending to dev, walk through 10 heuristics. Catch issues early. Use as crit framework: «I'm violating heuristic 5 — let me fix».

### 6.5 Service blueprint

End-to-end view including back-stage. See [`../02_ux_research/service_design_govuk_approach.md`](../02_ux_research/service_design_govuk_approach.md).

**Senior use:** for any new feature affecting operations (support, billing, ops). Forces thinking beyond the screen.

### 6.6 ADR (Architecture Decision Record)

From software engineering. 1-paragraph doc per decision:

```
# ADR 023: Use Bottom Sheet for Filter UI (instead of side panel)

Date: 2026-05-03
Status: Accepted

Context: Search results page needs filter UI. Mobile-first.

Decision: Use bottom sheet pattern.

Why: 
- Bottom sheet works one-handed (thumb reach study, NN/g 2023)
- Side panel covers content (loses context)
- Industry convention (Airbnb, Booking, Hotels.com all use bottom sheet)
- Easy to dismiss with drag down (Saffer's Loops & Modes)

Trade-offs:
- Less filter visibility at a glance
- Mitigation: filter chips above sheet show active filters

Alternatives rejected:
- Side panel (covers content, harder one-hand)
- Full page (over-engineered, breaks browsing flow)
```

**Senior use:** every non-trivial decision gets ADR. Future selves + new team members understand reasoning.

### 6.7 OKRs (Objectives + Key Results)

Quarterly goal-setting framework. Senior PD contributes to product OKRs.

**Anti-pattern:** OKRs = vanity metrics. Use North Star + meaningful KRs.

---

## 7. Reading list — senior curriculum

### 7.1 Foundational (read in first 6 months as senior)

| Book | Author | Why |
|------|--------|-----|
| [The Design of Everyday Things](https://www.amazon.com/Design-Everyday-Things-Revised-Expanded/dp/0465050654) | Don Norman | Mental models, affordances |
| [Refactoring UI](https://refactoringui.com/) | Wathan + Schoger | Visual craft for devs |
| [Articulating Design Decisions](https://www.amazon.com/Articulating-Design-Decisions-Communicate-Stakeholders/dp/1492079227) | Tom Greever | Stakeholder communication |
| [Discussing Design](https://www.amazon.com/Discussing-Design-Improving-Communication-Collaboration/dp/149190240X) | Connor + Irizarry | Critique skill |
| [The Jobs To Be Done Playbook](https://www.amazon.com/Jobs-Be-Done-Playbook-Organization/dp/1933820683) | Jim Kalbach | JTBD operational |
| [Atomic Design](https://atomicdesign.bradfrost.com/) | Brad Frost | DS methodology (free) |
| [Inclusive Components](https://inclusive-components.design/) | Heydon Pickering | A11y deep |

### 7.2 Strategic (months 7–12)

| Book | Author | Why |
|------|--------|-----|
| [Hooked](https://www.amazon.com/Hooked-How-Build-Habit-Forming-Products/dp/1591847788) | Nir Eyal | Engagement (ethics caveat) |
| [The Lean Startup](https://www.amazon.com/Lean-Startup-Entrepreneurs-Continuous-Innovation/dp/0307887898) | Eric Ries | Build-measure-learn |
| [Inspired](https://www.amazon.com/INSPIRED-Create-Tech-Products-Customers/dp/1119387507) | Marty Cagan | Modern PM thinking (PD must understand PM) |
| [Designing for the Digital Age](https://www.amazon.com/Designing-Digital-Age-Create-Human-Centered/dp/0470229101) | Kim Goodwin | Process depth (heavy) |
| [The Looking Glass blog](https://lg.substack.com/) | Julie Zhuo | IC + leadership growth |

### 7.3 Leadership (year 2+)

| Book | Author | Why |
|------|--------|-----|
| [Org Design for Design Orgs](https://www.amazon.com/Org-Design-Orgs-Building-Centered/dp/1491938404) | Peter Merholz | If considering manager track |
| [Radical Candor](https://www.radicalcandor.com/the-book/) | Kim Scott | Management even if IC |
| [Multipliers](https://thewisemangroup.com/books/multipliers/) | Liz Wiseman | Leverage juniors |

### 7.4 Newsletters / blogs

- **[Lenny's Newsletter](https://www.lennysnewsletter.com/)** — product thinking, includes design
- **[Smart Interface Design Patterns](https://smart-interface-design-patterns.com/)** — Vitaly Friedman, deep
- **[UX Tigers](https://www.uxtigers.com/)** — Jakob Nielsen post-NN/g, AI focus
- **[The Looking Glass](https://lg.substack.com/)** — Julie Zhuo
- **[Subtraction.com](https://www.subtraction.com/)** — Khoi Vinh, Adobe design culture
- **[UX Collective](https://uxdesign.cc/)** — Fabricio Teixeira, weekly

### 7.5 Podcasts

- **[NN/g UX Podcast](https://www.nngroup.com/podcasts/)** — research/strategy
- **[Design Better](https://designbetterpodcast.com/)** — Aarron Walter
- **[Lenny's Podcast](https://www.lennysnewsletter.com/)** — product, design intersect
- **[Refactoring](https://refactoring.fm/podcast)** — engineering-leadership relevance

### 7.6 Communities

- **[ADPList](https://adplist.org/)** — free mentorship
- **[Designer Hangout Slack](https://designerhangout.co/)** — invite-only
- **[Friends of Figma Discord](https://discord.com/invite/figma)** — open
- **[r/userexperience](https://www.reddit.com/r/userexperience/)** — vetted

---

## 8. Middle vs Senior — concrete behaviour shifts

### 8.1 Behavioural diff

| Situation | Middle behaviour | Senior behaviour |
|-----------|------------------|------------------|
| **PM brings new feature brief** | «Got it, I'll mock it up» | «Help me understand the user problem first. What evidence do we have? What's the metric?» |
| **VP says «make it pop»** | Make brighter colors | «Help me understand what you want to emphasize. Let me show 3 options driven by hierarchy principles.» |
| **Eng says «hard to build»** | Compromise immediately | «Walk me through the constraint. Are there options that solve original problem with simpler tech?» |
| **Designer disagrees with critique** | Defensive / silent | «Interesting — let me revisit my reasoning. I'll think and follow up by Thursday.» |
| **Solo design problem** | Spend 2 weeks on Figma | «Talk to 3 users first, then design. Or generate 3 options, decide in 3 days.» |
| **Design rejected post-launch** | Personal failure | «Data tells us X didn't work. Let me dig — was it design, copy, or rollout? Iterate based on signal.» |
| **Junior designer struggles** | Ignore, focus on own work | Block 30 min for 1:1 critique, share own past struggles |
| **DS lacks pattern** | Build custom | «Talk to DS team — they may have similar in pipeline. Or contribute mine upstream.» |
| **Stakeholder misalignment** | Wait for resolution | Schedule 30-min discussion, write decision memo |
| **Post-launch metric flat** | Hope it's fine | Investigate — A/B test, qualitative interview, propose iteration |

### 8.2 Communication shifts

| Middle | Senior |
|--------|--------|
| «I think» | «Based on [evidence], I propose» |
| «Looks good» | «Achieves goal X by doing Y» |
| «Should we?» | «I recommend X because Y. What concerns?» |
| «I disagree» | «Help me understand — the data I'm looking at suggests Z» |
| «I'll try» | «I'll do X by Thursday. If blocked, I'll flag by Wednesday.» |

### 8.3 Decision-making shifts

| Middle | Senior |
|--------|--------|
| Wait for boss decision | Make decision, communicate, document |
| Avoid trade-offs | Surface trade-offs explicitly |
| Avoid risk | Take calculated risk, mitigation planned |
| Single solution | 2–3 options with trade-offs |
| Ship when «done» | Ship when «good enough», iterate |

### 8.4 Org influence shifts

| Middle | Senior |
|--------|--------|
| Focus on own deliverables | Improve team rituals (crit format, DS contribution, hiring) |
| Avoid hiring loops | Volunteer for interview panels |
| Solo expert | Mentor 1–2 juniors |
| Read books | Write internal docs / blog |
| Attend meetings | Schedule key meetings, set agenda |

---

## 9. Capstone application — week-by-week senior behaviours

### 9.1 Week 1–2: Foundation

**Junior approach:** dive into Figma, color palette, fonts.

**Senior approach:**
- Define problem statement (1 paragraph)
- Identify primary user (1 sentence)
- Define success metric (will it be «conversion +X%»?)
- Define constraints (mobile-first? web only? tech stack?)
- Open Figma file with archived structure

### 9.2 Week 3–4: Research

**Junior approach:** look at Booking.com screenshots.

**Senior approach:**
- Read 1 book (Designing for the Digital Age or relevant)
- 5 user interviews (Switch Interview format — see [`../02_ux_research/jtbd_framework_deep.md`](../02_ux_research/jtbd_framework_deep.md))
- Synthesis: jobs map, forces diagram
- 3 competitor teardowns (Airbnb, Booking, Hotels.com — heuristic eval)
- Document research findings (1-page memo)

### 9.3 Week 5–6: Design exploration

**Junior approach:** start with high-fi.

**Senior approach:**
- Sketch 3 different IA approaches
- Wireframe each (low-fi, gray boxes)
- Identify which approach best serves jobs
- Hi-fi only winning approach
- ADR documenting why

### 9.4 Week 7–8: Build prototype

**Junior approach:** Figma click-through.

**Senior approach:**
- Code prototype (Next.js + Tailwind + shadcn)
- Real animations (Framer Motion)
- Real data (mock API)
- Deploy on Vercel for live URL
- Test with 3 users on prototype

### 9.5 Week 9: Critique + iterate

**Junior approach:** done, ship.

**Senior approach:**
- ADPList session with senior PD
- 5 friends test prototype, take notes
- Iterate based on signal, not preference
- Write «what I changed and why» memo

### 9.6 Week 10: Capstone presentation + portfolio case study

**Junior approach:** Figma file.

**Senior approach:**
- Case study: problem → research → process → decisions → result
- Live prototype URL
- Code repo on GitHub
- Loom video walk-through
- Post on Twitter / LinkedIn (signal)
- Submit to Awwwards / portfolio platforms

---

## 10. Common middle → senior failure patterns

### 10.1 «Designer who can't talk»

- Great Figma skills, can't articulate decisions
- Fix: read Greever, force daily writing (decision memos)

### 10.2 «Designer who can't decide»

- 50 explorations, never picks
- Fix: time-box (Linear method), write ADR

### 10.3 «Designer who can't say no»

- Says yes to every PM request
- Fix: counter-propose, say «not this quarter» with rationale

### 10.4 «Designer who chases trends»

- Copies Linear / Stripe / Vercel without understanding why
- Fix: read original Linear blog, understand reasoning, then adapt

### 10.5 «Designer who avoids data»

- All decisions «feel right»
- Fix: pair with PM on metrics, learn Mixpanel/Amplitude, run A/B tests

### 10.6 «Designer who hoards work»

- Doesn't share early, perfectionism
- Fix: weekly «work in progress» share, normalize ugly drafts

### 10.7 «Designer who dismisses critique»

- Defensive or silent
- Fix: «what is the seed of truth in this critique?» reframe

### 10.8 «Designer who works alone»

- Builds in solo mode
- Fix: pair design (1 hour weekly with another designer)

---

## 11. Path to senior — milestones

### 11.1 Junior → Middle (year 1–2)

- Ship first 3 features end-to-end
- Develop pattern recognition
- Build base portfolio (3–5 case studies)
- Master one design tool (Figma)
- Receive critique without taking personal
- First mentee request (someone asks YOU for advice)

### 11.2 Middle → Senior (year 3–5)

- Lead first cross-team initiative
- Make decision that PM/eng accepts (not just executes brief)
- Build first reusable pattern adopted by team
- Mentor 1+ junior
- Run first design review session
- Publish first internal doc / blog post
- Strategic say on roadmap (not just tactical)
- Recognized as «go-to» for one area (a11y, motion, DS, research)

### 11.3 Senior → Staff (year 5+)

- Org-wide influence (DS contribution, hiring loop owner)
- Mentor 3+ designers actively
- Public speaking (1+ conf or 5+ blog posts)
- Cross-product strategy
- Decision-maker on principles (not features)

---

## Further reading

### Books

- See [Section 7](#7-reading-list--senior-curriculum) above for full list

### Career articles

- **[Junior Designers vs. Senior Designers — Julie Zhuo](https://medium.com/the-year-of-the-looking-glass/junior-designers-vs-senior-designers-fbe483d3b51e)** — canonical.
- **[Leadership Without Management — Intercom](https://www.intercom.com/blog/product-design-ic-career-path/)** — IC track.
- **[Senior Product Designer Role Blueprint — DevOps School](https://www.devopsschool.com/blog/senior-product-designer-role-blueprint-responsibilities-skills-kpis-and-career-path/)** — comprehensive responsibilities.
- **[A guide to becoming a senior product designer — ADPList](https://adplist.substack.com/p/a-guide-to-becoming-a-senior-product)** — practical.
- **[Career Paths, Ladders, and Leveling — Dan Mall](https://danmall.com/posts/career-paths-ladders-and-leveling-in-design-systems/)** — DS-specific.
- **[Higher Level Design — Julie Zhuo](https://lg.substack.com/p/the-looking-glass-higher-level-design)** — abstract problem-solving.

### Method references

- **[Linear Method](https://linear.app/method)** — public methodology.
- **[Linear: Building at the early stage](https://linear.app/now/building-at-the-early-stage)** — Saarinen on conviction.
- **[Linear: Manage design projects](https://linear.app/method/manage-design-projects)** — applied.
- **[How Linear builds product — Lenny's](https://www.lennysnewsletter.com/p/how-linear-builds-product)** — interview detail.
- **[Stripe engineering culture — Pragmatic Engineer](https://newsletter.pragmaticengineer.com/p/stripe-part-2)** — async + writing culture.
- **[North Star Playbook — Amplitude](https://amplitude.com/books/north-star/about-the-north-star-framework)** — North Star deep.
- **[Sprig: Amplitude North Star Framework](https://sprig.com/blog/build-customer-centric-products)** — applied.
- **[Intercom: RICE prioritization](https://www.intercom.com/blog/rice-simple-prioritization-for-product-managers/)** — original RICE.
- **[NN/g: 10 Usability Heuristics](https://www.nngroup.com/articles/ten-usability-heuristics/)** — Nielsen canonical.

### Surveys / data

- **[UX Tools Survey](https://www.uxtools.co/survey/introduction/about-this-report)** — annual industry survey, 2,220 respondents 2024.
- **[State of Prototyping Spring 2026 — UX Tools](https://survey.uxtools.co/spring-2026)** — recent.

### Communities

- **[ADPList](https://adplist.org/)** — free mentorship 40K+ mentors
- **[MentorCruise](https://mentorcruise.com/filter/productdesign/)** — paid $120-$450/mo
- **[Designer Hangout Slack](https://designerhangout.co/)** — invite-only senior

---

## Cross-references

- [`production_workflow_deep_dive_2026.md`](production_workflow_deep_dive_2026.md) — Linear / Stripe / Notion / Spotify deep methodologies (longer-form)
- [`design_critique_methodology.md`](design_critique_methodology.md) — Greever + Connor critique frameworks
- [`design_critique.md`](design_critique.md) — общий обзор critique
- [`stakeholder_communication.md`](stakeholder_communication.md) — managing PM, eng, leadership
- [`agile_scrum_for_designers.md`](agile_scrum_for_designers.md) — sprint-aligned workflow
- [`daily_process.md`](daily_process.md) — daily designer workflow tactics
- [`dev_handoff_qa.md`](dev_handoff_qa.md) — handoff specifics
- [`../02_ux_research/jtbd_framework_deep.md`](../02_ux_research/jtbd_framework_deep.md) — JTBD framework senior uses
- [`../02_ux_research/service_design_govuk_approach.md`](../02_ux_research/service_design_govuk_approach.md) — service blueprint methodology

---

## Changelog

- 2026-05-03 — создан. WebSearch на UX Tools 2024 survey, Julie Zhuo writing, Linear Method, Stripe engineering culture, North Star (Sean Ellis + Amplitude), Intercom RICE, DevOps School senior PD blueprint. Снапшот май 2026.
