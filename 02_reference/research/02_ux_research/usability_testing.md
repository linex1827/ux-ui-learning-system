# 05 — Usability Testing: moderated/unmoderated, протоколы, метрики

## TL;DR

Usability test = юзер выполняет **task** на product/prototype, ты наблюдаешь поведение. Это **evaluative** метод (работает ли решение?), не generative. 4 dimensions: moderated vs unmoderated, lab vs remote, scripted vs exploratory, formative (iteration) vs summative (benchmark). Think-aloud protocol — основа. Tasks ≠ questions. Metrics: success rate, time-on-task, error count, SUS (System Usability Scale 100-pt), SEQ (Single Ease Question 7-pt), NPS (relationship metric). Sample: 5 users formative (Nielsen), 20+ summative. Tools 2026: Maze (unmoderated), UserTesting / Lookback (moderated), Useberry, Lyssna. Самый частый промах: тестируешь mockup, выводы про реальность; или собрал opinions вместо behavior.

---

## 1. Зачем тестировать

### 1.1 Что отвечает

- **Можно ли** сделать task с product (success rate)
- **Сколько** времени / усилий это требует
- **Где** юзер застревает
- **Почему** застревает (моdeрated only)
- **Соответствует ли** mental model юзера дизайн-предположениям

### 1.2 Что **не** отвечает

- Будет ли юзер использовать в реальности (нужно diary / longitudinal)
- Сколько юзеров справятся (нужен большой sample → quant test)
- Лучше ли A vs B значимо (нужен A/B на production)
- Что юзеру **нравится** (это attitudinal — survey)

### 1.3 Когда обязательно

- Перед launch новой фичи
- После significant redesign
- Перед major investment в development
- При major drop-off в analytics
- Quarterly «pulse» check для существующих flows

### 1.4 Когда **не** обязательно

- Trivial UI iteration (button label) — A/B
- Comprehensive UX уже подтверждён, micro-tweak
- Нет prototype для testing (вернись к concept testing)
- Нет ясной hypothesis what to test

---

## 2. 4 dimensions usability test

### 2.1 Moderated vs Unmoderated

| Aspect | Moderated | Unmoderated |
|--------|-----------|-------------|
| Researcher present | Yes (live) | No (recorded async) |
| Probe «почему» | Yes | Limited (text follow-up) |
| Sample | 5–8 (deep) | 30–50+ (broad) |
| Cost | $$$ (time-intensive) | $ (parallel runs) |
| Speed | 1–2 weeks | Days |
| Best for | Complex flows, deep insight | Quant validation, simple tasks |
| Tools | Lookback, UserTesting, Zoom + Figma | Maze, Lyssna, Useberry |

### 2.2 Lab vs Remote

| Aspect | Lab | Remote |
|--------|-----|--------|
| Setting | Controlled, observation room | User's environment |
| Equipment | Eye-tracker, biometrics possible | Standard webcam + screen share |
| Realism | Lower (artificial) | Higher (natural context) |
| Cost | High ($1k+/session) | Low ($50–150/session) |
| Used for | Specialized research, hardware | 95% modern usability |
| 2026 default | Remote (post-COVID norm) | Yes |

### 2.3 Scripted vs Exploratory

- **Scripted** — strict tasks, same for all users (comparable, summative)
- **Exploratory** — looser, follow user's interest (discovery, formative)

Most usability tests = mostly scripted с room for follow-ups.

### 2.4 Formative vs Summative

- **Formative** — iterative, fix bugs as you go (low n, qual)
- **Summative** — benchmark, measure success of finished design (high n, quant)

Formative каждые 2 weeks, summative quarterly / pre-launch.

---

## 3. Think-aloud protocol

Cornerstone usability testing.

### 3.1 Что это

Юзер verbalizes thoughts во время task: «I'm looking for the settings... I see this gear icon, that should be it... wait, this opened user settings, I wanted account...»

### 3.2 Variants

- **Concurrent think-aloud** (during task) — most common, real-time insight, может slowdown
- **Retrospective think-aloud** (after task) — meta-observation, but recall biased
- **Hybrid** — quiet during, talk after each task

### 3.3 Setup language (от moderator)

В начале:
> «I'd like you to think out loud as you work — share whatever's going through your head. There are no right or wrong answers; I'm testing the design, not you. If you're confused, that's incredibly useful for us to know.»

When user goes silent:
> «What are you thinking right now?» (open, not leading)

When user asks for help:
> «What would you do if I weren't here?» (deflect, observe natural behavior)

### 3.4 Reference: Baymard's Think-Aloud at industry scale

Baymard Institute — практически единственный пример think-aloud applied **at industrial scale** в e-commerce. Их методология показывает что бывает, когда method выполняется properly:

- **25 rounds × ~176 sessions/round = 4,400+ moderated 1:1 in-lab sessions** (с 2009).
- **География:** US, UK, Germany, Ireland, Nordic countries — cross-cultural.
- **Session length:** ~1 hour, **2-4 tasks** per participant. Не больше — иначе fatigue ломает think-aloud quality.
- **Tasks:** real-world сценарии («find a case for your current camera», «book accommodation for a long weekend» — НЕ «find the search bar»).
- **Output:** 34,000+ documented usability issues → 788 guidelines → 275,000+ benchmark scores на 327 sites.

**Что взять для своей практики:**
1. **2-4 tasks max per session** — больше не работает с think-aloud.
2. **Real tasks, not UI tasks** — «find X you'd want» а не «click Settings».
3. **Cross-geography при возможности** — culture biases результаты, особенно для travel/global apps.
4. **Documenting at scale** — каждый issue tagged severity + frequency, иначе backlog без priority.

См. [`baymard_institute_2026.md`](baymard_institute_2026.md) §2 для деталей методологии.

### 3.5 Anti-pattern

- **Leading questions** during task: «Do you see the button?» → пропускает finding
- **Praising** user actions — biases self-confidence
- **Explaining design** — destroys learning data
- **Filling silence** with explanations

---

## 4. Tasks vs Questions

### 4.1 Task structure

Хороший task:
- **Realistic scenario** (контекст, не abstract)
- **Goal-oriented** (что достичь, не как)
- **Measurable success** (defined completion)
- **No leading hints** (не упоминай UI labels)

### 4.2 Examples

**BAD task:** «Click on Settings, then Account, then change your email.»
- Слишком specific, prescriptive, проверяет память не usability

**GOOD task:** «You just got married and want to update your email address on this account. Show me how you'd do that.»
- Realistic, goal, no UI hints

**BAD:** «What do you think of this design?»
- Это question (attitudinal), not task

**GOOD:** «Imagine you're [persona context]. Find a [thing you'd realistic want]. Walk me through.»

### 4.3 Task complexity

- Simple (1 step) — для focused tests
- Multi-step (3–5 actions) — typical
- Complex (>5 steps) — может show overall flow weakness, harder to isolate issue

### 4.4 Number of tasks per session

Limit 5–8 tasks для 60-min session.

```
60-min session:
- 5 min warm-up
- 5 min context briefing
- ~7 tasks × 5 min = 35 min
- 10 min debrief / SUS / open questions
- 5 min buffer
```

### 4.5 Task ordering

- Easy → hard (build confidence)
- Or: most-important-first (если sessions cut short, важное covered)
- Randomize where possible (avoid order effects)

---

## 5. Метрики

### 5.1 Behavioral (observed)

#### Success Rate
% users completing task без assistance.
- Measurable: 0%, 50%, 100% per task
- Benchmark: 78% average baseline (Sauro, NN/g)
- <50% = критическая usability problem

#### Time on Task
Average seconds для completion.
- Benchmark differs by task complexity
- Outlier handling: log-normal distribution, use median

#### Error Count
Кол-во incorrect actions / wrong paths / asked for help.
- Critical errors (cannot recover) vs minor (recovers)
- Heuristic: 2+ errors per task on >30% users = redesign

#### Click / tap count
Actual vs optimal path. Если 5 vs 3 — friction.

### 5.2 Attitudinal (self-reported)

#### SEQ (Single Ease Question)
Sauro 2009. После каждой task:
> «Overall, how difficult or easy was this task?»
> 1 (Very difficult) — 7 (Very easy)

- Single number per task, fast
- Strong correlation с completion rate
- Industry standard

#### SUS (System Usability Scale)
Brooke 1986, 10 questions, 5-point Likert. Score 0–100.
- >68 = above average
- >80 = excellent
- <50 = poor
- Standardized, allows benchmarking

Standard 10 SUS questions ([free PDF](https://measuringu.com/sus/)).

#### NPS (Net Promoter Score)
> «How likely are you to recommend this to a friend?» 0–10
- 9–10 = promoter, 7–8 = passive, 0–6 = detractor
- NPS = %promoters - %detractors
- **Не usability метрик** — measures relationship, не task. Don't confuse.

#### CES (Customer Effort Score)
> «How much effort did it take to [do task]?» 1–7
- Specifically для self-service / support contexts

### 5.3 Combined metric: UMUX-Lite

4 questions, similar к SUS but shorter. Good для quick post-test.

### 5.4 Discount metrics

Если sample слишком мал для quant — focus на qualitative observations + SEQ. Не делай claims «success rate 60%» с n=5.

---

## 6. Sample size revisited

### 6.1 Nielsen's «5 users find 80%»

Каноническое число от Jakob Nielsen 1993:
- Для qualitative formative usability
- Single user segment
- Iterative testing (test → fix → re-test)

### 6.2 When to go larger

| Goal | Sample |
|------|--------|
| Find majority issues, single segment | 5 |
| Cover 2+ personas/segments | 5 per segment |
| Compare design A vs B (preference) | 30+ |
| Measure success rate quantitatively | 20–30 |
| SUS benchmark с confidence | 30+ |
| Statistical significance task time | 30+ |
| Production A/B test | 1k+ |

### 6.3 Reality check

В практике product teams:
- Formative round: 5–8
- Pre-launch validation: 15–20
- Post-launch benchmark: 30+

NN/g [calculator для sample size](https://www.nngroup.com/articles/how-many-test-users/) рекомендуется для precise needs.

---

## 7. Lab vs Remote vs Guerrilla

### 7.1 Lab testing

- Controlled environment
- Eye-tracker / biometric possible
- $1k+ per session
- Used in: high-stakes, hardware, novel interactions

### 7.2 Remote moderated

- Zoom / Lookback / UserTesting
- User в natural environment
- Cost: $50–150 + tools
- 95% modern usability — это default 2026

### 7.3 Remote unmoderated

- Maze / Lyssna / Useberry
- Async, parallel runs
- $0–500 для tools
- Faster, larger sample
- Limit: cannot probe «почему»

### 7.4 Guerrilla testing

- Approach strangers in coffee shop, library, conference
- 5–10 min each, ask quick task
- Free, very fast
- Used for: early-stage validation, basic comprehension

Pro:
- Zero recruitment cost
- Real-world casual user
- Fast iteration

Con:
- Sample bias (who's in coffee shop)
- Short time, no deep insight
- Не для complex products / B2B

### 7.5 Hallway testing

- Internal: ask coworker not on project for 5 min
- Free, instant feedback
- Internal bias (coworker syndrome)
- Used for: rapid iteration on prototypes

---

## 8. Tools (2026 landscape)

### 8.1 Unmoderated platforms

| Tool | Strength | Pricing |
|------|----------|---------|
| **Maze** | Figma integration, fast setup | $99–399/mo |
| **Lyssna** (бывш. UsabilityHub) | 5-second / first-click tests strong | $75–175/mo |
| **Useberry** | Affordable, Figma | $39+/mo |
| **UserTesting Lite** | Brand recognition, panel access | $40+/mo |
| **Userlytics** | Mobile testing, panel | $49+/test |

### 8.2 Moderated platforms

| Tool | Strength | Pricing |
|------|----------|---------|
| **Lookback** | Best-in-class moderated, mobile, quotes | $25/mo |
| **UserTesting** | Enterprise, panel access | $400+/mo |
| **Zoom + Figma + Calendly** | DIY combo | Cheapest |
| **Userlytics** | Hybrid | $99+/mo |

### 8.3 Recruitment platforms

- **User Interviews** — broad panel, $50+/recruit
- **Respondent.io** — professional / specialized
- **Userlytics panel** — built-in
- **Prolific** — academic-leaning, fast
- **Internal customer DB** — cheapest, biased

### 8.4 Analytics + heatmap (continuous insight)

- **Hotjar** — heatmaps + recordings, $32+/mo (free tier)
- **Microsoft Clarity** — free, similar to Hotjar
- **FullStory** — enterprise, $1k+/mo
- **LogRocket** — dev-focused, replays + console

### 8.5 Repository

- **Dovetail** — store all sessions, AI synthesis, $89/user/mo
- **Notably** — alternative, cheaper
- **EnjoyHQ** — mature option

---

## 9. Process: typical usability study (3 weeks)

### Week 1: Plan + Recruit

**Day 1–2: Plan**
- Define research questions
- Write tasks (review с PM)
- Decide: moderated/unmoderated, sample size, tools
- Draft screener

**Day 3–7: Recruit**
- Post screener, send to panel/internal
- Schedule sessions
- Send confirmation + tech check
- Pilot: 1 session с teammate to debug

### Week 2: Conduct

**5–8 moderated sessions, 60 min each:**

```
0:00 – 0:05  Welcome, consent, recording start
0:05 – 0:10  Background questions (warm-up)
0:10 – 0:50  Tasks (5–7 tasks, ~5 min each)
                + SEQ after each
0:50 – 0:55  SUS / NPS questionnaire
0:55 – 1:00  Open feedback, thanks
```

**Notes during, transcripts after.**

### Week 3: Analyze + Report

**Day 1–2: Watch + tag**
- Re-watch sessions, tag observations в Dovetail/spreadsheet
- Calculate quant metrics (success rate, time, SEQ avg, SUS)

**Day 3–4: Synthesize**
- Affinity map observations
- Identify top issues by frequency × severity

**Day 5: Report**
- 1-page summary с top findings
- Detailed report: issues, evidence, recommendations
- Slack share + Loom walkthrough

### After: Re-test
Iterate on top issues, re-test in 4 weeks.

---

## 10. Severity rating

For each found issue, rate severity (NN/g 5-point):

```
4 - Catastrophic   Blocker, must fix before launch
3 - Major          Causes serious frustration / blocks task
2 - Minor          Causes hesitation / inconvenience
1 - Cosmetic       Aesthetic / very minor
0 - Suggestion     Not really a problem, opportunity
```

Combine с frequency:
- High frequency × high severity = top priority
- Low freq × low sev = backlog

---

## 11. Report structure

### 11.1 Executive 1-pager

- Goal of study
- Method (moderated/unmoderated, n=)
- Top 3 findings
- Top 3 recommendations
- Link to detailed report

### 11.2 Detailed report

- Background / research questions
- Method, participants, tasks
- Results per task (success, time, errors, SEQ)
- SUS / NPS overall
- Issue list with severity + frequency
- Quotes per issue
- Recommendations + priority
- Appendix: full task list, screener, raw data

### 11.3 Loom walkthrough (modern preferred)

10-min video of researcher walking through key clips. Most stakeholders watch this, not read report.

### 11.4 Slack TL;DR

3 sentences + link. Most team only reads this.

---

## 12. Anti-patterns / red flags

1. **Leading tasks** — «Click the Settings button» tests memory, not findability
2. **Asking opinions** — «Do you like it?» — это survey, не usability
3. **Praising user** — biases their behavior
4. **Explaining design** — destroys data
5. **Skip pilot** — first real session debugs your protocol, costly
6. **Test mockup, claim production** — interactions matter
7. **n=5, claim significance** — no statistical claims with small n
8. **Skip SEQ/SUS** — leave money on table (free quant data)
9. **Test only happy path** — edge cases / errors uncovered
10. **Friends/team as participants** — fatal bias
11. **Recruiter biases** (only happy customers from CS) — false positive
12. **No video/recording** — losing 80% of data
13. **No severity rating** — backlog без priority
14. **Test → no fix → re-test** — iteration is the point
15. **Stakeholder watch live, interrupts** — must be observers only
16. **Report без recommendations** — data dump
17. **Moderator solving** — destroys realism
18. **No follow-up question** — «what made you think that?» missed

---

## 13. Practical: первый usability test для бэкенд-дева

### 13.1 Stack минимум

- Zoom (free) + screen share
- Calendly free
- Figma prototype или live URL
- Notion / Google Docs для notes
- Otter.ai для transcript ($16.99/mo)
- Internal/colleague recruitment (5 sessions)

### 13.2 First-test mistakes ожидать

- Forget to start recording
- Lead user with «click here»
- Solve the task when stuck
- Forget SEQ after task
- Skip warm-up, jump in
- 90-min sessions, exhaust everyone

### 13.3 Win condition

«Если 1 issue был обнаружен, который ты не predicted — test сработал».

### 13.4 Practice path

1. Test internal: 3 hallway tests за 1 day на existing product
2. Watch 2 sessions other people running
3. Pair-moderate с senior (he leads, you observe)
4. Lead with senior observing, get feedback
5. Solo full study after 5–10 sessions experience

---

## 14. Special: AI tool testing (2026 specific)

Testing AI-powered features adds complexity:

- **Reproducibility** — AI output varies, define «task success» loosely
- **Hallucination handling** — show recovery flows, not just happy path
- **Trust calibration** — measure user comfort with output (Likert)
- **Latency expectations** — Doherty threshold relevant (см. `../01_foundation/laws_of_ux.md`)
- **Disclosure** — does user understand it's AI? Test understanding
- **Iteration UX** — refining/correcting prompts

Tools: still Maze/Lookback work, добавь longer sessions для exploration.

---

## 15. Further reading

### Книги
- **Steve Krug — *Rocket Surgery Made Easy*** (2010, ISBN 978-0321657299) — DIY usability testing.
- **Jeff Sauro, James Lewis — *Quantifying the User Experience*** (2nd ed, 2016, ISBN 978-0128023082) — measurement bible.
- **Tom Tullis, Bill Albert — *Measuring the User Experience*** (2nd ed, 2013, ISBN 978-0124157811) — comprehensive metrics.
- **Jakob Nielsen — *Usability Engineering*** (1993, ISBN 978-0125184069) — classic.
- **Carol Barnum — *Usability Testing Essentials*** (2nd ed, 2020, ISBN 978-0128169421) — modern handbook.

### Статьи
- [NN/g — Usability Testing 101](https://www.nngroup.com/articles/usability-testing-101/) — base intro.
- [NN/g — Why You Only Need to Test with 5 Users](https://www.nngroup.com/articles/why-you-only-need-to-test-with-5-users/) — Nielsen original.
- [NN/g — How Many Test Users in a Usability Study?](https://www.nngroup.com/articles/how-many-test-users/) — calculator.
- [MeasuringU — SUS](https://measuringu.com/sus/) — Sauro's site, gold standard for SUS.
- [NN/g — Severity Ratings for Usability Problems](https://www.nngroup.com/articles/how-to-rate-the-severity-of-usability-problems/).
- [Smashing Magazine — *Remote Usability Testing*](https://www.smashingmagazine.com/2020/04/remote-usability-testing/).
- [A List Apart — *Usability Testing Demystified*](https://alistapart.com/article/usability-testing-demystified/).
- [Maze — *Usability Testing Guide*](https://maze.co/guides/usability-testing/).
- [Baymard — Research Methodology](https://baymard.com/research/methodology) — gold-standard описание Think-Aloud at scale, eye-tracking + benchmark + quant studies.

### Видео
- [Steve Krug — Don't Make Me Think (talks)](https://www.youtube.com/results?search_query=steve+krug) — usability testing demos.
- [Lookback — usability test examples](https://www.lookback.com/) — real session clips.

---

## Cross-references

- [`01_methods_overview.md`](01_methods_overview.md) — usability testing in landscape
- [`02_user_interviews.md`](02_user_interviews.md) — different but related qual method
- [`03_personas_jtbd.md`](03_personas_jtbd.md) — persona-based test scenarios
- [`04_journey_mapping.md`](04_journey_mapping.md) — usability findings update CJM
- [`../01_foundation/user_psychology.md`](../01_foundation/user_psychology.md) — Nielsen heuristics applicable
- [`../01_foundation/laws_of_ux.md`](../01_foundation/laws_of_ux.md) — laws as test rubric
- [`../03_ux_design/wireframing_prototyping.md`](../03_ux_design/wireframing_prototyping.md) — prototype fidelity for testing
- [`../07_design_tools/research_tools.md`](../07_design_tools/research_tools.md) — tool deep-dive
- [`baymard_institute_2026.md`](baymard_institute_2026.md) — Baymard Think-Aloud at industrial scale (4400+ sessions, 200K hours)

---

## Changelog

- **2026-04-20** — initial. 4 dimensions, think-aloud, tasks vs questions, metrics (SUS/SEQ/NPS/CES), sample sizes, severity rating, AI tool testing 2026, бэкенд-dev first-test guide.
- **2026-05-03** — добавлена §3.4 «Baymard's Think-Aloud at industry scale» (25 rounds × 4400+ sessions, cross-geography, 2-4 tasks per session, real-world не UI-tasks). Renumber: «Anti-pattern» → §3.5. §15 Further reading + Cross-references дополнены ссылкой на Baymard methodology + research-snapshot.
