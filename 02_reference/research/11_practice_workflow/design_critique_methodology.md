# Design Critique Methodology — Greever, Connor, ADPList (2026-05-03)

> Snapshot май 2026. Дополняет [`design_critique.md`](design_critique.md) (общий обзор critique format) и [`stakeholder_communication.md`](stakeholder_communication.md). Здесь — глубокая разводка двух канонических книг (**Tom Greever — Articulating Design Decisions**, **Adam Connor + Aaron Irizarry — Discussing Design**), типы critique (peer / cross-functional / leadership), как готовиться, как принимать без обиды, как давать без CRAP-feedback, ADPList session protocol для middle/senior portfolio review.

## TL;DR

1. **Critique — не реакция.** Connor & Irizarry: *«Critique is something specific, focusing on whether design achieves goals, framed as dialogue.»* Reaction = «мне не нравится». Critique = «эта кнопка не работает на goal X, потому что Y, попробуй Z». Большинство людей дают reactions, не critiques. Дизайнер senior умеет фильтровать.
2. **Tom Greever (Articulating Design Decisions, 2015 + 2nd ed 2020)** — focus на **presenter side**: как defend design так, чтобы stakeholders приняли. Framework: **Listen → Understand → Respond**. Каждый ответ ссылается на goals + research evidence + design principles. «Make it pop» → «Помогите понять, что вы хотите подчеркнуть на этом экране?». Книга про soft skills, не про дизайн.
3. **Connor & Irizarry (Discussing Design, 2015)** — focus на **critique session structure**. Framework: **Observe → Interpret → Suggest**. Differentiation: critique vs reaction vs direction. Хорошая critique — **specific** (не «too busy»), **actionable** (можно изменить), **objective** (привязана к goals, не taste).
4. **CRAP feedback** — **C**onfusing, **R**eaction-only, **A**uthoritative without basis, **P**ersonal. Это anti-pattern. Junior часто даёт CRAP unintentionally («I would do it differently»). Senior фильтрует CRAP, requests specifics.
5. **3 типа critique сессий:**
   - **Peer crit** — designers в команде, weekly, 60–90 min, structured. Психологическая безопасность критична.
   - **Cross-functional review** — PM, eng, research, leadership. Async или in-person. Different audience — different framing.
   - **Leadership / stakeholder review** — VP, C-level. High stakes. Greever's tactics критичны.
6. **ADPList portfolio review** ([adplist.org](https://adplist.org/)) — free 30-min mentor sessions. Protocol: prepare 3–5 case studies (60s elevator pitch each + 5 min walk-through 1 chosen) → ask 3 specific questions (не «что думаете») → take notes → action items. Ритм для capstone: bi-weekly mentor session weeks 1–10.
7. **Anti-patterns:** «What do you think?» (too open), feedback вне goals («I'd add a gradient»), таking critique personally, не давать context перед презентацией, designs без research backing.

---

## 1. Critique vs Reaction vs Direction

### 1.1 Connor's three categories

Adam Connor (Discussing Design, 2015) формализовал три типа feedback, которые часто смешивают:

| Type | What it is | Example | When useful |
|------|-----------|---------|-------------|
| **Reaction** | Personal opinion, gut response | «Мне не нравится синий цвет» | Rarely useful. Subjective, not actionable. |
| **Critique** | Analysis against agreed objectives | «Кнопка теряется на синем фоне, контраст 3.2:1, для primary CTA нужно 4.5:1+ по WCAG» | Almost always useful. Specific, actionable. |
| **Direction** | Specific authoritative instruction | «Сделай красную кнопку» | Useful from owner of decision (PM, lead). Anti-pattern from peers. |

**Senior skill:** distinguish in real-time which type you're getting. If reaction — politely redirect («что в синем не работает для goal X?»). If direction — clarify if it's request or order («это направление или suggestion?»). If critique — engage substantively.

### 1.2 The «I would» trap

**Junior pattern:** «Я бы сделал по-другому». 

**Why it fails:**
- Personal ≠ user need
- Not anchored to goals
- Doesn't help presenter understand the WHY
- Forces presenter into defensive mode

**Senior alternative:** «Что drove decision использовать X here? Я заметил, что обычно для [pattern Y] используется [pattern Z] — was там specific reason для этого approach?»

Same intent — radically different framing. First is personal preference. Second invites dialogue.

### 1.3 The «direction» trap from leadership

**Common scenario:** VP joins crit session, says «Сделай красную кнопку».

**Junior reaction:** apologize, immediately make it red.

**Senior reaction:**
- Acknowledge the input («Спасибо, я хочу понять рассуждение»)
- Clarify intent («Что вы хотите достичь красным? Visibility? Urgency? Brand consistency?»)
- Bring back to goals («Goal экрана — conversion. Текущий синий получает X% click-through. Что если протестируем оба?»)
- If still direction — implement, but document reasoning chain

**Tom Greever's principle:** *«Even if you must comply, never lose ownership of the design rationale.»*

---

## 2. Tom Greever — Articulating Design Decisions

### 2.1 Книга и influence

[Articulating Design Decisions](https://www.amazon.com/Articulating-Design-Decisions-Communicate-Stakeholders/dp/1491921560) (1st ed 2015, 2nd ed 2020), O'Reilly Media. Tom Greever — VP Design at Innovatemap, 20+ years experience.

**Tagline:** *«Communicate with Stakeholders, Keep Your Sanity, and Deliver the Best User Experience.»*

**Книга focus:** soft skills, не пиксели. 50% книги — _meeting management_ и _stakeholder psychology_. 30% — _verbal language_. 20% — _design rationale frameworks_.

### 2.2 The Listen-Understand-Respond framework

Greever's central methodology:

```
LISTEN → UNDERSTAND → RESPOND

Stakeholder    Acknowledge      Explore       Articulate
says...        their input      their intent  decision
                                              based on
                                              goals + 
                                              research
```

#### LISTEN

- Stop preparing your defense
- Don't interrupt
- Take notes
- Reflect back («Так, я слышу, что you concerned about A and B?»)

#### UNDERSTAND

- Ask clarifying questions
- Probe for the real intent behind surface comment
- «Помогите понять» phrase

#### RESPOND

- Reference goals
- Reference research / data
- Reference design principles
- Acknowledge trade-offs
- Offer alternatives if appropriate

### 2.3 Translating CRAP feedback

Greever's most-cited section. Common stakeholder phrases → translation framework:

| Stakeholder says... | Likely real intent | Senior response |
|---------------------|--------------------|-----------------|
| «Make it pop» | Wants visual emphasis on something specific | «What element do you want to draw eye to? Let me show options.» |
| «I don't like blue» | Personal preference OR brand concern | «What about blue isn't working — the shade, the contrast, association with competitor?» |
| «It's too simple» | Wants to feel money was spent OR sees missing functionality | «What's missing for [user goal]? Walk me through what should be here.» |
| «It's too busy» | Visual hierarchy issue OR decision fatigue | «Let's identify primary action — what should user do first?» |
| «Add a gradient» | Wants visual interest OR follows trend | «Let's revisit the visual treatment — what feeling should this evoke?» |
| «Move it up» | Believes order = importance OR thinks user misses it | «What's the priority of this element vs others on the page?» |
| «I think users would prefer X» | Probably personal preference framed as user need | «Interesting — do we have research on that? Let me check Hotjar / Maze.» |
| «Make it like Apple/Stripe/Linear» | Aspirational reference | «What specifically about [reference] do we want — minimalism, animation, type?» |

### 2.4 Meeting framework (Chapter 8 of book)

**Pre-meeting (15–30 min prep):**
- Identify decision-makers in room
- Anticipate objections
- Prepare backup designs / alternatives
- Know the data: research findings, metrics, competitor analysis
- Set the agenda explicitly

**Opening (5 min):**
- State purpose: «Today I want feedback on X to decide Y by [date]»
- Set context: user goal, business goal, constraints
- Define what feedback is useful: «I'm specifically looking for [type of input]»
- Set what's NOT in scope: «We're not deciding on color today, just layout»

**Walk-through (15–20 min):**
- Show the design
- Explain the user journey
- Highlight key decisions
- Reference research / data
- Pause for questions

**Discussion (20–30 min):**
- Listen → Understand → Respond cycle
- Capture all feedback
- Don't decide on the spot for big requests
- Park decisions: «Good point — let me research and follow up by Thursday»

**Wrap-up (5 min):**
- Summarize agreed decisions
- List open items + owners + deadlines
- Confirm next steps
- Send recap email within 4 hours

### 2.5 Stakeholder types (Chapter 5)

Greever maps stakeholders by influence × interest:

```
                INFLUENCE
                  HIGH
                    │
                    │
   KEEP             │     MANAGE
   SATISFIED        │     CLOSELY
                    │
   ─────────────────┼──────────────── INTEREST
                    │
   MONITOR          │     KEEP
                    │     INFORMED
                    │
                  LOW
```

- **Manage closely** (high influence, high interest): VP Design, PM. Frequent updates, dedicated meetings.
- **Keep satisfied** (high influence, low interest): C-level. Brief executive updates, focused on outcomes.
- **Keep informed** (low influence, high interest): Engineering team. Regular share-outs, async updates.
- **Monitor** (low influence, low interest): Adjacent teams. Newsletter, public Figma access.

### 2.6 Greever's «3 reasons» rule

When defending any design decision, articulate **3 reasons** rooted in:
1. **User research** (interview quote, usability finding, analytics)
2. **Design principles** (heuristic, accessibility, hierarchy)
3. **Business goal** (conversion, retention, adoption)

**Example:** «I placed primary CTA above the fold (1) because eye-tracking studies showed 80%+ users don't scroll on landing pages (NN/g 2018), (2) following Hick's Law, single primary action reduces decision time, (3) supporting business goal of trial signup by minimizing friction.»

Stakeholder может disagree — но не скажет «just because». You forced rational ground.

---

## 3. Connor & Irizarry — Discussing Design

### 3.1 Книга

[Discussing Design](https://www.amazon.com/Discussing-Design-Improving-Communication-Collaboration/dp/149190240X), Adam Connor + Aaron Irizarry, O'Reilly 2015. Adam Connor — VP Design at Mad*Pow.

**Focus отличается от Greever:** Greever about presenter defense. Connor about **session structure** — how to run good critique.

### 3.2 Three principles of good critique

1. **Specific** — not «I don't like it», but «the spacing between cards feels inconsistent».
2. **Actionable** — can be changed, not «the entire approach is wrong» (rebuilding not feedback).
3. **Objective** — anchored to design objectives / heuristics / research, not personal taste.

### 3.3 Observe → Interpret → Suggest framework

```
OBSERVE             INTERPRET           SUGGEST
─────────           ────────────         ─────────
What do you         Why does this        What could be
literally see?      matter? What         done differently?
Describe.           does it mean for     Optional — only
                    user / goal?         if you have idea.

«I see 3 CTAs       «User might be        «Consider single
on this page.»      uncertain which       primary, others
                    is primary.»          as secondary?»
```

**Key:** never start with suggest. Always observe + interpret first. Suggesting without observation is direction, not critique.

### 3.4 Setting the stage (Chapter 4)

Before any critique session:
- **Establish goals** — what is design trying to achieve?
- **Establish constraints** — tech limits, brand, timeline
- **Establish criteria** — how will we know it's successful?
- **Establish what's been decided** — vs what's open

**Without this setup, critique drifts into reactions about anything visible.**

### 3.5 Roles in critique

#### Recipient (designer being critiqued)

- Set the frame (goals, constraints, what feedback you want)
- Listen actively — don't defend prematurely
- Take notes
- Ask clarifying questions
- Don't agree to change on the spot
- Thank participants

#### Givers (peers, leads, stakeholders)

- Lead with observation, not opinion
- Connect to goals
- Be specific
- One thought at a time (don't pile on)
- Ask before suggesting

#### Facilitator (lead, manager)

- Start session with frame restatement
- Ensure everyone speaks
- Cut off pile-ons
- Redirect reactions to critiques
- Keep time
- Summarize at end

### 3.6 Connor's «not yet» principle

When critique is incomplete or off-topic:

- *«That's a great question — let's park it because we're focused on layout today.»*
- *«Not yet — we'll get to color in next round.»*
- *«That's reaction — can you tell me what specifically you're observing?»*

This redirects without dismissing.

### 3.7 The «curiosity» frame

Best critiques start from genuine curiosity, not judgment.

**Not:** «You should have used a card pattern.»

**Yes:** «Curious about the choice of list vs cards — what informed that?»

Curiosity invites dialogue. Judgment ends it.

---

## 4. CRAP feedback — what to avoid

### 4.1 What is CRAP feedback

Anti-acronym for bad feedback:

- **C**onfusing — vague, can't tell what's meant
- **R**eaction — gut response, not analysis
- **A**uthoritative without basis — «trust me» without rationale
- **P**ersonal — about taste, not goals

### 4.2 Examples of CRAP

| Bad feedback | Why CRAP | Better |
|--------------|----------|--------|
| «It's not working» | Confusing — what's not? | «I notice X seems disconnected from Y because…» |
| «I don't like it» | Reaction-only | «Looking at goal Z, I'm not sure this design supports it because…» |
| «Trust me, change it» | Authoritative without basis | «In my experience, similar layouts caused friction because…» |
| «It's not my style» | Personal | «How does this compare to our brand guidelines on visual tone?» |
| «Make it more interesting» | All four — confusing, reaction, personal, no basis | «What part of the user journey could use more engagement signal?» |

### 4.3 How senior designers fight CRAP

- **Not in real-time** — don't call out CRAP publicly. Embarrassing.
- **Redirect with question** — «Help me understand what you're seeing» or «What goal is this addressing?»
- **Document patterns** — if same person repeatedly gives CRAP, address 1:1 later.
- **Educate team** — share Connor / Greever frameworks. Make «critique vs reaction» common vocabulary.

---

## 5. Three types of critique sessions

### 5.1 Peer critique (designers only)

**Who:** 3–6 designers, peers + lead.

**When:** Weekly or biweekly, 60–90 min.

**Format:**
- 3–5 presenters × 12 min each (8 min present + 4 min discuss)
- Or 1 deep dive × 60 min for major decisions

**Trust level:** highest. Can give raw feedback, explore early concepts.

**Tone:** collaborative. No stakeholders to «sell to».

**What to bring:**
- Work in progress (not finished)
- Specific questions
- Alternative explorations to discuss

**What not:**
- Polished presentations (if it's polished, you don't need crit)
- Decisions to defend (those go to stakeholder review)

### 5.2 Cross-functional review (PM, eng, research)

**Who:** Designer + PM + tech lead + research + (sometimes) leadership.

**When:** Once per major design milestone (per week or per sprint).

**Format:**
- 30–45 min
- Structured agenda:
  - Goal recap (5 min)
  - Design walk-through (15 min)
  - Discussion (15 min)
  - Decisions / next steps (5 min)

**Tone:** professional. Mixed audience — different concerns:
- PM: business goals, scope creep, prioritization
- Eng: feasibility, edge cases, performance
- Research: user evidence
- Leadership (if present): strategic alignment

**What to bring:**
- Polished mockups (Figma frames, not random screens)
- User flow diagram
- Research summary (1 slide)
- Specific decisions needed

**What to avoid:**
- Showing alternatives unless asked
- Multiple competing concepts (decisions paralysis)
- Defending against everything (pick battles)

### 5.3 Leadership / stakeholder review

**Who:** VP Design, PM lead, sometimes C-level.

**When:** Major launches, quarterly reviews, big pivots.

**Format:**
- 30–60 min
- Highest stakes, most prep

**Tone:** business-focused. They care about outcomes, not pixels.

**Tom Greever's tactics critical here:**
- Open with business outcome ROI («This redesign projected +12% conversion based on benchmark research»)
- Frame design choices as risk mitigation
- Anticipate objections, prepare answers
- Avoid jargon (no «card pattern», say «visual grouping»)
- Bring data to every claim

**What to bring:**
- Executive summary (1 slide)
- Key decisions (3–5 max)
- Risk + mitigation
- Open questions for leadership decision

**Tactics:**
- Present recommendations, not options («I recommend A because B, C, D»)
- If they push back, validate concern, then offer reframe
- Get explicit decisions in meeting (don't leave ambiguous)
- Send written recap within 4 hours

---

## 6. Preparing for critique (designer side)

### 6.1 Pre-session checklist (15–30 min)

- [ ] Write 1-paragraph context: goal, constraint, what's decided
- [ ] Prepare 3 specific questions you want feedback on
- [ ] Identify what feedback is NOT useful (e.g., «not deciding on color today»)
- [ ] Have research / data ready
- [ ] Have alternatives shown (if explored)
- [ ] Set up Figma in presentation mode
- [ ] Test screen sharing if remote

### 6.2 Opening 60 seconds — set the frame

«Today I want feedback on **search results page redesign**. **Goal:** reduce time-to-first-click. **Constraints:** mobile-first, max 3 weeks, no new ML. I've explored 3 layouts (showing #2 today). **Specifically I want feedback on:**
1. Is filter discoverability clear?
2. Are price + dates visually prioritized appropriately?
3. Should we show map view by default?

**Not in scope today:** color theme, illustrations, animations.»

This 60 seconds saves 60 minutes of scope drift.

### 6.3 During critique

**Take notes** in 3 columns:

| Observation | Question to follow up | Action item |
|-------------|----------------------|-------------|
| «3 people noted price hard to find» | Is this for all sizes or just mobile? | Test 2 price treatments |
| «PM concerned about scroll depth» | Have data on current scroll depth? | Pull Hotjar data |
| «Eng noted modal pattern not in DS» | Is this blocker? | Talk to DS owner |

**Ask, don't agree:**
- «I'll think about it» — instead of «yes I'll change it»
- «Let me check with [research/data]» — instead of «good idea»
- «What problem does that solve?» — when getting suggestions

### 6.4 Post-session (24 hours)

- Send recap email to all participants
  - Decisions made
  - Open items + owners + deadlines
  - Next critique date
- Update Figma with notes
- Do NOT immediately apply all feedback — synthesize first

---

## 7. Receiving critique without taking it personally

### 7.1 Why critique feels personal

- Design = creative output, feels like an extension of self
- Imposter syndrome amplifies critique
- Junior designers especially vulnerable
- Live critique = social pressure

### 7.2 Mental frames that help

#### «Critique is about the work, not me»

Internalize this. Repeat. The design ≠ designer. A bad design decision doesn't make you a bad designer.

#### «Everyone here wants the design to succeed»

Even when feedback is brutal. People care because they care about outcome.

#### «The worst critique is no critique»

Silence in design world means people don't care or don't trust you can hear it. Brutal critique = engagement.

#### «I asked for this»

You presented. You opened the floor. You're not being attacked — you invited input.

#### «I will not decide right now»

Always have option to defer. «Let me think about it» is professional, not weak.

### 7.3 Physical / emotional regulation

- Breath before responding (2 seconds is enough)
- Sit upright, not defensive posture
- Note-taking gives hands something to do
- After session: process privately. Don't make decisions for 24 hours.

### 7.4 When critique IS personal (rare but happens)

Sometimes critique is genuinely inappropriate (bullying, sexism, dismissive). 

- Notice the pattern
- Address 1:1 with manager
- Document instances
- Don't tolerate. Career-damaging if normalized.

Most critique is well-intentioned. Some is not. Distinguish.

---

## 8. Giving good critique (peer side)

### 8.1 Preparation — read the work

- Walk through the design before commenting
- Understand the goal and constraints
- Don't critique in vacuum

### 8.2 Format your comment

```
OBSERVATION              INTERPRETATION              SUGGESTION (optional)
──────────              ──────────────              ─────────────────
«I see X»               «which might cause Y          «have you considered Z?»
                        for user goal»
```

**Examples:**

✓ Good: «I see filter chips below search bar (observe). Users often miss content below fold (interpret) — based on Hotjar data we showed last quarter. Consider sticky filters or filter button (suggest).»

❌ Bad: «Filters should be sticky.» (suggestion without observe + interpret)

❌ Bad: «I'd put filters at top.» (preference without basis)

### 8.3 One thought at a time

Resist piling. Wait for response before next observation. Otherwise:
- Designer overwhelmed
- Conversation derailed
- Nothing actionable

### 8.4 Be specific

- ❌ «Hierarchy is unclear»
- ✓ «I notice price and rating are same size. For booking flow, price is decision-driving, could be larger.»

### 8.5 Connect to goals

Always anchor to:
- User goal
- Business goal
- Design principle / heuristic
- Research finding

If you can't anchor, your feedback is reaction. Pause.

### 8.6 Ask before suggesting

- «What if we tried X?» (invitation)
- vs «You should do X» (direction)

Junior often skips to suggestion. Senior invites.

---

## 9. ADPList session protocol

### 9.1 What is ADPList

[adplist.org](https://adplist.org/) — community of 40,000+ verified design mentors. **100% free for mentees**. Sessions 30–60 min. Filter by company (Google, Meta, Amazon, etc.), role (PD, UX, UI, Research), specialty.

**Session types:**
- **Portfolio review** — most common, 30–60 min
- **Career mentorship** — ongoing relationship
- **Design feedback** — single project review
- **Interview prep** — mock interviews
- **Job hunt** — resume + portfolio + strategy

### 9.2 Pre-session prep (1 hour)

- **Pick mentor strategically:**
  - Same career stage you aspire to (don't ask CEO if you're middle — ask senior)
  - Industry-relevant (travel/housing experience if doing capstone)
  - Recent similar transitions (backend → design)
- **Prepare 3–5 case studies** in portfolio (1 week before session)
- **Write 60-second elevator pitch** for each
- **Pick ONE case study** for deep walk-through (5–10 min)
- **Prepare 3 specific questions** (not «what do you think»)

### 9.3 Good question examples

❌ «What do you think of my portfolio?»
✓ «How does my case study structure compare to a senior PD portfolio you'd review?»

❌ «How do I get a design job?»
✓ «I have backend background, no design degree. What are 2–3 specific things to highlight in interview to overcome that?»

❌ «What's wrong with this design?»
✓ «I'm torn between version A (list) and B (cards) for hotel results. What questions would you ask to decide?»

❌ «How do I become senior?»
✓ «In your current senior role, what's a day in week look like vs when you were middle? What was the biggest behavioral shift?»

### 9.4 During session (30 min)

- Show up 5 min early, test mic/video
- Open with thanks + brief intro («backend dev 10y, transitioning to product design»)
- 60-sec elevator: who you are, what you're working on, what you want from session
- Walk through chosen case study (10 min)
- Ask prepared questions (15 min)
- Take notes (or record with permission)
- Close with «next steps» — what will you act on?

### 9.5 Post-session (within 24 hours)

- Send thank-you message via ADPList (mentor sees, feeds rating)
- Write 1-page session notes:
  - Key insights
  - Action items (3–5 max)
  - Follow-up needed (e.g., «read book X», «redo case study Y»)
- Schedule next session if recurring (some mentors do bi-weekly)

### 9.6 Cadence для capstone (weeks 1–10)

| Week | Mentor type | Focus |
|------|------------|-------|
| 1 | Senior PD, no industry | Career path, expectations setting |
| 3 | Senior PD, travel/housing | Industry context, JTBD validation |
| 5 | Senior PD, design systems | DS for capstone feedback |
| 7 | Senior PD, prototyping | Production-quality prototype review |
| 9 | Hiring manager / VP | Capstone presentation review pre-launch |

5 sessions × free × ADPList = $0. Equivalent paid (MentorCruise) would cost $250+.

### 9.7 Etiquette

- Don't no-show (mentors blacklist no-shows)
- Don't ask for job referral on first session (rude)
- Don't use as therapy (mentors not therapists)
- Don't expect mentor to «fix» you (they guide, you do work)
- Don't book multiple sessions same week (capacity drains community)

---

## 10. Async critique (Figma comments, Slack)

### 10.1 Когда async лучше

- Distributed teams across time zones
- Iteration on finalized direction
- Microcopy choices
- Specific component questions
- Continuous over time, not single decision

### 10.2 Когда live лучше

- Major decisions
- Strategic direction
- Cross-functional alignment
- Junior designer needs guidance
- Emotional / contentious topics

### 10.3 Async critique best practices

- **Pin comment to specific element** — not generic «this page»
- **Use observation framework** — even в comments
- **Tag specific people** — not channel spam
- **Follow up if no response in 48h** — async ≠ ignored
- **Resolve comments after addressing** — don't let pile up

### 10.4 Tools

- **Figma comments** — primary, contextual
- **Loom recordings** — for walking through async (5 min video > 50 lines text)
- **Slack threads** — for discussion summaries
- **Notion/Confluence pages** — for architectural decisions

---

## 11. Critique culture — building

### 11.1 Pre-conditions

- Psychological safety (Amy Edmondson research) — people feel safe to disagree without consequence
- Shared design principles documented
- Established design metrics (avoid pure taste-based crit)
- Leadership models good critique behavior

### 11.2 Common failures

- **«Hot potato»** — designers avoid presenting because crit too brutal. Fix: facilitator enforce gentleness.
- **«Star chamber»** — only senior speak, junior silent. Fix: round-robin, junior first.
- **«Bike shedding»** — debate trivial (button color) ignore important (IA). Fix: agenda + facilitator redirect.
- **«HiPPO»** — Highest Paid Person's Opinion wins. Fix: data > opinion, document research evidence.
- **«No follow-through»** — critique given, never applied. Fix: action items + accountability.
- **«Premature politeness»** — too soft, no signal. Fix: leader models direct critique with care.

### 11.3 Building over time

- Start small — 2-person crits weekly
- Add 3rd designer when comfortable
- Add PM/eng once designers comfortable
- Add leadership only когда mature
- 3–6 months to functional critique culture

---

## Further reading

### Books

- **[Articulating Design Decisions — Tom Greever (2020 2nd ed)](https://www.amazon.com/Articulating-Design-Decisions-Communicate-Stakeholders/dp/1492079227)** — must-read для любого middle+ designer.
- **[Discussing Design — Adam Connor + Aaron Irizarry (2015)](https://www.amazon.com/Discussing-Design-Improving-Communication-Collaboration/dp/149190240X)** — companion to Greever, focused on session structure.
- **[Design is a Job — Mike Monteiro (2012)](https://abookapart.com/products/design-is-a-job)** — how to handle clients/stakeholders without losing your soul.
- **[You're My Favorite Client — Mike Monteiro (2014)](https://abookapart.com/products/youre-my-favorite-client)** — for the other side: clients who want to give good feedback.
- **[Creative Confidence — Tom Kelley + David Kelley (2013)](https://www.creativeconfidence.com/)** — IDEO founders on confidence + critique culture.

### Articles

- **[NN/g: Design Critique](https://www.nngroup.com/articles/design-critique/)** — overview of types и format.
- **[Smashing: Holding Better Critiques](https://www.smashingmagazine.com/2024/05/better-design-critiques/)** — recent best practices.
- **[Adam Connor's Medium](https://medium.com/discussing-design)** — author's continuing thoughts.
- **[Tom Greever's site](https://tomgreever.com/)** — articles, workshops.
- **[How to Run a Design Critique — Scott Berkun](https://scottberkun.com/2010/how-to-run-a-design-critique/)** — classic.
- **[DesignerUp Critique Guide](https://designerup.co/blog/the-ultimate-guide-to-effective-design-critique/)** — modern resource.

### Tools

- **[ADPList](https://adplist.org/)** — free mentorship.
- **[MentorCruise](https://mentorcruise.com/)** — paid mentorship $50–$300/session, $120–$450/month.
- **[Designer Hangout Slack](https://designerhangout.co/)** — invite-only senior community.
- **[Friends of Figma Discord](https://discord.com/invite/figma)** — 33K+ members, free.

### Videos

- **[Tom Greever talk: Articulating Design Decisions](https://www.youtube.com/results?search_query=tom+greever+articulating+design+decisions)** — multiple conference recordings.
- **[Adam Connor talk: Discussing Design](https://www.youtube.com/results?search_query=adam+connor+discussing+design)** — lectures.

---

## Cross-references

- [`design_critique.md`](design_critique.md) — общий обзор critique format (overlapping context)
- [`stakeholder_communication.md`](stakeholder_communication.md) — broader stakeholder management beyond critique
- [`production_workflow_deep_dive_2026.md`](production_workflow_deep_dive_2026.md) — Linear / Stripe / Vercel critique practices
- [`senior_workflow_patterns.md`](senior_workflow_patterns.md) — где critique fits в senior weekly workflow
- [`agile_scrum_for_designers.md`](agile_scrum_for_designers.md) — sprint-aligned critique cadence
- [`../02_ux_research/jtbd_framework_deep.md`](../02_ux_research/jtbd_framework_deep.md) — research evidence anchoring critique anchors

---

## Changelog

- 2026-05-03 — создан. WebSearch на Greever, Connor + Irizarry, ADPList sessions, NN/g critique articles. Снапшот май 2026.
