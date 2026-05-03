# 03 — Design critique: как давать и получать обратную связь, которая делает работу лучше

## TL;DR

Critique — это **institution**, не «комментарии». Working format: presenter даёт **context+goal+вопросы**, reviewers следуют **observe → interpret → suggest** (не «мне не нравится»). Bad feedback («make it pop», «a little more blue», «too simple») — отказ от мышления, заменяет работу спикера. Good feedback framework: **describe what you see → evaluate against goal → suggest concrete change**. Two formats: **live pinup** (45–60 min, 3–5 designers, structured) и **async Figma comments** (для мелких iteration). Psychological safety обязательна — без неё crit умирает за 2 месяца. Не вся работа нужна crit — иногда просто approve. Books: Scott Berkun «How to Run a Design Critique», DesignerUp critique guide, IDEO «Critique culture».

---

## 1. Зачем нужен critique (контекст для backend-dev)

Backend-dev знает code review. Critique — это его аналог для design, но с двумя важными отличиями:

1. **Output более subjective.** Код или работает, или нет (есть unit tests). Дизайн «работает», но качество измеряется taste'ом и user-fit'ом — критика помогает калибровать.
2. **Намного больше реляционная.** Code review tame в нelectrons («fix this, LGTM»). Crit personal — твою «детку» обсуждают вслух. Без psychological safety не работает.

### 1.1. Что critique даёт

- **Calibration** — сверяешь свой taste с командным.
- **Перспектива** — другие видят то, что ты пропустил (cognitive blindspot).
- **Качество** — финальный output лучше, чем solo.
- **Knowledge sharing** — джуниор учит у сениора, наоборот тоже.
- **Команда aligns** на дизайн-direction.
- **Personal growth** — даёт language для defending and developing работы.

### 1.2. Что critique НЕ

- Не голосование («какой нравится больше?»).
- Не approval stamp («можно ли коммитить?»).
- Не therapy session («как ты себя чувствуешь по поводу design?»).
- Не direction-setting от boss («сделай так-то, я VP»).

См. [`../13_career/seniority_career_path.md`](../13_career/seniority_career_path.md) для роли critique по seniority.

---

## 2. Два формата: live vs async

### 2.1. Live pinup / crit session

- **Длительность**: 45–90 минут.
- **Участники**: 3–6 designers + опционально PM/eng.
- **Частота**: weekly или biweekly.
- **Format**: 3–5 presenters × 10–15 min each.

Best для:
- Major decisions (direction, IA, large redesigns).
- Когда дизайнер «застрял» — нужно think aloud с командой.
- Cross-team alignment.
- Junior работа (нужна explicit teaching).

### 2.2. Async (Figma comments / Slack thread)

- **Длительность**: распределена.
- **Участники**: anyone tagged.
- **Частота**: continuous, on-demand.

Best для:
- Iteration of finalized direction.
- Microcopy choices.
- Specific component questions.
- Quick gut-check.
- Distributed teams через зоны времени.

### 2.3. Hybrid

Commun pattern: live crit для major + async для daily. Скользящий — mostly async, live по мере необходимости.

---

## 3. Presenter's role (как готовиться и презентовать)

Presenter — **owner процесса**. Качество critique зависит от quality presentation на 60%.

### 3.1. Подготовка (15–30 min до session)

Готовь **3 вещи**:

1. **Context** — 1–2 minute setup:
   - Что за продукт / feature
   - Кто audience
   - Какая business / user goal
   - Какие constraints (timeline, technical, brand)

2. **Goal** — что должно решать дизайн:
   - User goal (например, complete sign-up в <2 min)
   - Business goal (например, increase free → paid conversion 5%)
   - Constraints / non-goals

3. **Specific questions** для review:
   - «Я между двумя navigation patterns: top tabs vs side rail. Какая лучше для X workflow?»
   - «Меня не устраивает empty state — выглядит cold. Идеи для tone?»
   - НЕ «what do you think?» (получишь generic).

### 3.2. Presenting (5–10 min)

Структура:
1. **Context** (1 min)
2. **Goal** (30 sec)
3. **Process so far** (1 min — что попробовал, что отверг, почему)
4. **Current direction** (3 min — show в Figma)
5. **Specific questions** (1 min — phrase clearly)

### 3.3. Что НЕ делать в presentation

- **Defending перед feedback'ом** — «ну я выбрал Z потому что...» — заглушает critique.
- **Apology mode** — «извините, ещё не доделал». Show in-progress без apology.
- **Selling** — «смотрите как красиво» — это presentation, а не crit.
- **Reading все детали из Figma** — high-level, не pixel.
- **Going overtime** — respect timebox. Лучше short + extend если интерес.

### 3.4. Receiving critique (тяжёлая часть)

- **Listen first**, не interrupt.
- **Take notes** — even если не agree.
- **Ask clarifying questions** («can you say more about why X feels off?»).
- **Don't defend immediately** — say «interesting, let me think on that». Decide later.
- **Don't take personally** — feedback на работу, не на тебя.
- **Closing notes** — «top 2 things я take action on: X, Y».

### 3.5. After critique (важно)

- В течение 24h — write down decisions. Что accepted, что rejected, почему.
- Update Figma / Notion с new direction.
- Loop back в next crit с follow-up.
- Thank reviewers, особенно those, кто disagreed (они rare gem).

---

## 4. Reviewer's role (как давать обратную связь, которая работает)

### 4.1. Framework: Describe → Evaluate → Suggest

Это **canonical** structure (Scott Berkun, DesignerUp, IDEO).

**1. Describe (observe what you see):**
- «I see the primary button is below the fold on mobile.»
- «I notice three different colors used for status indicators.»
- «The headline takes 2 lines on tablet.»

Это objective. Не judgment.

**2. Evaluate (against the goal):**
- «If goal is sign-up completion, button below fold likely hurts.»
- «Three colors — this conflicts with goal of clear status hierarchy.»
- «2-line headline reduces hierarchy.»

Tied to **goal presenter stated**, not your aesthetic preference.

**3. Suggest (concrete change or question):**
- «Could you try sticky CTA above fold?»
- «What if status indicators reduce to 2 colors + iconography?»
- «Consider tighter type scale or shorter headline.»

Concrete, actionable. Не «улучши».

### 4.2. Hierarchy of feedback (что matters more)

Дай feedback по этим уровням, в порядке:

1. **User goal alignment** — does this solve the user problem?
2. **Information architecture** — структура right?
3. **Interaction model** — как user manipulates?
4. **Visual hierarchy** — focus point clear?
5. **Specific details** — typography, color, spacing.

Не давай detail-feedback («colour off») если уровень 1 broken («unclear what to do here»). Wasted feedback на high-priority.

### 4.3. Что качественный reviewer делает

- **Asks before suggests** — «can you say more about constraint X?» before «do Y».
- **Cites principles** — «Fitt's law suggests larger target» (см. [`../01_foundation/laws_of_ux.md`](../01_foundation/laws_of_ux.md)).
- **Reference examples** — «Linear handles this как...» с screenshot.
- **Acknowledges trade-offs** — «X helps Y but trades off Z, that OK?»
- **Differentiates own preference vs principle** — «my taste, не principle: ...».

### 4.4. Что качественный reviewer НЕ делает

- Doesn't redesign («I'd do it like this... [draws]»). Suggest direction, не finished alternative.
- Doesn't pile on (если 3 reviewers сказали same — 4-й не нужен).
- Doesn't dominate time. 1 reviewer = 30% of crit time max.
- Doesn't bring own agenda («ну а я бы вообще другой product сделал»).
- Doesn't get personal.

---

## 5. Bad feedback (примеры и их replacement)

### 5.1. «Make it pop»

**Translation**: «I have no specific feedback, I want it different.»
**Better**: «I think the CTA loses hierarchy because of competing visuals. Consider increasing contrast on primary or reducing weight on secondary elements.»

### 5.2. «A little more blue»

**Translation**: «I have aesthetic preference, не principle.»
**Better**: «If brand emphasis is X, current accent feels weak; consider shifting hue toward your primary brand color, or reduce other competing colors.»

### 5.3. «Too simple»

**Translation**: «I expect more visible work.»
**Better**: «I'm worried this might appear unfinished to user. Could test with quick guerrilla user-test, or add subtle visual texture (not hierarchy disruption).»

### 5.4. «I don't like it»

**Translation**: nothing useful.
**Better**: «I notice X, which conflicts with goal Y because Z.»

### 5.5. «It's been done before»

**Translation**: vague pattern fatigue.
**Better**: «This pattern (e.g., side modal) is overused in our context, may signal lack of differentiation. Consider X variant.»

### 5.6. «Just make it cleaner»

**Translation**: I want something different, lazy to articulate.
**Better**: «I see X visual elements in this area. Could you reduce to ≤Y to give space к focal action?»

### 5.7. «Why is this purple?»

**Translation**: questioning без context, may be challenge or curiosity — unclear.
**Better**: «Curious about purple choice — does it tie to brand or other reason? I'd consider alternatives if just default.»

### 5.8. «Looks AI-generated»

**Translation**: smells AI-slop, no specifics.
**Better**: «I see usual Claude/Figma Make patterns: identical card sizes, generic icons, standard layout. Add 2–3 distinctive elements (asymmetry, custom illustration, unconventional spacing) to differentiate.»

См. [`../09_ai_design_tools/ai_augmented_workflow.md`](../09_ai_design_tools/ai_augmented_workflow.md) для анти-pattern AI slop.

---

## 6. Psychological safety (foundation)

Без psychological safety crit мёртв за 2 месяца. Designers stop sharing, sharing only «safe» work, leadership not getting honest signal.

### 6.1. Что create safety

- **Same status в room** — junior может critique senior без backlash.
- **No personal attacks** — feedback на work, не на person.
- **Vulnerability у leader** — manager presenting своё в crit, taking critique publicly.
- **Trust building outside crit** — coffee, 1:1s, casual interactions.
- **Explicit norms** — written down («we don't say "I don't like"»).

### 6.2. Что destroy safety

- Public ridicule.
- Performance review tied to «brought work to crit» (incentivizes hiding).
- Senior interrupting junior («let me show you...»).
- Sarcasm, eye rolls, body language.
- VP «just observing» (creates judgment chill).

### 6.3. Если safety нет

Сначала fix safety. Без — формальный crit просто wastes time.

Practical: 1:1 conversations с reviewers, written norms, anonymous feedback initially, leadership modeling vulnerability.

См. [Amy Edmondson's «The Fearless Organization»](https://amycedmondson.com/the-fearless-organization/) — research-based foundation.

---

## 7. Когда critique НЕ нужен

Не вся работа deserves crit. Knowing когда skip — signal of seniority.

### 7.1. Skip crit для:

- **Trivial iterations** — micro-copy tweak, color adjustment within DS, minor padding.
- **Pattern application** — applying existing component to new screen identically.
- **Time-critical hotfix** — broken UI ship now, crit later.
- **Out-of-scope для команды** — niche specialist work (3D, motion-heavy) where команда не has expertise.
- **Personal exploration** — sketching, not yet proposal.

### 7.2. Crit instead через:

- Slack thread с 1 trusted reviewer.
- Async Figma comments (1–2 reviewers).
- Direct DM: «quick gut check please».

### 7.3. Approve без crit OK для:

- Junior иногда «I'll just do that» (after senior sign-off).
- Small experiments / A/B tests.
- Internal tools без user impact.

---

## 8. Crit для AI-generated работы (2026 specific)

К 2026 50%+ design work touched AI. Crit для AI work — particular attention points:

### 8.1. Что особенно проверять

- **Generic patterns** — выглядит как любой SaaS lending? Or has distinctive elements?
- **Edge cases** — empty/error/loading covered? Or only happy path generated?
- **Brand voice** — copy sound like brand? Or generic encouraging tone?
- **A11y** — AI часто miss focus, contrast.
- **DS adherence** — using actual tokens? Or hex / px hardcoded?

### 8.2. Question для presenter

- «How much was AI vs human?»
- «What did you reject from AI output, why?»
- «What edge cases tested?»

### 8.3. Не crit AI itself

«Claude Design не делает это хорошо» — useless. Crit конкретный output, not tool.

---

## 9. Crit at scale (large team, multiple offices)

Когда team растёт >10 designers, single weekly crit impossible.

### 9.1. Models

- **Pod crits** — 4–6 designers в pod, weekly. Cross-pod monthly.
- **Topic crits** — by surface (mobile, web, marketing) или by theme (a11y, motion).
- **Async-first** — Figma + Slack, weekly summary в team meeting.
- **Open office hours** — senior available 2 hours/week для drop-in crit.

### 9.2. Crit governance

- Norms documented (Notion).
- Onboarding new designer includes «how to crit».
- Quarterly review: «is crit still working?»
- Regular rotation of facilitator (не always one person).

---

## 10. Working examples (companies 2026)

### 10.1. Linear
Async-first Figma comments + occasional video walkthrough. Weekly «design huddle» (60 min) для major work. Ноtable: уровень craft — inspirations Vercel, Stripe.

### 10.2. Vercel
Combination of design crit and design engineer crit (DE present builds, не Figma). Sometimes live shipping demo.

### 10.3. Stripe
Formal crit ritual. «Design partners» pair (1 designer + 1 Stripe-внутренний critic). Stripe Press values craft (book publishing подход к software).

### 10.4. Figma (themselves)
«Make Together» culture. Live в Figma file, multiplayer comment threads.

### 10.5. Shopify
Cross-functional crit (designer + PM + eng + occasional CX). Heavy async (distributed).

### 10.6. IDEO
Critique central к их culture. «Build to think» — present prototype, не Figma.

См. [IDEO blog post on critique culture](https://www.ideo.com/journal/critique).

---

## 11. Common pitfalls

### 11.1. «Crit theater»

Performative crit. Reviewers play role, не actually engaged. Sign — same comments по everyone's work. Fix — facilitator призывает specifics.

### 11.2. Senior dominates

Senior interrupts, takes 80% time. Junior shut down. Fix — facilitator timebox per reviewer, junior speaks first.

### 11.3. Crit без preparation

Reviewer sees Figma first time в crit. Generic feedback. Fix — share Figma 24h before, async warm-up.

### 11.4. No follow-up

Decisions made in crit, not documented. Repeat next month. Fix — written notes, action items in Linear.

### 11.5. Crit как design-by-committee

5 reviewers = 5 directions, presenter confused. Fix — facilitator synthesizes («main themes I heard: X, Y; tension between A vs B»).

### 11.6. Critique-shaming

«You should've known better» — destroys safety. Fix — assume positive intent, focus on work не person.

### 11.7. Skipping clarification

Reviewer assumes context. Suggests changes that don't fit constraints. Fix — ask first.

### 11.8. Outsider voice gets drowned

PM/eng в crit но dominant designers ignore. Fix — explicit «PM perspective» round.

### 11.9. No feedback на feedback

Presenter never says what was useful. Reviewers don't calibrate. Fix — closing «top 2 things I'm taking from this crit».

### 11.10. Crit replaces user research

Internal opinion ≠ user truth. Fix — bring user data to crit when possible.

См. [`../02_ux_research/usability_testing.md`](../02_ux_research/usability_testing.md).

---

## 12. AI tools для critique (2026)

### 12.1. AI-as-critic (preliminary review before live crit)

Промпт example:

```
Ты — senior product designer.
Ревью этого Figma frame по 4 критериям:
1. User goal alignment (предполагай goal: sign-up completion)
2. Visual hierarchy (clear focal action?)
3. A11y (WCAG 2.1 AA: contrast, focus, ARIA, target size)
4. Edge cases (empty, error, loading mentioned?)

Output: bullet list of observed issues с severity.
End: 3 highest-priority concerns to discuss in live crit.
```

Используй для self-review перед бросанием на team. Не replaces human crit.

### 12.2. AI synthesis после crit

Скармливаешь Claude transcript / notes crit'а → генерирует action items, themes.

### 12.3. Claude Design plugin

Включает «critique» mode — формализованная feedback по template ([plugin page](https://claude.com/plugins/design)).

См. [`../09_ai_design_tools/claude_skills_ecosystem.md`](../09_ai_design_tools/claude_skills_ecosystem.md).

---

## 13. Шаблон crit norms (для команды, copy-paste)

```
# Design Crit Norms

## Format
- 60 minutes, 3 presenters × 15 min each
- Tuesday 14:00–15:00, hybrid (Zoom + room)

## Presenter
- Share Figma 24h before
- Bring: context (1 min), goal (30 sec), questions (1 min)
- Don't defend before feedback
- Don't apologize
- Note 2 takeaways at end

## Reviewer
- Read Figma before crit
- Frame feedback: Describe → Evaluate → Suggest
- Tie to user goal, not personal preference
- Don't redesign in crit
- Don't pile on (if N reviewers said it, you don't need to)
- Junior speaks first

## Facilitator (rotating)
- Timebox each presenter
- Synthesize themes
- Take notes, post in Slack after

## Red flags
- "Make it pop", "I don't like it", "Make it cleaner"
- Personal attacks
- Senior interrupting junior

## After
- Presenter writes 1-paragraph summary in Notion
- Decision log updated
```

---

## 14. Further reading

- [Scott Berkun «How to run a design critique»](https://scottberkun.com/2010/how-to-run-a-design-critique/) — canonical article
- [DesignerUp critique guide](https://designerup.co/blog/the-ultimate-guide-to-design-critiques/) — practical comprehensive
- [«Discussing Design» book — Adam Connor & Aaron Irizarry](https://discussingdesign.com/) — full book on critique
- [IDEO journal on critique culture](https://www.ideo.com/journal/critique) — IDEO perspective
- [Amy Edmondson «The Fearless Organization»](https://amycedmondson.com/the-fearless-organization/) — psychological safety research
- [Figma blog: building feedback culture](https://www.figma.com/blog/critique-feedback-design/) — practical for distributed teams
- [Linear's Operating manual](https://linear.app/method) — async crit reference

---

## Cross-references

- [`01_daily_process.md`](01_daily_process.md) — calendar для crit
- [`02_agile_scrum_for_designers.md`](02_agile_scrum_for_designers.md) — где crit в process
- [`04_stakeholder_communication.md`](04_stakeholder_communication.md) — feedback от non-designers
- [`05_dev_handoff_qa.md`](05_dev_handoff_qa.md) — feedback от eng
- [`../01_foundation/laws_of_ux.md`](../01_foundation/laws_of_ux.md) — principles для citation в crit
- [`../09_ai_design_tools/ai_augmented_workflow.md`](../09_ai_design_tools/ai_augmented_workflow.md) — AI slop как crit object
- [`../13_career/seniority_career_path.md`](../13_career/seniority_career_path.md) — crit ownership по уровням

---

## Changelog

- **2026-04-20** — создан. Структура: format (live + async), presenter/reviewer roles, Describe→Evaluate→Suggest framework, bad feedback examples, psychological safety, when skip crit, AI-augmented crit 2026, scale, norms template.
