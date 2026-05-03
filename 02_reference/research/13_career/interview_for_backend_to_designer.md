# Interview: backend engineer → Design Engineer transition

## TL;DR

Backend-dev на DE-интервью защищается **другим оружием**, чем junior-designer. Взять верх через: (а) **systems thinking** — компоненты как API, design tokens как config, accessibility как contract; (б) **technical depth в take-home** — production-quality code за 6-8 часов; (в) **engineering analogies** при защите design decisions. Ключевые компании 2026: **Vercel** (Senior $196-294K, Staff $240K+, take-home build component), **Linear** (4-6 недель, **paid 2-5 day work trial** — флагманский pattern), **Stripe** (6 недель, live coding в shared editor, AI-prohibited, no LeetCode). Часто провал-точки backend-dev'ов: (1) не могут защитить **визуальные** decisions без code-аргументов, (2) переусложняют take-home (over-engineering), (3) пропускают design critique в whiteboard. Compensation negotiation: Levels.fyi DE-band $150-300K, equity критична, Figma Pro reimbursement стандарт.

---

## 1. Карта target-компаний 2026

| Компания | Process | Timeline | Take-home | Salary band (US, total comp) |
|----------|---------|----------|-----------|------------------------------|
| **Vercel** | 4-5 stages | 4-6 нед | Часто component build (4-6h) | Senior $196-294K base + equity |
| **Linear** | 3-4 + paid work trial | 4-6 нед | **2-5 day paid trial** (real project) | Estimated $180-280K + equity |
| **Stripe** | 5-6 stages | 6 нед (2 если referral) | Live coding (CoderPad), no LeetCode | Senior SWE $250-380K total |
| **Figma** | 4-5 stages | 4-8 нед | Take-home + design critique | $221-780K total comp range |
| **Notion** | 4 stages | 4-6 нед | Component build + product critique | $200-350K total |
| **Raycast** | 3-4 stages | 3-5 нед | Polished take-home (4-8h) | ~$170-260K |
| **Anthropic** | 4-5 stages | 4-6 нед | Take-home + product thinking | $300-500K total |

**Source:** Vercel careers ($196-294K SF base публично), Levels.fyi, Glassdoor 2026 data.

---

## 2. Stage-by-stage: типичный DE-loop

### 2.1 Recruiter screen (30 мин)
**Что спросят:**
- Почему DE? (a не SWE / не Designer)
- Почему именно эта компания?
- Compensation expectations
- Notice period

**Backend-dev pitfall:** говорить «я устал от backend» — flag burnout. Лучше: «10 лет building systems научили меня, что craft на surface-уровне (UX) под-инвестирован. DE — наиболее прямой путь применить мой systems-mindset к surface.»

### 2.2 Hiring manager interview (45-60 мин)
**Что спросят:**
- Опиши свой переход backend → DE. Какие конкретные шаги?
- Покажи 1-2 проекта в портфолио, где ты делал visual decisions
- Как ты узнаёшь что hover-state «правильный»?
- Что в Linear/Vercel/Stripe тебя engages?
- Как ты learn новые design-навыки? (книги, ментор, practice)

**Backend-dev win:** показать **самообразование путь** конкретно: «Я прошёл NN/g articles по WCAG, читал Refactoring UI, mentor через ADPList 1-on-1, неделя 5 в моем 10-week плане — color theory.» Конкретика > общие слова.

### 2.3 Portfolio walkthrough (60 мин)
**Формат:**
- 30-40 мин: ты ведёшь через 2-3 case studies
- 20-30 мин: вопросы

**Что show:**
- Live demo (не скриншоты!)
- Open inspector / DevTools — покажи код inline
- Talk about **trade-offs**, не «я выбрал X»
- Honest о mistakes — «Я начал с Y, не работало, переделал на Z»

**Backend-dev pitfall:** говорить только о коде. **Force себя** на каждом case упомянуть: typography choice (font + scale), color decision (hex + контраст), spacing system (4/8/16). 50/50 split design ↔ code.

### 2.4 Take-home (4-8 часов или 2-5 days work trial)

См. Section 3 ниже.

### 2.5 System design / collab (60 мин)
**Что спросят (DE-specific):**
- Design + code combobox от scratch — keyboard nav, async, accessible
- Design notification system — toast, banner, modal — когда что
- Rebuild Linear's command palette в whiteboard — UX + tech architecture
- Дизайн design tokens system для multi-brand product

**Backend-dev win:** твой systems-mindset идеален здесь. Структурируй через layers: Primitives → Compounds → Patterns → Pages. Это и есть Atomic Design.

### 2.6 Behavioral / culture fit (45 мин)
**Что спросят:**
- Tell me about a conflict с designer / engineer
- Опиши момент когда твой design решение оказалось неправильным
- Как принимаешь критику?
- Почему именно эта компания (повторно)

**Pitfall:** generic «I learn from feedback». Лучше: конкретный пример — «Designer сказал что мои spacing inconsistent. Я считал что 12/16/20, она показала что должно быть 4-base scale. Я переделал, она была права, теперь использую только 4/8/12/16/24/32.»

---

## 3. Take-home strategy для backend-mind

### 3.1 Типичные DE take-home tasks

**От Vercel/Linear/Notion observed (2024-2026):**
- «Build a [combobox / command palette / drawer / modal]» — 4-6 часов
- «Build mini Figma comments feature» — 6-8 часов  
- «Recreate this Vercel UI element и доделай обнаруженный bug» — 4 часа
- «Build settings page с этим Figma file. Document decisions.» — 6 часов
- **Linear work trial:** реальный 2-5 day project на actual codebase

### 3.2 Backend-dev anti-patterns

1. **Over-engineering.** Не нужен Redux store для toast-component. Не нужен monorepo. Не нужен Storybook unless просили. Меньше = сильнее.

2. **Игнорировать design.** Backend-dev пишет код, забывает про spacing/typography. Hiring manager увидит «engineer написал, не designer». Каждые 30 мин — **stop** и review visually.

3. **No README.** Backend привычка — code говорит. **DE — нет.** README обязателен с: design decisions, trade-offs, что бы ты сделал с ещё 8 часов.

4. **Готов в последнюю минуту.** Take-home — показать **process**. Сделай в 70% времени, **2 часа на polish** (animations, micro-interactions, dark mode).

5. **Пропустить mobile.** Если не указано «desktop only» — mobile MUST work.

6. **Lighthouse < 90.** DE — performance matters. Run Lighthouse, fix red.

### 3.3 Take-home winning template

```
take-home/
├── README.md                   ← Decisions + trade-offs (1-2 страницы)
├── DESIGN_DECISIONS.md         ← Why this color, this spacing, this animation
├── package.json                ← Dependencies минимум
├── app/                        ← Next.js 15 + App Router
│   ├── layout.tsx
│   └── page.tsx
├── components/
│   └── [thing].tsx             ← Сам компонент
├── lib/
│   └── utils.ts
└── .github/
    └── workflows/test.yml      ← CI (small but signal)
```

**README sections:**
- ## Decisions (3-5 пунктов: технические + design)
- ## Trade-offs (3 пункта: что я НЕ сделал и почему)
- ## With more time (3-4 пункта: что бы добавил)
- ## How to run (5 строк max)

### 3.4 Time allocation (для 6-hour take-home)

```
Hour 1: Read brief, sketch UI (paper или Figma), API design
Hour 2: Skeleton — layout, structure
Hour 3: Core functionality
Hour 4: Polish — typography, color, spacing
Hour 5: Animations, micro-interactions, edge states (loading, empty, error)
Hour 6: README, mobile check, Lighthouse, deploy to Vercel
```

**Key:** часы 4-5 (polish) — где DE-роль выигрывается. Backend-dev часто пропускает в пользу features. Не делай.

### 3.5 Что добавит wow-factor

- Dark mode (5 минут с CSS variables)
- Keyboard shortcuts (cmd+K и пр.)
- Focus management (focus trap в modal)
- `prefers-reduced-motion` support
- Empty / loading / error states
- One nice animation (но не 10 — оверкилл)
- Deploy URL в README первой строкой

---

## 4. Whiteboard challenge с code-bias

DE может попросить «расскажи как построил бы X». Backend-dev'ы любят прыгать в code/architecture, **сначала нужен design**.

### 4.1 Framework: design-first

**4 step structure для whiteboard DE:**
1. **Clarify** (5 мин) — кто user, что именно problem, какие constraints (mobile? a11y? scale?)
2. **UX flow** (10 мин) — пиши step-by-step user flow, не код
3. **UI structure** (10 мин) — wireframe layers / component hierarchy
4. **Tech approach** (10 мин) — only NOW дай tech architecture

**Backend-dev common mistake:** stage 4 на 1ой минуте. «Я бы использовал WebSockets для real-time, Redis для cache...» — interviewer думает: «он не понял что я designer-роль interview-ю».

### 4.2 Пример: «Дизайн notification system»

**Wrong (backend-mind):**
> «Я бы сделал API endpoint /notifications, WebSocket для push, Redis Pub/Sub, store в Postgres...»

**Right (DE-mind):**
> «Сначала clarify: in-app или push? Real-time или polled? Один user или multi-device sync?
> 
> User flow: notification arrives → user видит badge → click → list → click item → action.
> 
> UI: 4 components — Badge, Dropdown, ListItem, EmptyState. Anatomy каждого: leading icon, title, timestamp, optional CTA.
> 
> Design tokens: notification-color (info/success/warn/error), 4 statuses. Animation: slide-in from top, 200ms ease-out.
> 
> Tech: WebSocket + optimistic local cache; persist в backend через REST. Дай мне Excalidraw — нарисую component tree.»

Дает design + tech, начинает с design.

### 4.3 Frequent whiteboard prompts (real, 2024-2026)

- Дизайн command palette (cmd+K) для productivity tool
- Дизайн notification center
- Дизайн settings page для SaaS
- Дизайн file uploader с drag-and-drop, progress, error
- Redesign vercel.com/dashboard
- Build a date range picker
- Дизайн collaborative cursor (Figma-style)

---

## 5. Защита design decisions через engineering analogies

Backend-dev'у легче **transfer** инженерные концепции в design language. Используй это в защите.

| Design concept | Engineering analogy | Use в защите |
|----------------|---------------------|--------------|
| Design tokens | Config / env vars | «Tokens — single source of truth, как env. Если меняю primary color, все consumer-компоненты автоматом обновляются.» |
| Component variants | Function overloads / generics | «`<Button variant='primary'>` — like generic typed function. Variant = constrained parameter, type-safe.» |
| Atomic Design (atom→molecule→organism) | Composable functions | «Atoms = pure functions. Molecules = composition. Organisms = side-effects. Pure layer первым.» |
| Auto Layout (Figma) | Flexbox/Grid | «Auto Layout = CSS Flexbox в Figma. Same mental model.» |
| Design system governance | API versioning (SemVer) | «Breaking change в DS = major version bump. Renaming token — breaking. Adding optional prop — minor.» |
| Variants как props | TS discriminated unions | «`variant: 'primary' | 'secondary'` — discriminated union. Prevents invalid combinations.» |
| Accessibility | API contract / type safety | «A11y = contract с user. Like typed API — нельзя вызвать без params. Без alt text — invariant нарушен.» |
| Color contrast | Test coverage / linting | «WCAG AA = lint rule на color tokens. CI catches violations.» |
| Motion timing curves | Easing functions / signal processing | «`cubic-bezier(0.4, 0, 0.2, 1)` — smooth ramp, like RC filter. Linear motion = robotic.» |
| Information architecture | Module dependency graph | «IA — DAG of pages. Циклы = navigation traps. Depth > 4 = users lost.» |
| Empty states | Default values / null handling | «Empty state = `null` rendering. Каждое list нужен empty state, как каждый optional нужен default.» |

**Тактика в interview:** при защите design choice сразу bridge engineering term. Designer interviewer оценит мост, engineer interviewer почувствует свой.

---

## 6. Real questions от Vercel / Linear / Stripe (2024-2026)

### 6.1 Vercel DE interview (compiled from Glassdoor + Levels.fyi)

**Hiring manager:**
- «Покажи компонент в твоём портфолио, который у тебя занял дольше всего. Что было challenging?»
- «Как ты думаешь о tradeoff между animation complexity и performance?»
- «Опиши момент когда ты не согласился с designer. Как resolved?»

**Take-home (real example, 2025):**
- Build a settings page для hypothetical CMS. Figma file предоставлен. Use Next.js + Tailwind. Document decisions. ~6 hours.

**Live coding:**
- Implement a `<Tooltip>` from scratch (no library) — keyboard, screen reader, edge positioning, controlled/uncontrolled

**Behavioral:**
- «Расскажи о случае, когда ты оптимизировал что-то на 100ms на frontend. Что измерил, что изменил?»
- «What's your favorite Vercel product feature и почему?»

### 6.2 Linear hiring (from linear.app/now/how-we-hire-at-linear)

**4 stages:**
1. Application review (Talent reads every one)
2. Early conversations (recruiter + hiring manager)
3. Team interviews (3-4 conversations с потенциальными колл-team)
4. **Paid work trial: 2-5 days, real project, daily rate communicated upfront**

**What Linear values (verbatim):**
- **Craft** — «You care about doing work well and have built real depth in your domain.»
- **Judgment** — «reason through tradeoffs, work with incomplete information»
- **Ownership** — «take responsibility for a problem from beginning to end»
- **Clarity** — «explain your thinking simply and directly»

**Work trial format:**
- Real project «that will be implemented»
- Access to relevant internal tools
- After trial: each member submits feedback independently → blind vote → discuss
- **Hiring manager makes final call**

**Backend-dev advantage:** work trial — твой format. Engineering rigor, deliver shippable work, document trade-offs. Designer без code-навыков struggles здесь — ты не.

### 6.3 Stripe DE-style interview

**Process (6 weeks, 2 if referral):**
1. Recruiter screen
2. Hiring manager
3. 4-5 onsite rounds (live coding × 2, system design, behavioral, integration)

**Specifics:**
- **AI use strictly prohibited** during interviews
- No LeetCode — practical, production-style problems
- Live coding в **CoderPad** (shared editor)
- Examples: «Implement a simplified billing system», «Build a rate limiter», «Webhook handler with idempotency»
- For DE-leaning roles: integration round — «Build checkout flow with Stripe API, handle failure modes»

**System design (DE-flavor):**
- «Дизайн service для Stripe Dashboard real-time updates»
- «Design payment confirmation UI, focus on edge states (3D Secure, declined, partial success)»

---

## 7. Compensation negotiation для cross-discipline switcher

### 7.1 Salary bands 2026 (US, total comp)

**Source: Levels.fyi, Glassdoor, paraform.com (Apr 2026 data)**

| Level | Title examples | Total Comp range |
|-------|----------------|------------------|
| **Mid** | DE / UI Engineer mid | $130-180K |
| **Senior** | Senior DE / UX Engineer Sr | $180-260K |
| **Staff** | Staff DE / Principal DE | $260-380K |
| **Manager** | DE Manager / Lead | $250-380K |

**Vercel конкретно (publicly disclosed SF 2025-2026):**
- Senior DE: $196,000-$294,000 base + equity
- Staff DE: extends ~$240K-360K base + equity

**Figma SWE (proxy for DE level):**
- L1: $221K total
- L5: $780K total

**General industry data:**
- Software Design Engineer median: $186K total ($110-153K base + $42-79K additional)
- UI Engineer median: $197K total

### 7.2 Backend-dev's ammunition

10 yrs backend опыт = **leverage**. Argue:

1. **Don't anchor low.** Backend-dev часто думает «я junior в design» → принимает junior pay. **Wrong.** Ты bringing 10 yrs engineering. Anchor at **Senior DE** ($180-260K).

2. **Levels conversion.** Backend Senior @ FAANG ($300-500K) → DE Senior @ Linear/Vercel = **lateral, не downstep**. Equity differs (startup vs FAANG), но base должен быть competitive.

3. **Counter с Vercel public data.** «Vercel Senior DE published range $196-294K. Я target middle of that band.» — данные публичные, hard to argue.

4. **Equity matters.** Vercel/Linear/Stripe — late-stage privates. Equity мог бы быть 30-50% total comp. Negotiate vesting (4 year, 1 year cliff standard), pre-IPO grants.

5. **Sign-on.** First-year sign-on $20-50K стандарт у tech. Argue: «to offset notice period equity loss».

### 7.3 Negotiation script

**After offer:**
> «Thank you for the offer. Based on Vercel's published Senior DE range of $196-294K and my 10 years of engineering experience plus my recent design work на портфолио ([link]), I'm targeting $260K base + equity. The offer at $210K seems below median for the level. Could we revisit?»

**Backend-dev mistake:** accepting first offer because «designer-side weak». Wrong frame. Your backend depth IS the value-add for DE — don't discount.

### 7.4 Non-salary benefits (always negotiate)

- **Figma Pro reimbursement** — стандарт у Vercel/Linear/Notion ($15-25/мес)
- **Equipment budget** — laptop + monitor (~$5K)
- **Conference budget** — Config (Figma), React Conf, Web Animations Conf
- **Books/courses budget** — $1-2K/year
- **WFH stipend** — $500-2000 setup
- **Learning days** — 1 day/quarter learning anything
- **Sabbatical** — 4-6 weeks unpaid after 4 years (Stripe, Linear)

---

## 8. Common mistakes от backend-dev'ов в DE-interview

1. **Не показывать excitement про design** — «I want to do less backend» frame. Better: «I'm excited about visual craft I've under-invested in.»
2. **Только про код в портфолио** — каждый case study нужен design narrative.
3. **Игнорировать design critique skills** — DE должен критиковать UI. Practice: open Mobbin, выбери screen, **критикуй вслух 5 минут.**
4. **Take-home over-engineering** — backend-dev написал auth flow для toast-component task. WTF.
5. **Не используй Figma в интервью** — «Я его не знаю, я предпочитаю код» = red flag. Знай **basics**: Auto Layout, Variables, Components.
6. **Talk down design rigour** — «Дизайн — это ж просто красота». Disqualifying mindset.
7. **Не подготовиться к behavioral** — STAR method works. 5-7 готовых stories.
8. **Низкий counter-offer** — недооцениваешь себя из-за «но я junior в design» frame.
9. **Не задавать вопросов в конце** — minimum 3-5 thoughtful questions готовь.
10. **Скрывать transition** — «У меня 10 yrs design experience» (false). Honest «10 yrs backend, 6 months serious design, here's my work» — stronger.

---

## 9. Вопросы tо ask interviewer (по stage)

### Recruiter
- Какая команда, размер, structure?
- Как процесс с pacing? (avoid surprises)
- Compensation band published? Если нет — диапазон?

### Hiring manager
- Что отличает great DE от good DE на твоей команде?
- На какие проекты я попадаю в первый квартал?
- Кто mentor / how performance evaluated?
- Что ваш team currently struggles with?

### Team members
- Какой типичный день?
- Inter-team дина dynamics — designer ↔ DE ↔ engineer
- Tools / process: что нравится, что бы изменили?
- Что был best/worst project в последние 6 мес?

### Senior leadership (если есть skip-level)
- Roadmap на 12-24 мес?
- Бизнес-приоритеты, как DE связан?
- Layoff / runway concerns? (always at startup)

---

## 10. Pre-interview checklist (1 неделя до)

- [ ] Изучил **product** компании (используй ежедневно 1 неделю)
- [ ] Прочитал blog posts про их design culture (Vercel: design engineering blog, Linear: how-we-hire, Stripe: blog)
- [ ] Подготовил 5-7 STAR stories (conflict, failure, success, learning, leadership, ambiguity, technical)
- [ ] Practice портфолио walkthrough вслух (record себя, listen)
- [ ] Refresh on Figma basics (Auto Layout, Variables, Components, Variants)
- [ ] Refresh on accessibility basics (WCAG 2.1 AA, ARIA, keyboard nav)
- [ ] CSS / Tailwind sharp (positioning, animation, transitions)
- [ ] React 19 / Next.js 15 sharp (RSC, Server Actions, Suspense)
- [ ] 1-2 mock interviews (друг-DE если есть, или [hellointerview.com](https://hellointerview.com))
- [ ] Подготовил 5-7 questions для каждого interviewer
- [ ] Setup для interview: monitor, mic, lighting, backup laptop

---

## 11. Post-interview process

### 11.1 Thank-you note (24h после)
**Template:**
> Subject: Thank you — [Your Name] DE interview
> 
> Hi [name],
> 
> Thanks for the conversation today. I particularly enjoyed [specific moment / topic]. After our discussion about [thing], I [further thought / link to relevant thing in portfolio].
> 
> Looking forward to next steps.
> 
> [Name]

Short, specific reference, no fluff.

### 11.2 If rejected
- Спроси feedback — большинство компаний дадут 2-3 дни feedback если просишь
- Document gaps в personal log
- Не takes personally — DE-роль pipeline narrow, лак-of-fit common

### 11.3 If multiple offers
- Compare total comp 4-year tax-adjusted (NOT first-year)
- Compare team / manager (most predictive of happiness)
- Compare growth — какая роль ставит тебя на Staff/Principal trajectory быстрее?
- Compare stability — runway / profitability

---

## 12. AI-tools в interview (boundaries 2026)

**Clear rules from companies:**
- **Stripe: AI prohibited** during interview rounds
- **Vercel/Linear: typically prohibited** during live, **allowed in take-home unless specified**
- Always ask recruiter explicitly

**Take-home AI use (when allowed):**
- ✅ Use for boilerplate (Next.js setup, Tailwind config)
- ✅ Use for documentation / README polish
- ✅ Use for unit tests scaffold
- ❌ Don't use for core design decisions — interviewer асит «why this choice» в follow-up
- ❌ Don't use for architecture if asked to demonstrate skill
- **Always disclose in README** what was AI-assisted

**Why disclosure:** Stripe/Linear actively penalize undisclosed AI. Trust matters more than perfect code.

---

## 13. Mental model: from backend interview to DE interview

| Backend interview | DE interview |
|-------------------|--------------|
| LeetCode / algorithm | Component build live |
| System design at scale | Design system architecture |
| API design | Component API design |
| Behavioral: shipping at scale | Behavioral: shipping with craft |
| Take-home: backend service | Take-home: UI component / page |
| Bug bashing | Visual / a11y review |
| On-call / SRE | Performance / Lighthouse |
| Code review | Design critique |

**The bridge:** every backend rigor maps to DE rigor. Same standards, different surface.

---

## 14. Further reading

- [Linear — How we hire](https://linear.app/now/how-we-hire-at-linear) — official process detail
- [Linear — Why and how we do work trials](https://linear.app/now/why-and-how-we-do-work-trials-at-linear) — paid trial rationale
- [Vercel — Design Engineering blog](https://vercel.com/blog/design-engineering-at-vercel) — what DEs do
- [Vercel — Design Engineer job posting](https://vercel.com/careers) — current listings
- [Stripe — Interview process guide](https://stripe.com/jobs) — official + Glassdoor compiled
- [Levels.fyi — Vercel salaries](https://www.levels.fyi/companies/vercel/salaries) — comp data
- [Levels.fyi — Figma salaries](https://www.levels.fyi/companies/figma/salaries) — comp data
- [paraform.com — Design Engineer salary breakdown](https://www.paraform.com/blog/what-is-a-design-engineer-s-salary-and-why-you-should-hire-one) — multi-company data
- [Glassdoor — Stripe interview experiences](https://www.glassdoor.com/Interview/Stripe-Interview-Questions-E671932.htm)
- [Hello Interview — DE prep](https://www.hellointerview.com) — paid mock interviews
- [interviewing.io — Stripe questions](https://interviewing.io/stripe-interview-questions)
- [Tech Interview Handbook](https://www.techinterviewhandbook.org) — structured prep
- [Rauno Freiberg — ui.land interview](https://ui.land/interviews/rauno-freiberg) — Vercel DE perspective
- [Paco Coursey — ui.land interview](https://ui.land/interviews/paco-coursey) — Linear DE perspective

---

## Cross-references

- [`portfolio_for_design_engineer.md`](portfolio_for_design_engineer.md) — портфолио, который защищаешь в interview
- [`design_engineer_career_path.md`](design_engineer_career_path.md) — DE career trajectory + comp ladders
- [`interview_prep.md`](interview_prep.md) — общие interview principles (для product designer тоже)
- [`case_study_writing.md`](case_study_writing.md) — case study format которым отбиваешься в portfolio review
- [`seniority_career_path.md`](seniority_career_path.md) — Mid/Senior/Staff progression
- [`../11_practice_workflow/linear_design_culture.md`](../11_practice_workflow/linear_design_culture.md) — Linear-specific (когда создан)
- [`../11_practice_workflow/stripe_design_engineering.md`](../11_practice_workflow/stripe_design_engineering.md) — Stripe-specific (когда создан)

---

## Changelog

- **2026-05-03** — создан. Backend-dev → DE interview specifics: Vercel/Linear/Stripe processes 2026, take-home strategy для backend-mind, whiteboard with code-bias, engineering analogies для design defense, compensation negotiation ($150-300K bands), Linear paid work trial detail, AI disclosure rules.
