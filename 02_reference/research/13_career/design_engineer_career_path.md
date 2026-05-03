# Design Engineer career path (2026)

## TL;DR

Design Engineer (DE) — гибрид designer + engineer, появился ~2018-2020 (Vercel/Linear pioneers), к 2026 — established niche с salary band **$130-380K total comp** (US). Top-tier (Vercel/Linear/Stripe/Notion/Figma) платит **$180-300K+ Senior**, $260-380K Staff. **Vercel Senior DE published range $196-294K base + equity** (SF). Растёт быстрее чем classic UX/Design (5-7% YoY hiring growth, по [paraform.com](https://www.paraform.com/blog/what-is-a-design-engineer-s-salary-and-why-you-should-hire-one)). Career ladder: IC1 → IC2 → Senior → Staff → Principal (mirrors SWE). DE vs Senior Designer: DE codes & ships, Designer specs & specs. DE vs Staff Engineer: DE owns surface, SE owns systems. **Top DE'и пишут open-source** (Sonner, Vaul, Radix), strong personal brand, attention к detail граничащее с одержимостью. Цитата Rauno Freiberg: *«Build, build, build.»* Backend-dev (10 yrs) с фокусом transitioning имеет реалистичную траекторию: 10 weeks foundation + 6-12 months entry-level DE → Senior DE через 18-24 мес. Add-on план в section 12.

---

## 1. Что такое Design Engineer (definition 2026)

Design Engineer = инженер, который берёт design-задачу от concept до production code, **владея обеими сторонами стола**.

**Vercel определение** ([vercel.com/blog/design-engineering-at-vercel](https://vercel.com/blog/design-engineering-at-vercel)):

> «Design Engineers deeply understand a problem, then design, build, and ship a solution autonomously.»

**Не путать с:**
- **UI Engineer** — больше код, меньше design ownership
- **UX Engineer** — synonym, чаще используется в Google/Meta
- **Frontend Engineer** — implements designs given to them
- **Product Designer** — designs, hands off code
- **Design Technologist** — Adobe-flavor, креативный код / generative

**Spectrum 2026:**

```
Pure Design ←─────────────────────────────────────→ Pure Engineering
              ↑                ↑              ↑
              │                │              │
       Product Designer     DE / UX Eng   FE Engineer
       (Figma, specs)     (Both, ships)  (React, FE infra)
```

DE сидит в середине. Может swing ближе к design (Linear's brand DE) или ближе к engineering (Vercel's marketing DE).

---

## 2. Откуда роль появилась

**Хронология:**

- **2014-2017** — Stripe нанимает «designers who code», термина DE ещё нет. Brian Lovin (тогда @ Facebook payments) — пример.
- **2018-2020** — Vercel зарождается. Guillermo Rauch продвигает «design engineers» как термин. Paco Coursey начинает интерном.
- **2020-2022** — Linear открывает design engineering team. Rauno joins Vercel from Browser Company.
- **2022-2024** — Term mainstream. designengineer.fyi launches. Vercel publishes [Design Engineering at Vercel](https://vercel.com/blog/design-engineering-at-vercel).
- **2024-2026** — DE роль на каждом серьёзном product-startup. Salary bands published.

**Why now:**
- React + design systems зрелые
- Figma + Vercel toolchain seamless (2024+ Code Connect MCP)
- AI tools отнимают bottom 30% дизайнеров и engineer'ов → premium на людях, кто **shipping**

---

## 3. Salary bands 2026 (детально)

### 3.1 Industry bands (US, total comp = base + equity + bonus)

| Level | Years exp | Total Comp | Base | Notes |
|-------|-----------|------------|------|-------|
| **IC1 / Junior DE** | 0-2 | $110-160K | $90-130K | Редко hire'ят juniors напрямую |
| **IC2 / Mid DE** | 2-5 | $130-200K | $110-160K | Standard DE entry |
| **Senior DE** | 5-9 | $180-280K | $150-220K | Most DE roles target this |
| **Staff DE** | 9+ | $260-380K | $200-280K | Rauno Freiberg level |
| **Principal DE** | 12+ | $350-500K+ | $250-350K | Rare, ~5-10 in industry |
| **DE Manager** | varies | $250-400K | $180-280K | Limited, since DE teams small (3-7) |

**Source:** Levels.fyi 2026, paraform.com Apr 2026 data, Vercel public ranges, Glassdoor crowdsource.

### 3.2 По компаниям (где доступны public ranges)

| Company | Senior DE band | Staff DE band | Источник |
|---------|----------------|---------------|----------|
| **Vercel (SF)** | $196-294K base | est $240-360K base | [vercel.com/careers](https://vercel.com/careers) public 2025-2026 |
| **Vercel (Berlin/UK)** | est €130-200K | est €170-260K | localized |
| **Linear** | est $180-280K total | est $260-380K total | Levels.fyi crowdsource |
| **Stripe** | $200-320K total | $300-450K total | Glassdoor + Levels.fyi |
| **Figma** (SWE proxy) | L4 ~$370K total | L5 ~$520K total | Levels.fyi: $221K (L1) - $780K (L5) |
| **Notion** | $220-320K total | $300-420K total | Levels.fyi |
| **Anthropic** | $300-400K total | $400-550K total | Levels.fyi |
| **Raycast** | $180-260K total | est $250-340K total | self-published founder tweets |

**Geographic adjustments (от SF base):**
- NYC: 1.0x (parity)
- Seattle/Austin: 0.85-0.90x
- Remote US: 0.85-1.0x (varies by company)
- Berlin/Amsterdam: 0.55-0.70x (in EUR)
- London: 0.60-0.75x (in GBP)
- Asia (Singapore/Tokyo): 0.65-0.85x

### 3.3 Equity component

Late-stage privates (Vercel, Linear, Stripe, Notion, Figma) — equity 30-50% total comp. Critical to model:

- **Vesting:** 4 years, 1-year cliff standard
- **Strike price:** 409A valuation at grant
- **Liquidity:** secondary markets если pre-IPO (tender offers)
- **Refreshes:** annual after year 2 (varies by company)

**Backend-dev pitfall:** недооценка equity. $250K base + $50K equity ≠ $300K cash. Equity может быть 0 (acquisition exit), может 2-3x (IPO).

---

## 4. DE vs Senior Designer vs Staff Engineer (comparison)

| Aspect | DE (Senior) | Senior Designer (Product) | Staff Engineer |
|--------|-------------|---------------------------|----------------|
| **Output** | Production code + visual decisions | Figma files + specs + decisions | Architecture + code + reviews |
| **Tools daily** | VSCode + Figma + Browser DevTools | Figma + browser + Linear | VSCode + terminal + diagrams |
| **Owns** | Surface UI shipping | UI/UX decisions | Systems / infra / cross-team |
| **Reviews** | Other DE's PR + design files | Other designer's Figma | Other engineers' RFCs / PRs |
| **Meetings %** | 20-30% | 30-50% | 30-50% |
| **Code %** | 60-70% | 0-10% | 50-60% |
| **Design %** | 30-40% | 70-80% | 0-10% |
| **Stakeholders** | PM + designer + engineering | PM + research + business | TPM + leadership + cross-team |
| **Salary band** | $180-280K | $160-260K | $250-400K |
| **Career ceiling** | Staff/Principal DE | Director / VP Design | Distinguished Engineer |
| **Best for** | Craft + autonomy lovers | Strategy + research lovers | System design + scale lovers |

**Pivot moments:**
- DE → Designer: rare (going «back»). Happens if person hates code.
- DE → SWE: common after 5-7 years. DE skills generalize to FE leadership.
- SE → DE: rare unless person obsessed с UI. DE pay sometimes lower.
- Designer → DE: requires 6-18 months learning code seriously.
- **Backend SE → DE: твой кейс.** Requires 6-12 months learning design seriously.

---

## 5. Growth trajectory (10-year view)

### 5.1 Typical DE career arc

**Year 1-2 (Mid DE):**
- Ship features end-to-end
- Implement designs given by Senior DE / designer
- Own 1-2 components in DS
- Start contributing to design files (small tweaks)
- Salary: $130-200K

**Year 3-5 (Senior DE):**
- Lead 1-2 medium features fully (concept to ship)
- Own component library / DS area
- Mentor Mid DE
- Speak at internal demos
- Optional: blog / conference talk
- Salary: $180-280K

**Year 6-9 (Staff DE):**
- Set direction для DE team
- Define DS architecture / strategy
- Cross-team tech / design leadership
- Public profile (open-source maintainer, conference regular)
- Хire other DEs
- Salary: $260-380K

**Year 10+ (Principal DE):**
- Industry-recognized name
- Drive multi-product initiatives
- Author / maintain widely-used OSS libraries
- Optional: pivot to founder, VP Design, CTO
- Salary: $350-500K+

### 5.2 Backend-dev (10 yrs) accelerated path

10 yrs backend = **NOT junior**. Compressed timeline if executed правильно:

| Phase | Duration | Goal | Salary target |
|-------|----------|------|---------------|
| **Foundation** | Now (10-week plan) | Theory + Figma + 3-5 case studies | (transition prep) |
| **Apply** | Months 3-6 | First DE role offer | Mid DE: $130-180K |
| **Year 1 in role** | Months 7-18 | Establish craft, ship 5+ features | Senior DE promo: $180-260K |
| **Year 2-3** | Months 19-42 | OSS contribution, blog presence, lead 1-2 large initiatives | Staff DE: $260-380K |
| **Year 4-6** | Months 43-72 | Industry profile, hire / mentor team | Principal DE / lateral to Director |

**Realistic:** 4-6 лет до Staff если sustained execution. **Key accelerators:** open-source library с traction (1k+ stars), conference talk на React/UX Conf, виральный technical post.

---

## 6. What makes top-tier DE (от reference-people)

### 6.1 Rauno Freiberg (Vercel Staff DE)

[ui.land/interviews/rauno-freiberg](https://ui.land/interviews/rauno-freiberg)

**Цитаты:**
- *«Relentlessly devoted to fine, detailed polish»*
- *«A lot of the details come to life through actual implementation and consideration of nuances»*
- *«Build, build, build»*
- *«We provide the Design team with Engineering firepower to lead and ship our own projects end-to-end»*
- *«We support teams by dipping in and out of projects that have high-impact design polish to be implemented»*

**Path:** Estonia → adjusted random code on CodePen 2016 → full-stack → frontend → Browser Company (Arc) → Vercel Staff.

**Lesson:** **immersive learning через building**, not courses. Started as engineer, gradually rebuilt design confidence.

### 6.2 Paco Coursey (Linear DE, ex-Vercel)

[paco.me](https://paco.me) + [ui.land/interviews/paco-coursey](https://ui.land/interviews/paco-coursey)

**Цитаты:**
- *«I learned everything I know at Vercel»* — pivotal company
- *«Design is ideas, waiting for Code to bring it to life»* — philosophy
- *«What we call a delightful user experience is just delivering a faster path to user goals»*
- *«Every single interface has infinite opportunity for polish and delight»*
- *«You'll never understand the challenges, tricks, and edge-cases of a note-taking app until you build a note-taking app»*

**Path:** Intern @ Vercel → full-time → Linear web team (3-person team curating brand + site).

**Lesson:** **interns / early stage** в right company foundational. Build the thing to understand it.

### 6.3 Emil Kowalski (Linear DE, ex-Vercel)

[emilkowal.ski](https://emilkowal.ski) + [github.com/emilkowalski](https://github.com/emilkowalski)

**Маркеры:**
- Built **Sonner** (12k+ stars React toast lib) и **Vaul** (drawer lib) — used by Vercel, Linear, Notion
- Authored **Animations on the Web** course — productized teaching
- 14+ technical blog posts
- GitHub Sponsors + course revenue

**Lesson:** **own products + writing = personal brand** = leverage. Emil's salary likely irrelevant — он independent через courses.

### 6.4 Brian Lovin (Notion Staff Designer, ex-GitHub)

[brianlovin.com](https://brianlovin.com)

**Маркеры:**
- 4 years GitHub Mobile design lead
- Co-founded Campsite (acquired)
- Spectrum founder (acquired by GitHub)
- Currently AI products @ Notion

**Lesson:** **founder track** for top DE'и. Build → exit → join interesting company. Optionality compound.

### 6.5 Common patterns across all 4

1. **Open-source maintainer** (Sonner, Vaul, briOS, devouringdetails)
2. **Public writing / interviews** (ui.land, podcasts, conf talks)
3. **Personal site as portfolio** (Next.js + Vercel, all 4)
4. **Joined right company early** (Vercel/Linear/GitHub before they were huge)
5. **«Craft» as identity** — все говорят про polish, details, nuances
6. **Build > talk** — все 4 ship more than they tweet

**Replication strategy для backend-dev:**
- Build 1 OSS UI library в твоей нише (е.g. backend-dev tool UI components)
- Write 10+ technical posts на bridging design ↔ engineering
- Get into Vercel/Linear/Stripe/Anthropic via right entry-level role
- Pin own site as central artifact

---

## 7. DE team structures (как организованы)

### 7.1 Vercel DE team

[Source: Vercel blog](https://vercel.com/blog/design-engineering-at-vercel)

- ~10-15 DE'ов (across product / marketing / brand)
- Reports to **Director of Design Engineering**
- Sits within Design org (not Engineering)
- Three workflows: design collab / product team integration / independent ownership
- Skills mixed: React experts + GLSL shader writers + 3D / Three.js + video editing

### 7.2 Linear DE team

- 3-person web team (Paco Coursey + 2)
- Owns: linear.app site, brand, docs, CMS
- Sits within Design / Brand
- Smaller scope, deeper polish

### 7.3 Stripe DE pattern

- Embedded в product teams
- No formal «DE team» — closer to UI Engineer / Frontend Engineer naming
- Significant overlap с Stripe Press (publishing) + Stripe Sites (marketing)

### 7.4 Implications for backend-dev

- Vercel/Linear-style: **standalone DE team**, can apply directly «as DE»
- Stripe/Notion-style: **embedded в product**, often listed as «Product Engineer» or «UI Engineer» — same job, different title
- Search broadly: «design engineer», «UX engineer», «UI engineer», «product engineer» — all may be DE roles

---

## 8. Hot companies для DE 2026 (where to apply)

**Tier S (premium, high-bar, top pay):**
- **Vercel** — flagship DE org, $196-294K Senior published
- **Linear** — paid work trial, craft-focused, ~$200-280K Senior
- **Stripe** — embedded, $200-320K Senior, no LeetCode
- **Notion** — $220-320K Senior, AI products focus
- **Figma** — $250-400K Senior estimated, tools company
- **Anthropic** — $300-400K Senior, fastest-growing AI lab

**Tier A (strong DE org, slightly less prestige):**
- **Raycast** — small, polished, Mac-flavored
- **Arc Browser / Browser Company** — DE pioneers
- **Pulley / Cron** — calendar pioneers
- **Loom** — async video, design-heavy
- **Replit** — developer tools
- **PostHog** — open-source analytics

**Tier B (DE roles available, less prestige but valid):**
- **GitHub** — Brian Lovin's home, established
- **Shopify** — large but DE pockets
- **Cloudflare** — backend-friendly culture, design quality varies
- **Datadog** — dashboards = DE-rich
- **Discord** — chat product, frontend-heavy

**Tier C (brand-safe but slower):**
- **Google / Meta** — UX Engineer roles (=DE rebranded)
- **Apple** — design culture but conservative
- **Microsoft** — Stephanie Stimac territory, Azure portal

**For backend-dev → DE first job:** Tier B / Tier A могут быть easier entry. Tier S after 2-3 years DE experience.

---

## 9. Skills matrix (что владеть на каждом уровне)

| Skill | Mid | Senior | Staff |
|-------|-----|--------|-------|
| **Design** |
| Figma (Auto Layout, Variables, Components) | ✓ | ✓ | ✓ |
| Color theory + WCAG contrast | ✓ | ✓ | ✓ |
| Typography (modular scale, font pairing) | ~ | ✓ | ✓ |
| Animation timing curves (cubic-bezier) | ~ | ✓ | ✓ |
| Information architecture | — | ~ | ✓ |
| Design system architecture | — | ✓ | ✓ |
| Brand sensibility | — | ~ | ✓ |
| **Code** |
| React 19 / Next.js 15 | ✓ | ✓ | ✓ |
| TypeScript strict | ✓ | ✓ | ✓ |
| Tailwind 4 / CSS variables | ✓ | ✓ | ✓ |
| Framer Motion / Motion API | ✓ | ✓ | ✓ |
| Radix UI primitives | ✓ | ✓ | ✓ |
| Build / publish npm package | — | ✓ | ✓ |
| Performance budget / Lighthouse 95+ | ~ | ✓ | ✓ |
| Server Components / Server Actions | ~ | ✓ | ✓ |
| WebGL / Canvas / SVG animation | — | ~ | ✓ |
| **System** |
| Component API design | ~ | ✓ | ✓ |
| Design tokens architecture | — | ✓ | ✓ |
| Accessibility audit (axe, screen reader) | ~ | ✓ | ✓ |
| Cross-browser testing | ~ | ✓ | ✓ |
| Multi-brand DS patterns | — | ~ | ✓ |
| **Soft** |
| Design critique giving | ~ | ✓ | ✓ |
| Mentoring junior DE | — | ~ | ✓ |
| Cross-team communication | ~ | ✓ | ✓ |
| Public writing / talks | — | ~ | ✓ |
| Hiring panel participation | — | ~ | ✓ |
| **AI / 2026 add-ons** |
| Cursor / Claude Code daily | ✓ | ✓ | ✓ |
| Figma AI / Make for ideation | ~ | ✓ | ✓ |
| Code Connect (Figma ↔ code) | — | ~ | ✓ |
| Prompt engineering for UI | — | ~ | ✓ |

Legend: ✓ obligatory | ~ desirable | — not expected

---

## 10. Day-in-the-life (Senior DE @ Vercel)

**Compiled from public posts + Vercel blog:**

```
07:30  Wake, coffee
08:00  Async catch-up (Slack, Linear), no meetings
09:00  Deep work block #1 (2h)
       — Implementing settings page from Figma file
       — Iterate on micro-interactions in browser
       — Push to PR draft
11:00  Design critique meeting (45 min)
       — Review junior DE's component PR
       — Provide feedback in Linear comments
12:00  Lunch
13:00  Pair with designer on new feature exploration (90 min)
       — Sketch in Figma, prototype в Codepen
       — Decide on approach
14:30  Deep work block #2 (2h)
       — Polish animation curves
       — Run Lighthouse, optimize CLS
       — Commit
16:30  Sync with PM (30 min) — feature timing
17:00  Async wrap-up — review 2 PRs, comment on RFC
18:00  Done
```

**Notable:**
- ~70% deep work / making, 30% meetings (less than designer / engineer typical)
- 2-3 short syncs / day max
- No formal standup (Linear / Vercel anti-standup culture)
- Always shipping что-то — week without merge — flag

---

## 11. Red flags (toxic DE roles — avoid)

1. **«DE = pixel-pusher»** — company expects DE to implement, not contribute design. Senior designer dictates every detail. Frustrating; you're a body, not a craftsperson.

2. **No design partner** — DE solo с PM, no designer to spar. Quality erodes; lonely.

3. **Engineering reports** — DE under Engineering Director, not Design. Performance based on velocity, not craft. Race to bottom.

4. **No DS / DS in spec only** — every component built ad-hoc. No tokens. Drift compound.

5. **«Move fast, polish later»** culture — polish never happens. DE'и ship and move on; tech debt graveyard.

6. **Dribbble-driven leadership** — CEO / lead designer обsessed с visual trends, ignores systems thinking. You ship 5 redesigns / year, no consolidation.

7. **No public-facing surface** — DE only on internal tools. Hard to portfolio externally; recruiter signal weak.

8. **Compensation < $130K Senior in US** — undervalued. Walk away.

9. **«We need a designer who codes»** posting — likely paying designer rate ($120-180K) for engineer work. Negotiate up или skip.

10. **No equity refreshes** — initial grant only. Year 5 you're underwater. Negotiate refreshes от start.

---

## 12. 10-week add-on plan для backend-dev (после core 10-week design plan)

Assumes ты completed основной 10-week design foundation план (см. `01_plan/LEARNING_PATH.md`).

### Weeks 1-2: GitHub presence DE-ready
- [ ] Pin'ned repos overhaul (Section 8 в [`portfolio_for_design_engineer.md`](portfolio_for_design_engineer.md))
- [ ] README.md для main portfolio repo (screenshot + stack badges)
- [ ] Contribute 1 PR в Radix UI / shadcn / Sonner / Vaul (even typo fix)
- [ ] Audit existing backend repos: archive, не-relevant ones (privately)

### Weeks 3-4: Build 1 OSS UI component
- [ ] Choose niche (что combination backend знание + UI nice-to-have)
  - Examples: log-stream viewer, latency chart, rate-limit visualizer, JSON tree viewer, SQL formatter с syntax highlighting
- [ ] Build с TypeScript + Tailwind + Radix primitives
- [ ] Publish to npm, public GitHub
- [ ] Write README с usage, props, demo URL
- [ ] Submit to [Awesome React Components](https://github.com/brillout/awesome-react-components), tweet announcement

### Weeks 5-6: Personal site (DE-grade)
- [ ] Next.js 15 + Tailwind + Vercel deploy
- [ ] About page с transition story (10 yrs backend → DE)
- [ ] 3-4 case studies live (см. portfolio_for_design_engineer.md Section 5)
- [ ] Lighthouse 95+ across all pages
- [ ] OG images, sitemap, RSS
- [ ] Custom domain

### Weeks 7-8: Writing + community
- [ ] Write 2-3 technical posts на bridging backend/design
  - «How I built [your component]»
  - «Design tokens explained for backend engineers»
  - «Performance budget thinking from a backend perspective»
- [ ] Submit posts to Hacker News, dev.to, Twitter/X
- [ ] Submit profile to [designengineer.fyi](https://designengineer.fyi), [Read.cv](https://read.cv) (cross-link)
- [ ] Join 1-2 Discord communities (Vercel, Linear public)
- [ ] DM 5 DE'и в industry (informational, not job ask)

### Weeks 9-10: Apply + prep
- [ ] Identify 10 target companies (Section 8 above)
- [ ] Apply через cold + warm channels (warm always better)
- [ ] Refresh interview prep (см. [`interview_for_backend_to_designer.md`](interview_for_backend_to_designer.md))
- [ ] Mock interview 2-3 раза с DE-friend or [hellointerview.com](https://hellointerview.com)
- [ ] Setup Calendly для recruiter calls
- [ ] LinkedIn polish: «Backend Engineer → Design Engineer in transition» в headline (clear signal)

**Outcome target:** 3-5 interviews initiated by week 12. First offer by month 5-6.

---

## 13. Exit options (после 3-5 yrs DE)

DE — versatile foundation. After 3-5 years possible exits:

1. **Staff/Principal DE** — sticky, $350-500K trajectory
2. **Engineering Manager / DE Manager** — if love mentoring
3. **Founder** — DE skills perfect для shipping MVP solo (Brian Lovin pattern)
4. **VP Design** — rare, but DE с strategy chops can swing
5. **Frontend Architect** — pure code track at large org
6. **Consultant / Freelancer** — DE rates $150-300/hr feasible
7. **Solopreneur / Maker** — Emil Kowalski pattern: courses, OSS, sponsors
8. **Designer-investor / scout** — angel investing с design eye

Backend-dev → DE → Founder особенно effective: full-stack capability + product taste + ship velocity = startup power.

---

## 14. AI impact на DE-роль (2026 outlook)

**Threat-side:**
- Mid-tier DE work (CRUD UI, basic component implementation) — AI accelerates 5-10x
- Designers without code skills displaced first
- Junior DE (0-2 yrs) hiring slowing — AI fills gap

**Opportunity-side:**
- **Senior+ DE'и** — AI multiplier для top tier. Rauno + Cursor = 3x output.
- **Craft becomes premium** — anyone can ship «working»; few can ship «polished». DE owns polish.
- **AI tooling DE** — building products which are AI tools (Claude, Anthropic, Cursor, Vercel v0) — fastest-growing employer segment.
- **Hybrid roles** — DE × ML, DE × Agent design, DE × Voice — all opening.

**Backend-dev advantage в AI era:**
- Already use Claude Code daily (per profile)
- Can build AI tools, not just consume — leverage
- Systems thinking + AI proficiency = rare combo

**Recommendation:** target Anthropic / Vercel / Cursor / Notion AI features team. Where DE × AI overlap most lucrative.

---

## 15. Bottom-line decision matrix (DE for you?)

**Choose DE path if:**
- ✓ You enjoy both code AND visual decisions (≥6/10 enjoyment в обоих)
- ✓ You ship more than you talk (proof: GitHub commit history)
- ✓ You're impatient с long design cycles, want to make
- ✓ You can sustain attention к detail (not bored by 2-hour pixel polish)
- ✓ You want $180-380K within 5 years
- ✓ Comfortable being «jack of two trades» — neither pure designer nor pure engineer

**Skip DE path if:**
- ✗ You want pure design strategy (UX research, IA) — go Product Designer
- ✗ You want max compensation — Staff SWE @ FAANG > Staff DE typically
- ✗ You want to scale to large team (50+ reports) — DE management ceilings small
- ✗ You hate visual perfectionism — DE-culture exhausting
- ✗ You want predictable career structure — DE relatively new, ladders informal

For backend-dev (10 yrs) profile per CLAUDE.md: **fits well**. Systems thinking + already shipping → DE leverage высокий. Recommendation: pursue.

---

## 16. Further reading

### People (interviews, blogs)
- [Rauno Freiberg — ui.land interview](https://ui.land/interviews/rauno-freiberg)
- [Rauno Freiberg — Workspaces interview](https://www.workspaces.xyz/p/202-rauno-freiberg)
- [Paco Coursey — ui.land interview](https://ui.land/interviews/paco-coursey)
- [Emil Kowalski — emilkowal.ski](https://emilkowal.ski)
- [Brian Lovin — brianlovin.com](https://brianlovin.com) + [GitHub](https://github.com/brianlovin)
- [Lee Robinson — leerob.io](https://leerob.io) — VP Vercel

### Salary / data
- [Levels.fyi — Vercel](https://www.levels.fyi/companies/vercel/salaries)
- [Levels.fyi — Figma](https://www.levels.fyi/companies/figma/salaries)
- [Levels.fyi — Stripe](https://www.levels.fyi/companies/stripe)
- [paraform.com — Design Engineer salary](https://www.paraform.com/blog/what-is-a-design-engineer-s-salary-and-why-you-should-hire-one)
- [Glassdoor — Vercel salaries](https://www.glassdoor.com/Salary/Vercel-Salaries-E6510369.htm)

### Companies
- [Vercel — Design Engineering blog](https://vercel.com/blog/design-engineering-at-vercel)
- [Vercel — careers](https://vercel.com/careers)
- [Linear — How we hire](https://linear.app/now/how-we-hire-at-linear)
- [Linear — careers](https://linear.app/careers)
- [Stripe — careers](https://stripe.com/jobs)
- [Notion — careers](https://www.notion.so/careers)

### Communities / resources
- [designengineer.fyi](https://designengineer.fyi) — curated DE resource hub
- [Devouring Details](https://devouringdetails.com) — Rauno's UI essays
- [Read.cv](https://read.cv) — designer community / portfolios
- [Frontend Frontiers Discord](https://discord.gg/frontend) — DE-friendly chat
- [progression.fyi](https://progression.fyi) — open-source career ladders

### Books / courses
- *Refactoring UI* — Adam Wathan & Steve Schoger (DE bible)
- *Design Engineer Handbook* — community-maintained (varies)
- [Animations on the Web — Emil Kowalski](https://animations.dev) — paid course
- [Total TypeScript — Matt Pocock](https://www.totaltypescript.com) — TS depth
- [CSS for JavaScript Developers — Josh Comeau](https://css-for-js.dev) — CSS depth

---

## Cross-references

- [`portfolio_for_design_engineer.md`](portfolio_for_design_engineer.md) — DE портфолио specifics
- [`interview_for_backend_to_designer.md`](interview_for_backend_to_designer.md) — interview process detail
- [`seniority_career_path.md`](seniority_career_path.md) — общий career framework для product designer (DE — variant)
- [`portfolio_structure.md`](portfolio_structure.md) — общая портфолио теория
- [`case_study_writing.md`](case_study_writing.md) — case study format
- [`../11_practice_workflow/linear_design_culture.md`](../11_practice_workflow/linear_design_culture.md) — Linear culture deep-dive (когда создан)
- [`../11_practice_workflow/stripe_design_engineering.md`](../11_practice_workflow/stripe_design_engineering.md) — Stripe DE practices (когда создан)
- [`../01_foundation/design_engineer_mental_model.md`](../01_foundation/design_engineer_mental_model.md) — DE mental model (когда создан)

---

## Changelog

- **2026-05-03** — создан. DE как роль 2026: definition, history, salary bands ($130-380K total comp по уровням), Vercel/Linear/Stripe/Figma/Notion/Anthropic comp tables, DE vs Designer vs SE comparison, growth trajectory IC1→Principal, what makes top-tier (Rauno/Paco/Emil/Brian quotes), team structures, hot companies tier list, skills matrix, day-in-life, AI impact, 10-week add-on план для backend-dev'а transitioning.
