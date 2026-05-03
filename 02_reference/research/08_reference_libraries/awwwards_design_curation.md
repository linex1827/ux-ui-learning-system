# Awwwards — глубокое исследование (май 2026)

> Источник: research-агент, 2026-05-03. Snapshot на момент создания.
> Покрывает: историю, evaluation system (4 criteria, 18-jury), award tiers, pricing, когда использовать (marketing/motion vs не product UX).

## TL;DR

**Awwwards** (since 2009, Spain) — глобальная digital design awards platform. **Evaluation system: 18 jury members** voting per submission, **4 criteria** взвешенные: **Design 40% + Usability 30% + Creativity 20% + Content 10%**. 3 jury scores furthest from average — автоматически eliminated (anti-bias). Tiers: Honorable Mention (6.5+), Site of the Day (highest scores), Site of the Month (top 8), Site of the Year (Feb annual). **Pro membership** $6.7/мес billed annually (58% saving), full library access. **Когда использовать:** marketing/landing inspiration, motion/animation benchmark, agency/award benchmark. **Когда НЕ использовать:** product UX (типа SaaS dashboard), mobile app patterns, transactional flows. Awwwards skewed к visually impressive but UX-debatable sites — много motion-heavy, parallax, experimental. Для backend-dev → designer: useful как **visual literacy** training, не как UX-source. Cross-reference с Mobbin / Page Flows для balanced perspective.

---

## 1. Что это

**Awwwards** (`awwwards.com`) — оригинальная digital design awards platform. Founded 2009 в Spain, hosts web design competitions + conferences across EU/US.

**Цель платформы:** «Discover, recognize, and promote talent of web designers, developers, and agencies creating digital experiences».

**Эволюция:**
- **2009-2013** — startup, awards focused mostly on Flash/HTML5 transitions
- **2014-2018** — peak of parallax / scroll-based storytelling era
- **2019-2022** — motion / WebGL / Three.js heavy submissions (Bruno Simon, Lusion-style)
- **2023-2025** — return to product-thinking + accessibility awareness
- **2026** — AI-design tools acceptance (Awwwards has separate AI-tools category), cleaner judging criteria

**Scale 2026:**
- ~365 Site of the Day awards/year
- ~12 Site of the Month/year
- 1 Site of the Year
- 80,000+ submitted sites in catalog (всё time)
- ~100,000+ Pro members

**Сайт:** https://www.awwwards.com/

---

## 2. Scope и data

### 2.1 Что в catalog

```
AWWWARDS CATALOG 2026
├─ Sites of the Day (SOTD) — 365/year, peer-evaluated
├─ Honorable Mentions (HM) — 6.5+ jury score
├─ Sites of the Month (SOTM) — top 8/month
├─ Sites of the Year (SOTY) — annual best
├─ Mobile Sites — separate category (responsive sites + mobile apps)
├─ Cool Sites — non-award curated (jury-curated but no formal award)
└─ Categories:
    ├─ Agency / Portfolio
    ├─ Personal / Designer portfolios
    ├─ Brand / Product / Marketing
    ├─ Editorial / Publishing
    ├─ E-commerce / Fashion
    ├─ Tech / Software / SaaS marketing
    ├─ Music / Entertainment
    ├─ Sports / Gaming
    └─ Innovation / Experimental
```

### 2.2 Evaluation system (детально)

**4 criteria + weights (полный breakdown):**

| Criteria | Weight | Что оценивается |
|----------|--------|-----------------|
| **Design** | 40% | Visual quality, typography, color, layout, attention to detail, craftsmanship |
| **Usability** | 30% | Navigation, structure, intuitive interaction, accessibility (basic), mobile responsiveness |
| **Creativity** | 20% | Innovation in concept, originality, unexpected solutions |
| **Content** | 10% | Quality of copy, photography, video, value of information |

**Important:** Design + Creativity = 60% of weight. Usability только 30%. Это объясняет skew к visually impressive sites that may have UX issues.

### 2.3 Jury process

```
1. Site submitted by designer/agency
2. Approval check (basic quality threshold)
3. Sent to MIN 18 jury members
4. Each juror scores 0-10 across 4 criteria
5. 3 scores furthest from average → AUTO-ELIMINATED (anti-outlier)
6. Average from remaining 15+ jurors → final score
7. Voting period: 5 days (или раньше при high score + 10+ Pro user votes)
8. Awards:
   - 6.5+ → Honorable Mention
   - Highest = Site of the Day
   - SOTD with 7+ on dev evaluation → Developer Award
   - Top 8 of month → Site of the Month re-judged
   - Annual best → Site of the Year (Feb)
```

**Anti-manipulation:** Only Professional users (paid Pro membership) can vote, чтобы prevent fake-account brigading.

**Jury composition 2026:**
- ~150-200 jury members rotating
- Mix: agencies (Active Theory, Lusion, Hello Monday), studios (Watson DG, Pentagram), independent designers
- Some recurring names: Bruno Simon, Veerle Pieters, Toby Brown, Filip Tysander
- Geographic diversity: ~40% EU, ~30% Americas, ~20% Asia, ~10% other

### 2.4 Hidden scores

- **Jury scores hidden** for everyone except SOTD winners
- Submitters see: «pending», «approved», «awarded», «rejected»
- Average score reveals only on SOTD page

**Why hidden:** prevents anxiety / gaming, protects jurors from public feedback.

---

## 3. Pricing 2026

### 3.1 User plans (на май 2026)

| Plan | Price | Что включено |
|------|-------|--------------|
| **Free** | $0 | Browse SOTD, public catalog, vote not counted |
| **Pro Basic** | **$6.7/мес billed annually** (~$80/year, **58% saving** vs monthly) | Full catalog access, advanced filters, voting, weekly newsletter |
| **Pro Plus** | ~$15-20/мес billed annually (estimated) | Pro Basic + Job board access + Academy partial access |
| **Pro Plus + Academy** | ~$20-30/мес | Plus + full Academy courses access |
| **Academy Only** | $12/мес (Creative Pass) | Watch all courses без awards features |

**Source verification:** $6.7/мес billed annually verified on awwwards.com/pro page (May 2026). Other tiers — estimated based on third-party sources.

### 3.2 Submission costs

| Plan | Submission fee | Notes |
|------|----------------|-------|
| **Standard** | $40-60 per site | Single submission |
| **Pro Submitter** | Bundle pricing | Multiple submissions per year |
| **Agency** | Custom enterprise | Multiple submissions + Pro membership |

### 3.3 Awwwards Academy (separate)

- **Creative Pass** $12/мес — все courses (motion, web design, brand, dev)
- ~80+ courses by industry leaders (Studio Sun, Hello Monday, Active Theory)
- Может быть частью Pro Plus tier

### 3.4 Recommendation для дизайнера

**Если бюджет $0:**
- Free tier достаточно для browsing SOTD (365 sites/year)
- Read submission detail pages (stack info, agency credit, behind-the-scenes)

**Если бюджет $80/year:**
- Pro Basic — unlock full library + advanced filters
- Worth it если используешь как visual reference > 1 раз/неделю
- Cancel anytime, billed annually

**Если делаешь motion/web design heavy work:**
- Academy ($12/мес = $144/year) — лучший ROI для skill-building
- Pro Plus + Academy bundle если хочешь оба

---

## 4. Когда использовать (use cases)

### 4.1 Когда Awwwards идеален

**Visual / motion inspiration:**
- Brand sites (parallax, scroll-storytelling)
- Agency / studio portfolios
- Personal designer portfolios
- Music / entertainment / cultural sites
- Hero animations, WebGL experiences
- Typography-driven landing pages

**Specific scenarios:**
- Готовишь landing для creative agency / studio → benchmark среди peers
- Изучаешь motion design на web → SOTD + Mobile category
- Building portfolio site для себя → reference top designers
- Inspiration для experimental concepts (когда constraints loose)
- Visual literacy training (изучение лучших образцов)

### 4.2 Когда Awwwards полезен с caveats

**Marketing landing pages:**
- Только если бренд позволяет visual experimentation
- Большинство B2B SaaS landing проще / cleaner — Awwwards skewed к excessive
- Combine с SaaSFrame для balanced view

**E-commerce:**
- Fashion / luxury brands — yes (Burberry, Maison Margiela)
- Mass-market e-commerce — нет (Amazon-style работает лучше, чем Awwwards-style)
- Combine с Baymard для conversion-focused perspective

**Editorial:**
- Long-form storytelling — yes
- News sites / blogs — partial (Awwwards skewed к single-story experiences)

### 4.3 Когда Awwwards НЕ подходит

**Product UX (главный pitfall для backend-dev):**
- SaaS dashboard / app interface → Awwwards мало релевантен
- Awwwards оптимизирован для marketing/landing/portfolio, не product
- Используй Mobbin, SaaSFrame, ScreensDesign для product UX

**Mobile app design:**
- Awwwards Mobile Sites = mobile-responsive web, не native apps
- Native mobile patterns → Mobbin, ScreensDesign, Page Flows

**Transactional flows:**
- Booking, checkout, signup — Awwwards не оценивает conversion
- Используй Page Flows для interaction details, Baymard для conversion data

**Accessibility-first:**
- Awwwards Usability только 30% веса, accessibility внутри неё — fragmental
- Many SOTD sites fail WCAG basics
- Используй WebAIM, axe DevTools, Sara Soueidan blog для a11y

**Performance / load time:**
- Awwwards rewards visual richness, often heavy (5+ MB sites)
- Не reference для performant sites
- Используй Lighthouse, web.dev для performance benchmarks

---

## 5. Workflow practical

### 5.1 Visual literacy training (ongoing, 10 min/day)

1. Browse Awwwards SOTD daily (free tier OK)
2. Per site: ask 3 questions:
   - What technique used? (parallax, scroll-trigger, WebGL)
   - What works? (hero impact, typography, navigation)
   - What's debatable? (load time, accessibility, content/decoration ratio)
3. Save 1-2 favorites per week в personal vault (Eagle / Notion)

**Goal:** через 3 месяца — 50+ analyzed sites → developed visual taste vocabulary.

### 5.2 Project research workflow (2-3 hours)

**Scenario:** ты делаешь landing page для творческого продукта (e.g. dev tool с brand-personality).

1. Awwwards → filter «SaaS / Tech» категория + last 12 months
2. Browse 30-50 SOTD/HM sites
3. Save 8-12 в reference collection
4. Group by approach:
   - «Hero with product video» (e.g. Linear-style)
   - «Hero with bold typography» (Vercel-style)
   - «Hero with experimental visual» (Bruno Simon-style)
5. Identify 1-2 patterns matching твой продукт
6. Cross-reference с SaaSFrame для conversion-focused perspective
7. Sketch 2-3 hero concepts informed by both

### 5.3 Motion design study (deep, 1 week)

1. Awwwards Academy → Creative Pass
2. Watch courses by Hello Monday, Active Theory, Studio Sun
3. Awwwards SOTD → identify 10 sites with strong motion
4. Reverse-engineer:
   - GSAP / Motion One library?
   - Lottie animations?
   - Three.js / Spline?
5. Build small experiments (animated hero, scroll-trigger card, transition)

### 5.4 Award submission strategy (если хочешь свой site там)

**Realistic для middle-designer:**
- Submission cost $40-60 → не trivial
- Acceptance rate ~5-10% (Honorable Mention или выше)
- SOTD acceptance ~1-2% of submissions
- Site должен быть **launched and live** (не concept)

**Что повышает chances:**
- Strong typography + custom font choice
- Custom illustrations / 3D visuals (not stock)
- Interaction details (hover micro-animations, page transitions)
- Performance acceptable (< 5 sec load)
- Mobile responsive
- Brand story coherent с visual

**Что снижает chances:**
- Template-based (Webflow templates без heavy customization)
- Generic typography (Inter, default system fonts)
- No interaction design
- Heavy and slow (> 10 sec load)
- Cliché animations (parallax done badly)

---

## 6. Limitations / caveats

### 6.1 Skewed к visually impressive, UX-debatable

**Recurring critique** в design community: many SOTD sites:
- Fail accessibility (poor contrast, unfocusable, no keyboard nav)
- Slow load (heavy images, video, WebGL)
- Hard navigation (creative menus сложно использовать)
- Overuse of motion (motion sickness, cognitive load)

**Why это happens:**
- Design 40% + Creativity 20% = 60% of weight
- Usability only 30%, и это broadly defined
- Jurors mostly designers (not UX researchers, not accessibility experts)

**Implication:** не использовать Awwwards как **UX reference**. Use as **visual benchmark only**.

### 6.2 Submission cost barrier

- $40-60/submission filters out smaller designers / students
- Skewed к agency / professional studios
- Indie / personal projects underrepresented

### 6.3 Selection bias toward EU/US

- Jurors mostly EU/US-based
- Cultural patterns / aesthetic preferences embedded
- Asian / African / Latin American sites underrepresented (despite international jury)

### 6.4 Trend-driven cycles

- Each year had dominant aesthetic (parallax 2014, brutalism 2018, AI/3D 2024-2026)
- Risk: copying trend сейчас → выглядит dated через 1-2 года
- Look at 3-5 year window для timeless principles, not weekly SOTD

### 6.5 Jurors hidden scores → low transparency

- Не знаешь почему именно твой site получил/не получил award
- Дизайн-критика limited to public discussion
- Compare to Dribbble / Behance где open feedback (с разными своими caveats)

### 6.6 Mobile sites != mobile apps

- Awwwards «Mobile Sites» category = responsive web on mobile
- Native iOS/Android apps **not eligible**
- Для native mobile design — отдельные awards (Apple Design Awards, Google Material Design Awards)

### 6.7 Performance often poor

- Many SOTD sites > 5 MB total weight
- Lighthouse scores frequently < 50
- LCP / CLS / FID metrics неудовлетворительны
- Production reality (Linear, Stripe, Vercel) более перформантна, но not as impressive visually

### 6.8 No explicit category для AI-generated design

- В 2026 — AI-tools category exists, but specifics fuzzy
- Awwwards still primarily judging human-led design
- AI-only designs — ambiguous status

---

## 7. Travel/housing app applicability

### 7.1 Прямая применимость для travel/housing — ОГРАНИЧЕНА

**Почему:**
- Awwwards skewed к non-transactional sites
- Travel/housing — heavily transactional (search, book, pay)
- Awwwards rarely awards transactional product sites (Booking.com — never SOTD, design too utilitarian)

### 7.2 Где Awwwards помогает travel/housing проекту

**Marketing landing для travel-сервиса (если бренд premium):**
- Hero photography presentation (luxury hotel sites — premium image quality)
- Storytelling section (hotel/destination сторителлинг)
- Brand/concept site (travel brand identity)

**Конкретные категории polезные:**
- Editorial — long-form destination guides (типа Airbnb Magazine)
- Travel agency portfolio (boutique agencies)
- Hotel brand sites (luxury, design hotels)

**Сценарий применения:**
- Делаешь premium travel brand landing → Awwwards для visual benchmark
- Photography/typography heavy → Awwwards учит quality bar
- Booking widget integration → НЕ Awwwards, используй Mobbin / Booking patterns

### 7.3 Не использовать для (travel/housing context)

- **Booking flow** — Page Flows + Baymard Travel benchmark
- **Search / filter UI** — Mobbin Travel category
- **Mobile app patterns** — Mobbin / ScreensDesign
- **Conversion optimization** — Baymard
- **Performance / accessibility** — отдельные tools (Lighthouse, axe)

### 7.4 Combined recommendation

```
For travel/housing 10-week project, Awwwards usage:

Week 1-2 (research):
   - Browse Awwwards Travel/Hotel category (free)
   - 10-15 inspirations saved
   - Identify visual patterns (photography, typography, color)

Week 3-5 (deeper Phase):
   - Pro membership $6.7/мес × 1 month = $6.7
   - Full library access for premium hotel/travel sites
   - Cross-reference Awwwards (visual) + Mobbin (UX) + Baymard (conversion)

Week 6-10:
   - Cancel Pro
   - Reference saved bookmarks during build phase

Total Awwwards spend: ~$7
```

---

## Further reading

- [Awwwards Evaluation System](https://www.awwwards.com/about-evaluation/) — официальная methodology
- [Awwwards Pro Membership](https://www.awwwards.com/pro) — pricing + benefits
- [Awwwards Submit Page](https://www.awwwards.com/submit/) — submission process + costs
- [Awwwards Jury 2026](https://www.awwwards.com/jury/2026/) — current jury list
- [Awwwards Wikipedia](https://en.wikipedia.org/wiki/Awwwards) — история platform
- [Awwwards Academy](https://www.awwwards.com/academy/) — courses + Creative Pass $12/мес
- Книга «Designing for the Web» — Mark Boulton (для perspective beyond awards)

## Cross-references

- `./mobbin_deep_dive.md` — для product UX (где Awwwards слаб)
- `./saasframe_landing_marketing.md` — для SaaS marketing с conversion-фокусом
- `./dribbble_behance_caveats.md` — для community/individual showcase
- `../01_foundation/ux_ui_tools_landscape_2026.md` — общая карта tools

## Changelog

- 2026-05-03 — создан
