# 04 — Design Engineer: convergence дизайна и кода (роль будущего, и почему backend-dev уже на полпути)

## TL;DR

**Design Engineer (DE)** — гибридная роль 2024-2026, сформированная Vercel (Rauno Freiberg), Linear, Stripe, Figma. Один человек делает дизайн **и** production-code (React/Tailwind/shadcn/Framer Motion). В 2026 эта роль во многих продуктовых командах **оплачивается выше** pure designer'а (US: senior DE $220–350k vs senior product designer $180–260k). Для backend-dev'а это **самый короткий путь в дизайн**: ты уже умеешь читать код, разбираться с типами, работать с git. Тебе нужно докрутить Figma (для thinking), визуальный craft и motion. Portfolio DE — это **production code на public URL**, не Figma mockups. Книги/блоги: rauno.me, Linear engineering blog, Vercel blog, Brian Lovin, Emil Kowalski (Sonner author).

---

## 1. Что такое Design Engineer — definition

DE — не «designer, который умеет немного код», и не «frontend, который умеет дизайн». Это **отдельная роль** с собственным остеоскелетом:

- **Думает** дизайнерски: composition, typography, spacing, motion, accessibility, IA, user flow.
- **Реализует** инженерно: React/Vue/Svelte, Tailwind/CSS, animation, performance.
- **Доставляет** в production: PR'ы, code review, deploy.
- **Связывает** дизайн-систему и codebase as one truth.

Это роль для **highly-visible surfaces**: marketing pages, public dashboards, onboarding, components, motion-heavy interactions. Не для admin CRUD-форм.

### 1.1. Кто популяризировал

- **Rauno Freiberg** (Vercel, ex-Linear) — главный «лицо» роли в публичном пространстве. Блог [rauno.me](https://rauno.me/), conf talks. Знаменит micro-interactions, taste, motion.
- **Brian Lovin** (ex-GitHub, Campsite) — публичный пример full-stack designer/engineer. Блог [brianlovin.com](https://brianlovin.com/).
- **Linear** — самая известная компания, где DE — core role. Linear Engineering Blog.
- **Stripe** — DE у Stripe собирают marketing pages, docs, payment UI, sometimes core product.
- **Vercel** — практически все public surfaces (vercel.com, v0, next-site templates) сделаны DE.
- **Emil Kowalski** (Sonner toast library author, ex-Vercel) — DE с фокусом на API design open-source компонентов.
- **Figma** (designers, которые пишут plugins/MCP integrations).

### 1.2. Чем DE отличается от смежных ролей

| Роль | Делает дизайн | Пишет prod-код | Делает finalprodукт | Думает архитектуру backend |
|---|---|---|---|---|
| Product Designer | ✓ | — | работает с FE | — |
| Frontend Engineer | — (имплементит) | ✓ | ✓ | ~ |
| Design Engineer | ✓ | ✓ (frontend, не backend) | ✓ | — |
| Full-stack Engineer | ~ | ✓ (FE + BE) | ✓ | ✓ |
| Tech Lead | ~ | ~ | — (направляет) | ✓ |

См. [`../01_foundation/01_what_is_uxui_designer.md`](../01_foundation/01_what_is_uxui_designer.md) для базовой матрицы ролей.

### 1.3. Что DE НЕ делает

- Backend (API, DB, infra) — это full-stack/BE engineer.
- Discovery research (interviews, JTBD) — обычно Product Designer / UXR.
- Strategy (что строить дальше) — PM / Product / Lead.
- Brand identity (logo, brand systems) — brand designer.

DE плотен в **execution от concept до production page**. Если задача шире (research → strategy → design → code → measure) — это команда, не один DE.

---

## 2. Convergence дизайна и кода: почему сейчас

Раньше дизайн и код были разделены физически:
- Photoshop → PNG → Photoshop snake oil → dev пишет в HTML/CSS вручную
- Sketch → Zeplin → dev читает specs → имплементит
- Figma → Inspect → dev копирует hex/spacing → код

Каждый «handoff» — потеря качества и времени.

### 2.1. Что изменилось 2020-2026

1. **Tokenized DS** (Tokens Studio, Style Dictionary) — design tokens единый source of truth для Figma и кода.
2. **Component libraries** (shadcn/ui, Radix, Headless UI) — production-grade компоненты с правильной accessibility, escapehatch для customization.
3. **Tailwind + CSS variables** — спецификация спустилась до уровня utility-классов.
4. **Framer Motion / Motion One** — declarative animation с разумным API.
5. **Code Connect** (Figma 2024) — Figma component ↔ React component linking.
6. **Figma MCP** (open beta март 2026) — IDE читает Variables, Components.
7. **AI-augmented coding** (Claude Code, Cursor) — DE делает в одиночку то, что раньше было 3 ролями.

К 2026 **нет технического барьера** между дизайнером и кодом. Барьер — навыковый и mindset.

### 2.2. Почему DE появился именно в B2B SaaS

- B2B SaaS — visual surface критичен (marketing, demo, docs, public dashboards).
- Маленькие команды (5–20 чел) — не могут позволить «дизайнер делает Figma → handoff → frontend имплементит» — медленно.
- Конкуренция за taste (Linear vs Asana vs Jira) — нужен «design as moat».
- Open-source/devtools (Vercel, Linear, Supabase, Tigris, Resend) — community замечает quality.

В Enterprise / Bank / Government — DE редок, дизайн и код разделены regulatorно и культурно.

---

## 3. Навыки DE (mapping для backend-dev)

Ниже — минимальный технический + дизайнерский стек 2026.

### 3.1. Дизайн (то, что нужно докрутить)

**Figma — для thinking, не для pixel-pushing:**
- Auto Layout как mental model layout.
- Variables → tokens → CSS vars. Понимаешь mapping.
- Components + variants — как «React-компоненты в Figma».
- Dev Mode + Code Connect — handoff с кодом ([figma docs](https://help.figma.com/hc/en-us/articles/360038841892-Designing-with-Auto-Layout)).
- Figma Make — для quick prototyping (но не финал).

См. [`../07_tools_stack/02_figma_mastery.md`](../07_tools_stack/02_figma_mastery.md).

**Visual craft:**
- Typography (vertical rhythm, type scale, OpenType features).
- Color (OKLch, semantic tokens, dark mode).
- Spacing (8px grid + 4px micro).
- Hierarchy (focal point, F/Z-pattern, weight contrast).
- Density vs whitespace trade-off.

См. [`../04_ui_design/`](../04_ui_design/).

**Motion:**
- CSS transitions/animations (timing functions, durations).
- Framer Motion / Motion One для React.
- Spring physics vs easing curves.
- Orchestration (stagger children, layout animations).
- Performance (transform/opacity only, не layout-trigger).

См. [`../07_tools_stack/06_motion_rive_lottie.md`](../07_tools_stack/06_motion_rive_lottie.md).

**A11y:**
- WCAG 2.1 AA минимум, 2.2 предпочтительно.
- Keyboard, focus visible, ARIA, semantic HTML.
- prefers-reduced-motion, prefers-color-scheme.

См. [`../06_accessibility/`](../06_accessibility/).

### 3.2. Код (то, что у backend-dev уже есть, плюс fronend layer)

**JavaScript/TypeScript:**
- ES2020+, async/await, modules, types.
- Backend-dev уже знает 80%, осталось браузерные API (DOM, events, animation).

**React:**
- Hooks (useState, useEffect, useRef, useMemo, custom hooks).
- Composition vs inheritance.
- forwardRef, asChild pattern (Radix).
- Context vs prop drilling.
- Suspense, server components (Next 15+).

**Tailwind CSS:**
- Utility-first mindset.
- CSS variables через @theme (Tailwind 4).
- Plugin system.
- Не «миллион классов» — composable patterns через cn helper.

**shadcn/ui:**
- Не библиотека, а **copy-paste** компонентов в свой repo. Owned, не зависим от npm-обновлений.
- Pattern: Radix primitives + Tailwind styling.
- К 2026 — де-факто стандарт для React UI.
- См. [ui.shadcn.com](https://ui.shadcn.com/).

**Framer Motion:**
- `<motion.div>` как primitive.
- AnimatePresence для exit animations.
- Variants для orchestration.
- Layout animations (auto-magic).

**CSS animations (когда без библиотеки):**
- @keyframes, animation, transition.
- transform, opacity, filter — composited (60fps).
- @starting-style, view transitions API (2026 standard).

**Tools:**
- Vite / Next.js / Astro.
- ESLint, Prettier, TypeScript.
- Storybook / Ladle.
- Vercel / Cloudflare Pages для deploy.

### 3.3. Что НЕ обязательно для DE

- Backend (API, DB, server infra) — full-stack/BE.
- DevOps (k8s, terraform) — SRE/platform.
- Mobile native (Swift, Kotlin) — mobile engineer (исключение: DE для iOS/Android product).
- Game dev / 3D / WebGL — отдельная специализация.

---

## 4. Почему backend-dev → DE самый короткий путь

### 4.1. Что у тебя уже есть

- **Системное мышление**: понимание composition, abstraction, contract.
- **Git, CI/CD, code review**: дизайнеры с нуля учатся 6 месяцев.
- **Type-thinking**: TypeScript/Go/Rust mindset переносится 1:1.
- **Performance intuition**: понимание стоимости операций.
- **Documentation discipline**: README, ADR, comments — дизайнеры часто слабее.
- **Async / remote-first**: PR-driven workflow.

### 4.2. Что нужно докрутить (gap analysis)

| Skill | Где сейчас | Где нужно | Срок (with effort) |
|---|---|---|---|
| Figma fundamentals | 0 | comfortable middle | 4–6 нед |
| Visual taste (typo, color, spacing) | 0 | working DE | 6–12 мес |
| React + Tailwind | 0–60% | comfortable | 4–8 нед |
| shadcn/ui patterns | 0 | comfortable | 2 нед |
| Framer Motion / CSS animations | 0 | working | 4 нед |
| WCAG 2.1 AA | 0–30% | working | 2–3 нед |
| Design system thinking | partial | comfortable middle | 8–12 нед |
| Portfolio (3 case studies) | 0 | shippable | 3–6 мес |

**Итого:** реалистично 9–15 месяцев focused work до first DE-job.

### 4.3. Преимущество перед pure-designer'ом → DE

Pure designer тоже идёт в DE. У него другой gap:
- React + TS + state management — 12+ нед
- Git, PR workflow — 6+ нед
- Performance, debugging — постоянная боль
- DevOps минимум — никогда не делал

У тебя обратное: код уже есть, нужен taste и Figma. **Taste** — не учится за неделю, но за 6 месяцев целенаправленной практики (см. ниже) — реалистично.

---

## 5. Path: backend-dev → DE за 12 месяцев (suggested)

Это **дополнение** к [`../../../01_plan/LEARNING_PATH.md`](../../../01_plan/LEARNING_PATH.md) — focused для DE-трека.

### Месяц 1–2: Visual fundamentals
- 04_ui_design/ (все 6 файлов) + практика (50 редизайнов готовых компонентов).
- 05_design_systems/01–02 (atomic, tokens).
- Reproduce 5 dribbble shots в Figma (1:1).
- Tool stack: Figma Pro $16, Mobbin $25, Claude Pro $20.

### Месяц 3: Figma + React + Tailwind
- 07_tools_stack/02_figma_mastery (deep dive).
- React hooks course (egghead, beta.reactjs.org).
- Tailwind + shadcn/ui — собрать 10 компонентов.
- Push everything в personal GitHub.

### Месяц 4: Design system in code
- Tokens Studio + Style Dictionary — настроить pipeline.
- Собрать собственный mini-DS: 15 компонентов в Storybook.
- Deploy Storybook на Chromatic.
- 06_accessibility/ (все 4 файла) + reproduce a11y-fixes.

### Месяц 5: Motion
- 07_tools_stack/06 — Rive/Lottie/Framer Motion/CSS.
- Reproduce 10 micro-interactions (rauno.me, basemap, awwwards).
- Один прототип с serious motion (page transitions, list reorder, spring physics).

### Месяц 6: Project 1 (small but shippable)
- Choose: SaaS marketing page redesign / open-source tool homepage.
- End-to-end: brief → research → design → code → deploy → write case study.
- Length: 4 weeks.
- Push to GitHub, deploy Vercel, добавь в portfolio.

### Месяц 7–8: AI-pipeline integration
- 08_ai_era/ (все 4 файла, особенно этот и `03_claude_skills_ecosystem`).
- Setup Claude Code + Figma MCP + Skills.
- Project 2 — использовать AI-pipeline на реальной задаче.

### Месяц 9–10: Project 2 (medium)
- Choose: B2B dashboard (full app) или open-source library (с UI и docs).
- Включает: real users (5+ user-interviews), DS, motion, a11y AAA, deployed.
- Длина: 6–8 weeks.

### Месяц 11: Portfolio + applications
- 11_career/ (все 4 файла).
- Portfolio site (read.cv / Bento / custom Next.js).
- 3 case studies в production-quality writeup.
- LinkedIn / X / dribbble updates.
- Apply: Linear, Vercel, Stripe, Figma, Resend, Tigris, smaller startups.

### Месяц 12: Interviewing + offers
- Whiteboard practice (Figma + code, не только Figma).
- Take-homes (DE specific: code + Figma submission).
- Live coding с дизайн-задачей.
- Negotiate (DE often higher than pure designer).

---

## 6. Portfolio DE (key differentiator)

Это **главное** отличие от pure-designer портфолио.

### 6.1. Что должно быть

- **Live URL** к каждому проекту. Не Figma frame, не PNG. **Production page**, на которой можно tab по компонентам, открыть DevTools, увидеть код.
- **GitHub repo** для каждого проекта.
- **Lighthouse score 95+** на каждой странице.
- **Дизайн-decisions documented** в README или Notion.
- **Trade-offs** обсуждены (что выбрал, почему, что не сработало).

### 6.2. Структура case study DE

```
1. Hook: 1 metric outcome (e.g., "Onboarding time -47%, week-1 retention +18%")
2. Live URL + GitHub repo
3. Stack: Next.js 15, Tailwind 4, shadcn, Framer Motion, ...
4. Context: company, audience, scale, role on team
5. Problem
6. Research (если был)
7. Design exploration (3 alternatives, almost-final, final)
8. Code architecture (how DS structured, key components)
9. Motion decisions (timing, choreography)
10. A11y notes (WCAG level, какие fixes по audit)
11. Performance notes (LCP, INP, bundle size)
12. What I'd do differently
```

См. [`../11_career/01_case_study_writing.md`](../11_career/01_case_study_writing.md).

### 6.3. Anti-patterns в DE-портфолио

- Только Figma mockups (no code) — это product designer портфолио.
- Pixel-perfect overlay видео без объяснений.
- «I made this with v0» — нет ownership.
- 20 проектов, все одинаковые SaaS-лендинги.
- Нет ссылки на code.
- Lighthouse 60.

---

## 7. Compensation 2026 (US data)

Источники: [levels.fyi](https://www.levels.fyi/), [pallet.com](https://pallet.com/), [otta.com](https://otta.com/) (актуальный тренд начала 2026).

### 7.1. Senior уровень (US, big tech / well-funded SaaS)

| Роль | Total comp (base + equity) |
|---|---|
| Senior Frontend Engineer | $200–280k |
| Senior Product Designer | $180–260k |
| **Senior Design Engineer** | **$220–350k** |
| Staff Frontend Engineer | $280–400k |
| Staff Design Engineer | $300–450k |

**Why DE pays higher:**
1. Rare combo — мало кандидатов с обоими skills.
2. Direct production output — не нужен handoff loop.
3. Highly-visible surfaces — bug в marketing page виден всему миру.
4. Top companies (Vercel, Linear, Stripe, Figma, Notion) активно нанимают.

### 7.2. Remote / EU / global

- EU senior DE: €90–160k base, equity smaller.
- Remote-first US-based startup нанимающие worldwide: $160–260k.
- Контрактная (1099, freelance): $150–250/hr senior, $200–400/hr staff.

### 7.3. Что снижает

- Pure agency (где DE = «Webflow developer»).
- Enterprise / bank — структура должностей не предусматривает гибрида.
- Junior уровень — DE-junior часто проигрывает specialist'у на старте.

---

## 8. Где DE-роли ищут (companies actively hiring)

### 8.1. Top-tier (highest bar, best comp)
- **Vercel** — many DE on different teams (v0, marketing, docs).
- **Linear** — DE = primary product role.
- **Stripe** — DE для marketing, docs, payment surface.
- **Figma** — designers с code skills для plugins, internal tools.
- **Notion** — small DE team for marketing/docs.
- **Anthropic** — для Claude.com surfaces (DE с AI-product понимаем).

### 8.2. Mid-tier (good comp, faster process)
- **Resend, Tigris, Supabase, Clerk, Cal.com, Bun, Plain, Inngest** — devtools.
- **Plaid, Mercury, Brex, Ramp** — fintech.
- **Notion, Coda, Airtable** — productivity.
- **Pitch, Pyramid, Mode** — data viz / BI.

### 8.3. Где спрос растёт
- AI-startups (Anthropic, OpenAI, Mistral, xAI, Lovable, Bolt) — AI-product surface needs craft.
- Open-source devtools.
- Crypto/web3 (smaller market 2026, но платят).

### 8.4. Где DE редкий
- Enterprise (Oracle, IBM, SAP).
- Banks / insurance.
- Government.
- Old-school agencies (есть design + есть dev, нет hybrid).

---

## 9. Reading list (DE-specific)

### 9.1. Блоги и personal sites

- **[rauno.me](https://rauno.me/)** — Rauno Freiberg, де факто personal blueprint DE.
- **[brianlovin.com](https://brianlovin.com/)** — Brian Lovin (Campsite, GitHub).
- **[emilkowal.ski](https://emilkowal.ski/)** — Emil Kowalski (Sonner, Vaul author, ex-Vercel).
- **[paco.me](https://paco.me/)** — Paco Coursey (Linear/Vercel).
- **[csswizardry.com](https://csswizardry.com/)** — Harry Roberts, performance + craft.
- **[joshwcomeau.com](https://www.joshwcomeau.com/)** — Josh Comeau, animation + CSS.
- **[lea.verou.me](https://lea.verou.me/)** — Lea Verou, advanced CSS + design.

### 9.2. Company engineering blogs

- **[linear.app/blog](https://linear.app/blog)** — Linear, особенно «How we built X» серии.
- **[vercel.com/blog](https://vercel.com/blog)** — Vercel.
- **[stripe.com/blog/engineering](https://stripe.com/blog/engineering)** — Stripe Engineering.
- **[figma.com/blog](https://www.figma.com/blog)** — Figma engineering deep dives.
- **[ueno.co/journal](https://ueno.co/journal)** — Ueno digital studio.

### 9.3. Books

- **«Refactoring UI»** Adam Wathan + Steve Schoger ([refactoringui.com](https://www.refactoringui.com/)) — bridge между designer и dev mindset, бестселлер.
- **«Atomic Design»** Brad Frost ([atomicdesign.bradfrost.com](https://atomicdesign.bradfrost.com/)) — система мышления.
- **«Designing for the Web»** Mark Boulton (free [designingfortheweb.co.uk](http://designingfortheweb.co.uk/)) — visual fundamentals.
- **«CSS for JavaScript Developers»** Josh Comeau (course, $499) — CSS глубоко для dev.
- **«Practical Typography»** Matthew Butterick (free [practicaltypography.com](https://practicaltypography.com/)).
- **«Don't Make Me Think»** Steve Krug — UX classic.

### 9.4. Courses (DE-relevant)

- **Design Engineering Handbook** — practical course от Tim Roes.
- **Frontend Masters** «Design for Developers» series.
- **Refactoring UI course** ($249) — Wathan/Schoger.
- **Josh Comeau «CSS for JS Developers»** ($499).
- **Maven «UX for AI Designers»** — emerging, для AI-product DE.

---

## 10. Anti-patterns

### 10.1. «Я backend-dev, я просто скопирую shadcn и буду DE»

shadcn — starting point. DE — about taste и craft. Без визуальных fundamentals — будешь делать «v0 с modifications», не DE.

### 10.2. Полный отказ от Figma

«Я делаю всё в коде». Figma — для thinking и cross-team comms. Без Figma — сложно работать с PM и дизайнерами.

### 10.3. Ignore performance

DE-страницы должны быть **быстрыми** (LCP <2.5s, INP <200ms, bundle <100kb для landing). Slow site = no taste.

### 10.4. AI-only generation

«v0 + Claude Code = DE». Нет — DE understand, не только promp. Если все твои PR'ы AI-generated без human reasoning — увидят в interview.

### 10.5. Imitation, не synthesis

Скопировать Linear sidebar 1:1 — bad portfolio. Inspire by Linear, but solve **твою** проблему — good portfolio.

### 10.6. Игнор testing

Storybook + visual regression (Chromatic) — стандарт DE. Без них — 1 рефакторинг ломает 10 компонентов.

### 10.7. «Я сразу пойду на Vercel/Linear»

Top-tier DE — высокий bar. Build portfolio через 2 medium proj в smaller startups, потом target top.

### 10.8. Отсутствие public presence

DE community — public. Twitter/X (read.cv, GitHub commits) — recruiters смотрят. Если нулевая presence — теряешь outbound offers.

---

## 11. Checklist: «я готов applying к Senior DE» 2026

- [ ] 3+ shipped projects c live URL и GitHub
- [ ] Каждый Lighthouse 95+
- [ ] WCAG 2.1 AA на всех (verify с axe)
- [ ] Mini design-system в Storybook (10+ components, deployed)
- [ ] Tokenized DS (Tokens Studio + Style Dictionary or similar pipeline)
- [ ] Motion в 1+ project (не trivial)
- [ ] Figma file для 1+ project, демонстрирует Variables, Components
- [ ] Case study writeup для каждого
- [ ] Personal site / portfolio
- [ ] Public presence (X, GitHub, blog)
- [ ] Знание Claude Code / Cursor / AI-pipeline (2026 expectation)
- [ ] Reference checks: 2+ людей, готовых рекомендовать

---

## 12. Real example: typical week of DE in 2026

(Synthesized from rauno/Brian/Emil public сообщений)

```
Monday:
  9:00  Standup (10 min, async written)
  9:30  Deep work — implement new pricing page section
        Figma → code (Claude Code + Figma MCP) → polish
 12:00  Lunch
 13:00  Code review (2 PR от teammates)
 14:00  Design crit (weekly, 60 min)
 15:30  1:1 с manager
 16:30  Polish micro-interaction (spring tuning)
 17:30  Push PR, EOD

Tuesday:
  9:00  Standup
  9:30  Deep work — new feature spike (rough Figma, then prototype в коде)
 12:00  Lunch
 13:00  PM sync (30 min)
 13:30  Continue spike
 16:00  Demo spike to team
 17:00  Document decision в Notion

Wednesday:
  9:00  Standup
  9:30  A11y audit + fixes для new feature (before merge)
 11:00  Storybook updates (3 new stories)
 12:00  Lunch
 13:00  Pair w/ frontend dev на shared component
 15:00  Deep work
 17:00  Push PR

Thursday:
  9:00  Standup
  9:30  QA дрожащий issue from yesterday (motion broken on Safari)
 11:00  Performance audit (Lighthouse drop 92→87, find culprit)
 12:00  Lunch
 13:00  Deep work — design exploration для Q3 feature
 16:00  Crit reviewer для junior'а
 17:00  Push designs to Figma, slack PM

Friday:
  9:00  Standup
  9:30  Doc Friday (rotating focus): write tech spec
 11:00  Polish polish polish
 12:00  Lunch
 13:00  Half-day off / learning (rauno.me, X reading, build something for fun)
```

40 hour week, 50–60% deep work, 25% comms, 15% admin/review. См. [`../09_workflow/01_daily_process.md`](../09_workflow/01_daily_process.md) для общего process.

---

## 13. Further reading

- [Rauno Freiberg essays](https://rauno.me/craft) — the canonical DE manifesto + craft
- [Brian Lovin — Designing in code](https://brianlovin.com/writing/) — practical posts
- [Linear Engineering Blog](https://linear.app/blog) — see DE in action
- [Vercel Blog](https://vercel.com/blog) — DE for dev tools
- [Refactoring UI book](https://www.refactoringui.com/) — Wathan/Schoger
- [Atomic Design book](https://atomicdesign.bradfrost.com/) — Brad Frost
- [shadcn/ui docs](https://ui.shadcn.com/) — main DE component baseline 2026
- [emilkowal.ski blog](https://emilkowal.ski/) — Emil Kowalski (Sonner/Vaul author)
- [Stripe Press / engineering](https://stripe.com/blog/engineering) — DE-quality writeups

---

## Cross-references

- [`01_ai_augmented_workflow.md`](01_ai_augmented_workflow.md) — Design Engineer loop
- [`02_prompt_engineering_for_design.md`](02_prompt_engineering_for_design.md) — промпты для code generation
- [`03_claude_skills_ecosystem.md`](03_claude_skills_ecosystem.md) — Claude Code в DE-пайплайне
- [`../01_foundation/01_what_is_uxui_designer.md`](../01_foundation/01_what_is_uxui_designer.md) — матрица ролей
- [`../05_design_systems/`](../05_design_systems/) — DS как фундамент DE
- [`../06_accessibility/`](../06_accessibility/) — A11y как DE responsibility
- [`../07_tools_stack/02_figma_mastery.md`](../07_tools_stack/02_figma_mastery.md) — Figma для DE
- [`../07_tools_stack/06_motion_rive_lottie.md`](../07_tools_stack/06_motion_rive_lottie.md) — motion stack
- [`../09_workflow/`](../09_workflow/) — DE workflow в команде
- [`../11_career/04_seniority_career_path.md`](../11_career/04_seniority_career_path.md) — DE на seniority ladder

---

## Changelog

- **2026-04-20** — создан. Контекст: DE как established роль 2024-2026 (Vercel, Linear, Stripe, Figma), comp 2026 выше pure designer, AI-pipeline (Claude Code + Figma MCP) делает DE более productive. Структура: definition, convergence, skills, 12-month path для backend-dev, portfolio, comp, anti-patterns.
