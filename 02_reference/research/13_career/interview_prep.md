# 03 — Interview Prep

## TL;DR

Design interview — 4 компонента: **portfolio review** (45–60 мин, 2–3 projects deep), **whiteboard / app critique** (45 мин), **take-home** (обычно 3–5 дней, 4–8 ч work), **behavioral** (STAR method), **system / team fit**. Portfolio review — не screen-by-screen, а story **problem → process → outcome**. Whiteboard: **clarify → frame → ideate → detail → edge cases → critique** — framework важнее pixel-perfect output. Take-home: не перерабатывать, focus на thinking process и trade-offs (показать rationale > делать 5 screens). Behavioral: STAR (Situation, Task, Action, Result), 5–10 готовых историй. Compensation negotiation — обязательно, Levels.fyi / Glassdoor / Blind data. Big Tech vs startup — разные vibes. Multi-round — типично 4–8 hours total.

---

## 1. Форматы design interview

Современный design interview (2020+, особенно post-COVID remote) стандартизировался:

```
1. Recruiter screen        30 min  (compensation, timing, team fit)
2. Hiring manager          45 min  (background, fit, questions)
3. Portfolio review        60 min  (2-3 case studies deep)
4. Whiteboard / critique   45 min  (problem-solving live)
5. Take-home               3-5 days (4-8 hours work), review 45 min
6. Panel / behavioral      3-5 × 45 min (team fit, values)
7. Bar raiser / skip-level 45 min  (senior leader's check)
```

Не все rounds в каждой компании. Startup = 2–4 rounds, Big Tech (Google / Meta / Apple / Amazon) = 5–7 rounds, long process (4–8 weeks end-to-end).

---

## 2. Portfolio review (самый важный round)

45–60 минут. Ты презентуешь 2–3 case studies.

### 2.1 Structure

- **5 min intro**: кто ты, роль, teaser что покажешь
- **15–20 min per case study** × 2–3
- **5–10 min Q&A**

### 2.2 Что interviewers ищут

- **Thinking process** — как подходишь к проблеме
- **Trade-off awareness** — понимаешь ли compromise
- **Communication** — clear, concise, structured
- **Collaboration** — credit team, show working with PM/Eng
- **Outcome ownership** — знаешь ли, сработал ли design
- **Self-awareness** — что бы сделал иначе

### 2.3 Как презентовать case study

**Не:** screen-by-screen («here's the login screen, here's the home screen, here's the settings screen…»). Заскучат за 2 минуты.

**Да:** narrative следующий structure ([`01_case_study_writing.md`](01_case_study_writing.md)):

1. **Context** (2 min): company, product, your role, year, impact в одном предложении
2. **Problem** (3 min): what was broken, data/insights proving это
3. **Process** (6 min): research, alternatives, iterations, critique
4. **Solution** (3 min): final design с rationale per major decision
5. **Outcome** (2 min): metrics, what happened, learnings

### 2.4 Red flags during portfolio review

- **Читаешь с slide** — не подготовлен
- **Deep dive в UI details** без problem context
- **«We decided to…»** без explanation почему
- **Solo hero narrative** — no team credit
- **Нет ответа на «why this decision»** — skipping rationale
- **Defensive при challenging questions** — not open to feedback
- **Не знаешь outcome** — «shipped it, dunno what happened»
- **Over 20 min per case study** — can't synthesize

### 2.5 Q&A preparation

Готовь answers для:
- «What would you do differently?» (reflection)
- «What was the hardest part?» (constraint handling)
- «How did you convince the PM / eng lead?» (influence)
- «What data did you have?» (research)
- «What if you had 3 more months?» (prioritization)
- «How do you handle disagreement in critique?» (collaboration)
- «Why this approach vs X?» (alternative justification)

### 2.6 Practice

- **Rehearse 2+ times** out loud, timing yourself
- **Record yourself** (Loom) — cringe but essential
- **Peer review** — colleague / friend critiques
- **Refine slides** — minimal text, strong visuals, no walls of words

---

## 3. Whiteboard / App critique

45 минут. Interviewer дает problem — ты живо решаешь.

### 3.1 Типы

- **Product design challenge**: «Design an app for X»
- **Redesign**: «Improve this existing screen/flow»
- **Critique**: «What's wrong with this UI?»
- **System design**: «How would you structure settings for a multi-tenant app?»

### 3.2 Framework: C-F-I-D-E-C

**Clarify → Frame → Ideate → Detail → Edge cases → Critique**

### Clarify (5 min)

Не jump в solutions. Задавай questions:
- Кто audience? B2C? B2B? Age? Tech-savvy?
- What's the business goal?
- Constraints — timeline, platform, existing product?
- Success metrics — как measure?
- Edge cases — offline? accessibility? international?

**Interviewer signal:** they judge если прыгаешь в canvas без clarification.

### Frame (5 min)

- Define audience (persona or JTBD)
- List user goals
- List business goals
- Identify key tension / problem

Пишешь / говоришь out loud:
«User goal: find recipes quickly. Business goal: drive premium subscriptions. Tension: quick UX vs monetization surface.»

### Ideate (10 min)

- **Divergent**: 3–5 directions (быстро, low-fi sketches)
  - «Approach A: search-first...»
  - «Approach B: recommendation-driven...»
  - «Approach C: social-feed...»
- **Trade-offs** each approach
- **Pick one** с rationale

### Detail (15 min)

- Main screens (home, key action, detail)
- Key interactions
- Edge cases as you go
- Low-fi (wireframe level) — не перфекционировать visual

### Edge cases (5 min)

- Empty state
- Error
- Loading
- First-time user vs repeat
- Accessibility
- Mobile vs desktop (если applicable)

### Critique (5 min)

- «What would I do differently with more time?»
- «What assumptions did I make?»
- «What would I test first?»

### 3.3 Tips

- **Talk through thinking** — interviewer judges thinking, not drawing
- **Use full whiteboard** — don't cramp в corner
- **Draw simple** — boxes, lines, rough wireframes, no fancy UI
- **Check in every 10 min** — «Does this track? Any questions?»
- **Embrace uncertainty** — «I'd validate this with user testing, but my hypothesis is...»
- **Don't fake data** — «I don't have data, but I'd look at X metric»
- **Ask questions при stuck** — not weakness, shows collaboration

### 3.4 Remote whiteboard tools

- **FigJam** — Figma's tool, design interviewers often use
- **Miro** — generic whiteboard
- **Excalidraw** — sketchy feel, free
- **Figma** — direct (если comfortable)

Practice with tools before interview — configure colors, shortcuts, basic shapes beforehand.

---

## 4. Take-home exercise

3–5 days, 4–8 hours work. Controversial формат — некоторые refuse, но common.

### 4.1 Типы

- **Redesign existing app feature** (Spotify, Airbnb — public products)
- **Design from brief** (fictional product, constraints provided)
- **Improve flow** (specific flow, like checkout or onboarding)
- **Case study presentation** (prepare slide deck about your own past work)

### 4.2 Scoping

**Huge trap:** перерабатывать. Tasks designed for 4–8 hours. If spend 30 hours — signal poor prioritization.

- **Clarify brief first** — spec questions via email
- **Plan timeline** — 1h research, 2h wireframes, 2h hi-fi, 1h write-up
- **Stay within scope** — не добавляй feature outside brief

### 4.3 Deliverables

Typical:
- **Written doc**: problem, process, decisions, rationale (600–1000 words)
- **Wireframes**: 2–3 key flows
- **Hi-fi mockups**: 3–5 screens (Figma)
- **Prototype**: optional, for interactions
- **Presentation**: slides для review meeting

### 4.4 What interviewers look for

- **Thinking process > pretty pixels**
- **Rationale per decision**
- **Trade-off awareness**
- **Edge cases considered** (empty, error, a11y)
- **Design system thinking** (not one-off screens)
- **Questions asked** — did you clarify?
- **Scope discipline** — kept it focused

### 4.5 Best practices

- **Write-up comes first** — спец dockument with problem/process/solution/open-questions
- **Use real-looking data** — avoid lorem ipsum
- **Include what you DIDN'T do** — «I considered X but chose Y because…»
- **Cite research** — even если 30-min desk research
- **List assumptions** — «Assumed mobile-first. If desktop primary, would differ»
- **End with open questions** — shows ongoing curiosity

### 4.6 Review meeting

45 минут after submission. Ты walks through, they question.

- Structure like portfolio review
- Expect 15–20 min presentation + 20–25 min Q&A
- Have extra screens / explorations ready for Q&A
- Be ready to defend + accept critique

### 4.7 Take-home anti-patterns

- **Over-polish screens** без process
- **One giant Figma file** — hard to navigate
- **No write-up** — just screens
- **Copy-paste from Dribbble** (interviewers check)
- **No edge cases**
- **Pretty but unusable design**

---

## 5. Behavioral (STAR method)

STAR = **Situation, Task, Action, Result**.

### 5.1 Common questions

- «Tell me about a time you disagreed with a PM»
- «Describe a project that failed»
- «How do you handle feedback you disagree with?»
- «Tell me about mentoring someone»
- «How do you prioritize?»
- «Describe conflicts with engineering»
- «Time you made a mistake — what learned?»
- «How do you handle ambiguity?»
- «Describe proudest project»

### 5.2 STAR structure

Пример: «Tell me about when you disagreed with a PM.»

**S:** «Working on checkout redesign at Acme 2024, PM wanted to add upsell modal before payment.»

**T:** «My task was to design the flow. I believed modal would hurt conversion significantly.»

**A:** «I (1) pulled baseline analytics — 23% checkout abandon; (2) researched patterns in competitors — confirmed modals hurt; (3) proposed inline upsell after cart, не blocking checkout; (4) met with PM с data, compromised на subtle banner after payment.»

**R:** «Launched без modal, conversion held steady. Banner after payment drove 8% upsell. PM agreed approach в retro.»

### 5.3 Prep

Готовь **5–10 stories** covering:
- Conflict / disagreement resolution
- Failure + learning
- Mentoring / helping
- Ambiguity handling
- Cross-functional collab
- Scope prioritization
- Data-driven decision
- Creative breakthrough
- Positive feedback handled
- Negative feedback handled

Same story может fit multiple questions — reshape angle.

### 5.4 Anti-patterns

- Generic answers («I'm a great communicator»)
- Solo hero («I solved it single-handedly»)
- Bad-mouthing past colleagues
- No Result (no outcome reported)
- Too long (>3 min per answer) — keep to 2 min
- Off-topic stories

---

## 6. System / Team fit

Usually 45 min с senior designer или design lead.

Questions about:
- Team dynamics preferences
- Working style (async vs sync, remote)
- Design process philosophy
- Growth goals
- Questions for them

**Reverse interview** — ask THEM good questions:
- «How does design fit в company strategy?»
- «What's biggest design challenge right now?»
- «How are design decisions made (consensus / czar / hierarchy)?»
- «What does success look like в 6 months?»
- «Tell me о recent design critique session»
- «Opportunities для mentorship / growth?»
- «How do you work с PM / Eng?»
- «What separates strong designers from average в this team?»

---

## 7. Big Tech vs startup differences

### 7.1 Big Tech (FAANG, Microsoft, large)

- Highly structured, standardized process
- Multiple rounds (5–7 total)
- Bar raiser / skip-level checks
- Whiteboard heavy
- Behavioral extensive (Amazon — 16 Leadership Principles)
- Take-home rare (may have for IC levels)
- Offer decision — committee
- Time: 4–8 weeks end-to-end
- Comp: predictable, levels-based

### 7.2 Startup

- Less structured
- Fewer rounds (3–4 total)
- Founders часто в process
- Heavier take-home (or paid design sprint)
- Culture fit emphasized
- Faster process (2–4 weeks)
- Comp: more negotiable, equity-heavy

### 7.3 Mid-size scaleup

- Hybrid — structured but flexible
- 4–5 rounds
- Design director personal involvement
- Balance of take-home / whiteboard

---

## 8. Compensation negotiation

**Always negotiate.** Data points:

- **Levels.fyi** — Big Tech + scale-ups, actual offers
- **Blind app** — anonymous by company
- **Glassdoor** — broad but less accurate
- **Reddit r/cscareerquestions**, r/UXDesign
- **Pave, Comprehensive.io** — compensation databases
- **Design salary reports** (UX Collective yearly)

### 8.1 What to negotiate

- **Base salary** — most negotiable, anchoring
- **Sign-on bonus** — one-time cash
- **Stock / equity** (RSU for public, options for private)
- **Vesting schedule** — 4 years 25% cliff typical
- **PTO / vacation days** — often fixed but can add
- **Remote / office flexibility**
- **Start date**
- **Relocation package**
- **Title / level**

### 8.2 Approach

- **Receive offer in writing** before respond
- **Take 2–5 days** to evaluate
- **Gather competing offers** (or statements of interest) — leverage
- **Respond с counter** specific («I'm excited, but looking for base $X, sign-on $Y, given competing offer at…»)
- **Expect 2–3 rounds** of back-and-forth
- **Get final offer в writing** before accept

### 8.3 Levels vs titles

Big Tech uses levels:
- **Google**: L3 → L4 (mid) → L5 (senior) → L6 (staff) → L7 (senior staff) → L8 (principal)
- **Meta**: IC3 → IC4 → IC5 (senior) → IC6 → IC7 → IC8
- **Amazon**: L5 → L6 (senior) → L7 (principal) → L8
- **Apple**: IC3 → ICT4 → ICT5 → …

Match level across companies для comparison. Senior @ Google ≈ Senior @ Meta, but titles в startup vary wildly.

---

## 9. Practical prep timeline

### 4 weeks before

- Refresh portfolio + case studies (see [`02_portfolio_structure.md`](02_portfolio_structure.md), [`01_case_study_writing.md`](01_case_study_writing.md))
- Review target company: product, values, team, recent news
- Start practicing whiteboard (2–3 sessions/week)

### 2 weeks before

- Rehearse case study presentations (Loom recordings)
- Mock interview с friend (they play interviewer)
- Prepare STAR stories (write them out)
- Reverse interview questions list

### 1 week before

- Final polish of portfolio
- Sleep, exercise, hydrate
- Tools setup (FigJam / Miro ready)
- Technical check (camera, mic, screen share)

### Day of

- Dress appropriately (video call — shirt ok)
- Quiet, well-lit space
- Water nearby
- Notes visible (bullet prompts, not script)
- Backup internet (mobile hotspot)

---

## 10. Red flags — interviewer side

Some жёлтые flags during interview process сами:

- **No structured process** — you won't know how evaluated
- **No PM / eng present** в panel — siloed culture
- **No designer on panel** — не design-led company
- **Hostile critique** — not collaborative
- **«Design by committee» descriptions**
- **Unwilling to disclose comp range**
- **Extremely long process (>8 weeks)** — indecisive / bureaucratic
- **Conflicting messages** from interviewers about role
- **No senior designers at company** — no mentorship
- **Unpaid design assignments > 4 hours** — exploitative

You're interviewing them as much as they interview you.

---

## 11. Red flags — your side

Interviewers look для:

1. **Can't articulate decisions** — «just felt right»
2. **Solo hero narrative** — никто else contributed
3. **No outcome awareness** — don't know if worked
4. **Defensive под critique** — ego over openness
5. **Over-reliance on Dribbble aesthetic** — trend-follower
6. **No research / user thinking** — pure visual
7. **No trade-off talk** — only «best» solutions (reality is compromises)
8. **Bad-mouth past team / company**
9. **Lack of questions** — no curiosity
10. **Unclear on own level / scope** — doesn't match expected seniority
11. **Copy-paste take-home without thinking**
12. **No awareness of DS / a11y / edge cases**

---

## 12. Further reading

- [Levels.fyi](https://www.levels.fyi) — compensation data by company / level
- [Blind](https://www.teamblind.com) — anonymous employee discussions, offers data
- [Artiom Dashinsky — Solving Product Design Exercises](https://www.dashinsky.com/book) — book + exercises
- [Julie Zhuo — interviewing designers](https://joulee.medium.com) — blog posts
- [Sarah Doody — UX Notebook](https://sarahdoody.com/ux-notebook) — career deep dives
- [Lenny's Newsletter — interview prep](https://www.lennysnewsletter.com) — PM-heavy but transferable
- [UX Beginner — design interview guide](https://uxbeginner.com)
- [Bar Raiser — Amazon Leadership Principles](https://www.amazon.jobs/en/principles)
- [Refactoring Design interviews (Designer Fund)](https://designerfund.com)
- [Gergely Orosz — Pragmatic Engineer compensation posts](https://newsletter.pragmaticengineer.com)
- [Rob Walling — The Stair Step Method (for founders, but mindset useful)](https://robwalling.com)
- [Reddit r/UXDesign interview threads](https://reddit.com/r/UXDesign)
- [Design Hiring and Interviewing — Slava Shestopalov](https://medium.com/@shestopalov.slava)
- [Interviewing.io — design interviews section](https://interviewing.io)

---

## Cross-references

- [`01_case_study_writing.md`](01_case_study_writing.md) — case study structure used в portfolio review
- [`02_portfolio_structure.md`](02_portfolio_structure.md) — portfolio used в interview
- [`04_seniority_career_path.md`](04_seniority_career_path.md) — level expectations
- [`../11_practice_workflow/design_critique.md`](../11_practice_workflow/design_critique.md) — critique skills used в whiteboard
- [`../11_practice_workflow/stakeholder_communication.md`](../11_practice_workflow/stakeholder_communication.md) — cross-functional examples
- [`../02_ux_research/methods_overview.md`](../02_ux_research/methods_overview.md) — research vocabulary

---

## Changelog

- **2026-04-20** — создан как часть roadmap/11_career. Структура: форматы (portfolio review / whiteboard / take-home / behavioral / system fit), C-F-I-D-E-C framework для whiteboard, STAR для behavioral, compensation (Levels.fyi), timeline подготовки.
