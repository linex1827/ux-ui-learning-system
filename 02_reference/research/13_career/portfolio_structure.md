# 02 — Portfolio Structure

## TL;DR

Портфолио — не галерея, а **ссылка доверия**. Минимум: about, 3–4 case studies, contact. Платформы 2026: **Read.cv** (personal brand, дизайнер-friendly), **Notion** (fastest to set up), **Bento** (link-in-bio), **Framer** (custom, no-code), **Figma Sites** (2024+, growing), **собственный сайт** (Next.js / Astro — full control). First impression above the fold < 5s. Load < 2s. Mobile must work. Dark mode optional. **Видео > статика** для interactions. Red flags: dribbble-only mockups, no context, no outcome, walls of images, broken links, typos. Портфолио = dynamic document, обновляется каждые 3–6 месяцев.

---

## 1. Зачем нужно портфолио

Hiring manager спрашивает: «Can this person do the job?»

Три артефакта отвечают:
1. **Resume** — facts: companies, years, titles
2. **Portfolio** — work: visual + case studies
3. **Interview** — in-person validation

Portfolio — прямой evidence work qualityа. Без него — только verbal claims, не verifiable.

Backend-параллель: portfolio = GitHub profile. Resume = LinkedIn. Interview = tech screen.

---

## 2. Минимальная структура

Каждое портфолио должно содержать:

### 2.1 Home / landing

- **Hook**: одно предложение, кто ты (роль + specialty)
- **1–2 featured case studies**: visual thumbnails + 1-line description
- **About teaser** или краткий bio
- **Clear navigation**: к case studies, about, contact

Пример hook:
- «Senior Product Designer building B2B SaaS. Currently @ Acme.»
- «UX Designer, fintech and healthcare. 8 years. Remote from Berlin.»

### 2.2 Case studies section

3–4 штуки минимум. Каждая с:
- Thumbnail / cover image
- Title + 1-line description
- Click through → full case study (см. [`01_case_study_writing.md`](01_case_study_writing.md))

### 2.3 About

- Кто ты (background, education, years experience)
- Specialties
- Companies worked at (если ok по NDA)
- Personal — что делаешь вне work (humanizes)
- CV / Resume download link
- Social (Twitter/X, LinkedIn, Read.cv)

### 2.4 Contact

- Email (клик → mailto:)
- Calendly / scheduling (если hiring managers)
- Social media
- Optional form

---

## 3. Платформы 2026

### 3.1 Read.cv

[Read.cv](https://read.cv) — 2022 launch, к 2026 — de-facto choice для designers хотящих personal brand с minimum setup.

**За:**
- Designer-first UX, beautiful defaults
- Followers / social layer — discoverability
- Customizable theming
- Free tier достаточен
- Easy updates, версии
- SSR, fast

**Против:**
- Limited layout flexibility
- Your presence tied to platform
- Not for heavy customization

**Когда:** middle → senior designers, personal brand игроки, minimum effort maximum results.

### 3.2 Notion

[Notion](https://notion.so) — quick portfolio в 1 час.

**За:**
- Fast setup
- Familiar content blocks
- Free
- Public pages with custom domain (Notion Pro)

**Против:**
- Looks like Notion (not distinctive)
- Slow load for image-heavy content
- Limited styling

**Когда:** urgent portfolio нужен вчера, job search moment, не long-term.

### 3.3 Bento

[Bento.me](https://bento.me) — link-in-bio, минималистичная карточка.

**За:**
- Super quick
- Mobile-first
- Free
- Nice aesthetic

**Против:**
- Не для case studies (link-out только)
- Limited depth

**Когда:** юр-быстрая первая версия, интро-карта, Instagram-bio.

### 3.4 Framer

[Framer](https://framer.com) — no-code website builder, популярный среди designers.

**За:**
- Full visual control
- Animations, interactions native
- Custom domain
- Fast SSR sites
- CMS layer для case studies

**Против:**
- Learning curve
- $5–15/мес
- Vendor lock-in (export limited)

**Когда:** дизайнер хочет custom design, не знает код — Framer идеален.

### 3.5 Figma Sites (2024+)

[Figma Sites](https://figma.com/sites) — launch 2025, позволяет публиковать Figma designs как real websites.

**За:**
- Нативно для дизайнеров (Figma file)
- Integration c design files
- Responsive auto-layout translates

**Против:**
- Молодой продукт (к 2026 — maturing)
- Limited component interactivity
- Pricing evolving

**Когда:** 2026+, experimental but promising. Если уже в Figma Org — natural extension.

### 3.6 Собственный сайт (Next.js / Astro / Remix)

Full custom — максимальный control, минимум constraints.

**За:**
- Anything possible (custom interactions, animations)
- Own domain, SEO ownership
- Can showcase coding ability (design engineer path)
- Performance optimal
- Portable

**Против:**
- Time investment (days to weeks)
- Maintenance

**Stack 2026:**
- **Next.js 15** (App Router) — React, most popular
- **Astro** — content-focused, islands architecture, fast
- **Remix** — React alternative
- **SvelteKit** — simpler than Next.js
- **Eleventy** — static-site simpler
- **Host:** Vercel / Netlify / Cloudflare Pages (free tier)

**Когда:** design engineer path, или portfolio — ongoing project, или strong technical side.

### 3.7 Старые / legacy

- **Dribbble** — only gallery, hiring signal слабый (2020+)
- **Behance** — Adobe, для illustration/brand designers
- **Webflow** — still viable, но Framer popular
- **Squarespace / Wix** — ok, но generic templates
- **Medium / Substack** — для writing, не portfolio

---

## 4. First impression: above the fold

Hiring manager spends 5–10 seconds на initial scan before decision continue/close.

**Первый viewport (без scroll) должен ответить:**

1. Кто этот человек?
2. Что делает?
3. Какого уровня работа?
4. Где жмёт для case study?

### 4.1 Good above-the-fold patterns

- **Hero + featured case**: bold statement + большое case study thumbnail
- **Grid of case thumbnails**: 2×2 или 3×3, visual strong
- **Animated intro**: short animation, затем stable content
- **Current-work showcase**: most recent project featured prominently

### 4.2 Bad above-the-fold

- Loading screen > 2s
- Wall of text с explanation
- 50 thumbnails — paralysis
- No work visible (только name)
- Auto-playing video без controls
- Intrusive cookie / subscribe popup

---

## 5. Load performance

Portfolio site — judged как product UX. Slow site = dismissed.

**Targets:**
- LCP < 2s
- CLS < 0.1
- INP < 200ms
- Total bundle < 500KB for initial render
- Mobile load < 3s on 3G

**Best practices:**
- Optimized images (AVIF / WebP, srcset)
- Lazy-load below-fold content
- Preload hero image
- Minimal JS (no heavy frameworks unless needed)
- Static site generation (SSG) где possible
- CDN (Cloudflare, Vercel Edge)

См. [`../12_specializations_and_components/responsive_web.md#9-performance-budget`](../12_specializations_and_components/responsive_web.md).

---

## 6. Mobile

40–50% traffic portfolio — mobile. Обязательно works.

- Responsive layout
- Touch targets 44px+
- Thumb zones friendly (nav at bottom если sticky)
- Videos autoplay muted
- Text readable без zoom (body 16px+)
- No horizontal scroll

**Common mistakes:**
- Desktop-only grid on mobile
- Case study images > viewport width
- Hover-only interactions
- Fixed-height sections ломают mobile

---

## 7. Dark mode

**Opt-in / optional, не required.**

- Stylish signal, но adds maintenance cost
- Contrast check both modes
- Screenshots should work in both (light / dark UI work)
- `prefers-color-scheme` detection

Если добавляешь dark mode:
- Полная проверка во всех case studies
- Images might need dark variants
- Toggle visible на странице

Не добавляй — не fail, многие strong portfolios light-only.

---

## 8. Видео > статика для interactions

Для любого interaction / animation / motion — показывай видео.

- GIF (universal, но большой файл, colors lossy)
- MP4 (HTML5 video, лучше compression, controls)
- Lottie (малый размер, SVG-based)
- Figma embed (live prototype, JS-heavy)

**Practices:**
- 5–15 секунд длина
- Loop
- No sound (autoplay requires muted)
- Captions (что показывает)
- Lazy-load (ни видео грузится до scroll)

Tools:
- CleanShot X (macOS, screen capture)
- Screen Studio (macOS, fancy zoom effects)
- Loom (async, public link embed)
- QuickTime + ffmpeg (manual)

---

## 9. About / bio section

Личная часть — часто пропускают или overdo. Middle ground:

### 9.1 Что включать

- **Role + location** (remote / city / timezone)
- **Years + companies** (headline only)
- **Specialties** (3–5 tags)
- **Education** (optional — if prestigious или unusual)
- **Personal interests** (humanizes — 1 sentence)
- **CV / Resume** (download PDF)

### 9.2 Voice

- First-person
- Conversational, не CV-stiff
- Specific > generic («Senior designer @ Linear, focused on dashboards» > «Experienced UX designer»)

### 9.3 Photo

- Optional, but adds warmth
- Professional-friendly (not LinkedIn-stiff, not Instagram selfie)
- Square crop works всё

---

## 10. Contact section

- **Email**: mailto: link (никаких obscured addresses для spam, spam filters — better than inaccessibility)
- **Scheduling**: Calendly / Cal.com link для hiring manager calls
- **Social**: LinkedIn, Twitter/X, Read.cv (not Instagram unless design-relevant)
- **Response time**: «Reply within 48 hours» sets expectation

**No-go:**
- Contact form без email visible (requires faith in form submission)
- Only Instagram DM
- Phone number в public profile

---

## 11. Keep it updated

Portfolio — не one-and-done artifact.

### 11.1 Update schedule

- **Monthly**: small tweaks, bios, copy
- **Quarterly**: add new case studies, remove weakest
- **Yearly**: full review — still representative?

### 11.2 Versioning

- Keep old versions? Typically no (irrelevant old work)
- Remove projects > 3 years если better recent available
- Refresh screenshots if brand changed

### 11.3 Signal of activity

- Updated date visible (footer)
- Currently @ X (current role)
- Recent projects featured

Stale portfolios (last update 2 years ago) — signal not actively job-seeking, could affect opportunities.

---

## 12. Password-protected case studies

Для NDA-heavy work:
- List case studies с «Password-protected — email me for access»
- Hiring manager requests → share password
- Shows you respect NDA + have work to share

Tools: Framer / Webflow / custom — all support password pages.

---

## 13. SEO / findability

Portfolio = marketing asset. Findable matters.

- **Title tag**: «Name — Role @ Company»
- **Meta description**: 1-sentence about you + specialty
- **OG images**: preview для social shares
- **Custom domain**: yourname.com not yourname.framer.website
- **Analytics**: Plausible / Fathom — know what works
- **LinkedIn link**: to portfolio site
- **Read.cv profile**: cross-link

---

## 14. Anti-patterns (red flags)

1. **Dribbble-only mockups** — no context, no outcome, aesthetic-only
2. **No about section** — мистерия кто ты
3. **Broken images / 404 links** — not detail-oriented
4. **Inflated titles** («Chief Design Officer» у freelancera)
5. **Stale (3+ years)** — не active / not updating
6. **Heavy autoplay animations blocking interaction** — showy over functional
7. **Slow load (5+ seconds)** — hypocritical (designer promoting UX)
8. **No mobile support** — dismisses 40% viewers
9. **Typos** — especially in bio / headline
10. **Generic stock photos** — uncanny placeholders
11. **Too many case studies (10+)** — paralysis, none memorable
12. **Case studies without process** — only final shots
13. **No contact info** — how do I hire you?
14. **«Coming soon» placeholders** — incomplete, looks lazy
15. **Login-required cases** без explanation — friction
16. **Dark pattern nav** (hard-to-find back, trapping carousels)

---

## 15. Benchmarks — сайты, которые стоит изучить

- [brianlovin.com](https://brianlovin.com) — Shopify design engineer, exemplary personal site
- [paco.me](https://paco.me) — Paco Coursey, Vercel — design engineer portfolio
- [rauno.me](https://rauno.me) — interactive details, Vercel
- [emilkowal.ski](https://emilkowal.ski) — Framer → Vercel, interactions
- [stephaniestimac.com](https://stephaniestimac.com) — Microsoft, clean
- [anthropics design careers page](https://anthropic.com/careers) — what they evaluate
- [Ahmad Awais — digi.sh](https://digi.sh) — interactive portfolio
- [Linear careers design page](https://linear.app/careers) — what Linear wants
- Browse [Read.cv featured profiles](https://read.cv) weekly
- [Bestfolios](https://bestfolios.com) — curated portfolios
- [Siteinspire — portfolio category](https://www.siteinspire.com/websites?categories=25) — inspiration

---

## 16. Checklist перед publishing

- [ ] Home loads < 2s
- [ ] Above the fold answers: who, what, level
- [ ] 3–4 case studies, each with process + outcome
- [ ] About с photo / headline / specialty
- [ ] Contact — email visible
- [ ] Mobile checked (real device или DevTools)
- [ ] Dark mode checked (если implemented)
- [ ] No broken links (click-through every page)
- [ ] No typos (read aloud)
- [ ] OG image для social shares
- [ ] Custom domain / HTTPS
- [ ] Analytics installed
- [ ] Asked 2+ peers for feedback pre-launch
- [ ] CV / Resume download works
- [ ] LinkedIn updated to match
- [ ] Read.cv profile updated

---

## 17. Further reading

- [Read.cv](https://read.cv) — browse featured profiles for inspiration
- [Bestfolios.com](https://bestfolios.com) — curated best portfolios
- [Siteinspire](https://www.siteinspire.com/) — website inspiration, designer filter
- [Minimal gallery](https://minimal.gallery/) — typographic minimal sites
- [Julie Zhuo — portfolio thinking](https://joulee.medium.com/) — blog on design career
- [UX Collective portfolio guides](https://uxdesign.cc/tagged/portfolio) — articles
- [Tobias van Schneider — personal branding](https://www.vanschneider.com) — advice
- [Brian Lovin — site design blog posts](https://brianlovin.com) — personal site case study
- [Emil Kowalski — building this website](https://emilkowal.ski/) — design engineer portfolio breakdown
- [Framer templates](https://www.framer.com/templates/) — starting points
- [Figma Sites community](https://www.figma.com/community) — templates
- [Luke Wroblewski — portfolio advice tweets](https://twitter.com/lukew) — design veteran advice
- [Designer Hangout community](https://designerhangout.co/) — Slack для design career

---

## Cross-references

- [`01_case_study_writing.md`](01_case_study_writing.md) — деталь по case study content
- [`03_interview_prep.md`](03_interview_prep.md) — portfolio review в interview format
- [`04_seniority_career_path.md`](04_seniority_career_path.md) — portfolio expectations per level
- [`../12_specializations_and_components/responsive_web.md`](../12_specializations_and_components/responsive_web.md) — performance, responsive
- [`../12_specializations_and_components/branding_identity.md`](../12_specializations_and_components/branding_identity.md) — personal brand
- [`../07_design_tools/stack_by_seniority.md`](../07_design_tools/stack_by_seniority.md) — tools для portfolio

---

## Changelog

- **2026-04-20** — создан как часть roadmap/11_career. Структура: платформы (Read.cv/Notion/Bento/Framer/Figma Sites/custom), above-the-fold, mobile, dark mode, video, about, contact, updates, SEO, benchmarks, anti-patterns.
