# 09 — A List Apart: Classic Essays

## TL;DR

A List Apart ([alistapart.com](https://alistapart.com)) — основан Jeffrey Zeldman в 1998. Не magazine — manifesto. 25+ years industry-shaping essays. Если Smashing = current best practice, A List Apart = **исторические essays что определили web design as discipline**. Канон для middle/senior: «A Dao of Web Design» (Allsopp 2000), «Responsive Web Design» (Marcotte 2010), «Mobile First» (Wroblewski 2009 — на сайте автора), «JavaScript Triggers» (PPK 2005), «Designing for the Web» series (Zeldman). Эти статьи изменили industry — без понимания их не получится participate в discussions с senior'ами. Read first 12-15 classics — 4-5 hours. Bookmark: alistapart.com/articles. Большинство архивных — short (1500-3000 words), плотных. Apr 2026: издание ещё активно, постов меньше (2-3 в месяц), но quality высокий.

---

## 1. Что такое A List Apart

**История.** Jeffrey Zeldman основал в 1998 как mailing list для web designers пишущих CSS вместо tables. К 2000 — full magazine. К 2010 — recognized industry voice. Печатает по сей день.

**Mission statement (с сайта):** "For people who make websites. For 25+ years."

**Что делает A List Apart unique:**
1. **Long-form, edited essays** — каждая article через editorial review. Не blog post.
2. **Practitioners writing** — авторы actively work, не journalists
3. **Industry-defining moments** — many concepts you take for granted (Responsive Web Design, Web Standards, Progressive Enhancement) coined here
4. **Connection to A Book Apart** — sister publishing house для short-form books (~100 pages, $24 each)

**Backend-параллель:** A List Apart ≈ MIT Technology Review для web design. Authoritative + curated + slow-moving.

**Apr 2026 status:** still publishing, ~2-3 articles per month. Less frequent чем 2010-2018 era, но quality остался.

---

## 2. The Foundational Essays — must-read 5

### #1: A Dao of Web Design (2000)
- **Author:** John Allsopp
- **URL:** [alistapart.com/article/dao/](https://alistapart.com/article/dao/)
- **Year:** April 7, 2000
- **Length:** ~3000 words

**Thesis:** Web design constrained by print design conventions. Designers must abandon pixel-perfect control, embrace web's inherent flexibility — relative units, semantic HTML, adaptive layouts.

**Why classic:** First serious essay arguing web ≠ print. "Make pages adapt to your needs and the user's needs". Pre-figured Responsive Web Design by 10 years.

**Quote (paraphrased):** "The web is not a printed page. There is no boundary to the web pages we design. Why should our designs be fixed width?"

**Backend-параллель:** distributed systems vs monolith. Embrace constraint as feature.

### #2: Responsive Web Design (2010)
- **Author:** Ethan Marcotte
- **URL:** [alistapart.com/article/responsive-web-design/](https://alistapart.com/article/responsive-web-design/)
- **Year:** May 25, 2010
- **Length:** ~4500 words

**Thesis:** Single design adapts across devices via three ingredients: **fluid grids + flexible images + media queries**. Coined term "Responsive Web Design".

**Why classic:** Defined entire discipline of modern web layout. RWD became default approach 2010-2015. Paved way to mobile-first web (2014+).

**Followup:** Marcotte expanded в book "Responsive Web Design" (A Book Apart, 2011, second ed 2014). 90 pages. ISBN 978-0984442591.

**Quote:** "Rather than tailoring disconnected designs to each of an ever-increasing number of web devices, we can treat them as facets of the same experience."

### #3: Mobile First (2009 essay, 2011 book)
- **Author:** Luke Wroblewski
- **Original essay URL:** [lukew.com/ff/entry.asp?933](https://www.lukew.com/ff/entry.asp?933) (на own site)
- **Book on A Book Apart:** [abookapart.com/products/mobile-first](https://abookapart.com/products/mobile-first)
- **Year:** Essay 2009, book 2011
- **Length:** ~3000 word essay, 138-page book

**Thesis:** Design for mobile FIRST, then progressively enhance to desktop. Not "mobile last" (afterthought). Forces simplicity. Mobile constraints clarify priorities.

**Why classic:** Mobile-first became default approach 2012+. Even desktop-first orgs default to mobile-first methodology к 2018+.

**Three rationale:**
1. Mobile is exploding — 6B+ users by 2020 prediction
2. Mobile forces focus — small screen = ruthless prioritisation
3. Mobile extends capabilities — touch, GPS, camera, accelerometer

**Backend-параллель:** API-first design — design for hardest case (small screen, slow network), enhance up.

### #4: JavaScript Triggers (2005)
- **Author:** Peter-Paul Koch (PPK)
- **URL:** [alistapart.com/article/scripttriggers/](https://alistapart.com/article/scripttriggers/)
- **Year:** February 1, 2005
- **Length:** ~2500 words

**Thesis:** Abstract behavioral (JavaScript) layer from structural (HTML) and presentation (CSS) layers. Add behavior через class selectors, не inline event handlers.

**Why classic:** Foundation of "unobtrusive JavaScript" pattern. Pre-figured modern frameworks' separation of concerns. Standard practice today, revolutionary в 2005.

**Backend-параллель:** Strangler pattern для legacy → modern frontend. Separate concerns, swap implementations.

### #5: Web Design is 95% Typography (2006)
- **Author:** Oliver Reichenstein
- **Original URL:** [ia.net/topics/the-web-is-all-about-typography-period](https://ia.net/topics/the-web-is-all-about-typography-period) (на own site iA)
- **Note:** Published на iA blog, не A List Apart, но often referenced together as classic
- **Year:** October 19, 2006
- **Length:** ~1500 words

**Thesis:** Since 95% web content is text, typography = 95% of web design. "Text is the user interface" on info-driven sites.

**Why classic:** Kickstarted Typography-First movement в 2006. Counterbalance к heavy graphic design trend. Influenced все subsequent text-heavy designs (Medium, Notion, Substack).

**Controversy:** Reichenstein later clarified — should have said "Web design is all about typography" (95% was provocation). Designers vehemently disagreed; debate continues.

**Backend-параллель:** "Code is read more than written" — invest в readability.

---

## 3. Strong second-tier classics — read 7-10

### #6: A Web of Pages (1998)
- **Author:** Jeffrey Zeldman
- **Year:** 1998 (one of the earliest articles)
- **Topic:** Foundational web design philosophy

### #7: To Hell with WCAG 2 (2008-?)
- **Author:** Joe Clark (controversial)
- **URL:** [alistapart.com/](https://alistapart.com/)
- **Topic:** Critique of WCAG 2 — sparked accessibility methodology debates

### #8: The Discipline of Content Strategy (2009)
- **Author:** Kristina Halvorson
- **URL:** [alistapart.com/article/thedisciplineofcontentstrategy/](https://alistapart.com/article/thedisciplineofcontentstrategy/)
- **Year:** December 2008
- **Why classic:** Defined "content strategy" as own discipline. Halvorson book "Content Strategy for the Web" — bestseller, first edition 2009.

### #9: Designing with Web Standards (Zeldman series, 2003+)
- **Author:** Jeffrey Zeldman
- **URL series:** [alistapart.com/author/zeldman/](https://alistapart.com/author/zeldman/)
- **Why classic:** Introduced web standards movement к mainstream. Killed table-based layout. Brought CSS to commercial web.

### #10: Progressive Enhancement (multiple authors, 2008+)
- **Authors:** Aaron Gustafson, Steve Champeon
- **Topic:** Layered enhancement model: HTML → CSS → JS

### #11: Designing for Touch (2011-2014 series)
- **Authors:** Various
- **Topic:** Touch interaction conventions, gesture design

### #12: Pictures of Failure: Why It's Time to Get Out of Site Visit Mode (2014)
- **Author:** Various
- **Topic:** Critique of one-size-fits-all UX research methods

### #13: Practical SVG Use (2014+)
- **Topic:** SVG techniques для responsive icons, illustrations

### #14: Animation Principles for the Web (2015+)
- **Authors:** Various
- **Topic:** UI animation: timing, easing, purpose

### #15: Inclusive Design (2014+ series)
- **Authors:** Various
- **Topic:** Inclusive design vs accessibility distinction

---

## 4. Most influential A Book Apart books (sister publication)

A Book Apart — Zeldman's publishing house, started 2010. Format: short books (~100 pages), $24 print + ebook bundle. Practitioner-authored.

**Top 10 books that shaped industry:**

| Book | Author | Year | Influence |
|------|--------|------|-----------|
| Responsive Web Design | Ethan Marcotte | 2011 (2nd ed 2014) | Defined RWD methodology |
| Mobile First | Luke Wroblewski | 2011 | Defined mobile-first approach |
| Designing for Emotion | Aarron Walter | 2011 | Emotional design к web mainstream |
| HTML5 for Web Designers | Jeremy Keith | 2010 | First short HTML5 reference for designers |
| Content Strategy for Mobile | Karen McGrane | 2012 | Mobile-first content strategy |
| The Elements of Content Strategy | Erin Kissane | 2011 | Content strategy as craft |
| Practical SVG | Chris Coyier | 2016 | SVG techniques для production |
| Going Responsive | Karen McGrane | 2015 | Process для legacy → responsive transition |
| Cross-Cultural Design | Senongo Akpem | 2020 | Design beyond Western contexts |
| Resilient Web Design | Jeremy Keith | 2016 (free online) | Web design history + philosophy |

**URL:** [abookapart.com](https://abookapart.com)

**Backend-параллель:** A Book Apart ≈ Pragmatic Bookshelf для web design. Short, practical, opinionated.

---

## 5. Reading order — за 5-6 hours

**Hour 1:** A Dao of Web Design (Allsopp, 2000) — start with the philosophical foundation.

**Hour 2:** Responsive Web Design (Marcotte, 2010) — defining concept of modern web.

**Hour 3:** Mobile First essay (Wroblewski, 2009) — paradigm shift к mobile-first thinking.

**Hour 4:** Web Design is 95% Typography (Reichenstein, 2006) — typography primacy.

**Hour 5:** Discipline of Content Strategy (Halvorson, 2008) — content as discipline.

**Hour 6:** Browse latest 10-15 articles на alistapart.com — current state of essay-form web design writing.

---

## 6. Why these matter for middle/senior conversations

**Real scenarios where references appear:**

1. **Job interview:** "How do you approach responsive design?" — citing Marcotte's three ingredients (fluid grids, flexible images, media queries) demonstrates depth.

2. **Design review:** "This breakpoint is desktop-only" — countering with mobile-first reasoning (Wroblewski) wins debates.

3. **Architecture discussion:** "Should we use semantic HTML?" — Allsopp's Dao + Zeldman's web standards work = foundational.

4. **Content debate:** "Why content strategy first?" — Halvorson's Discipline of Content Strategy.

5. **Typography choice:** "Why this much focus on type?" — Reichenstein's 95% typography (даже если provocation).

**Senior-level expectation:** know these references, не как trivia, а как vocabulary. Middle-level — know top 5. Senior — know top 15 and can quote/discuss.

---

## 7. What's published apr 2026

Recent topics (browse [alistapart.com/articles/](https://alistapart.com/articles/)):
- Sustainable web design
- AI in design workflows (more measured tone vs Smashing)
- Design systems governance
- Inclusive content strategy
- Cross-cultural design
- Web standards в 2026 context

**Cadence:** ~2-3 articles per month. Each ~2000-4000 words. Average reading ~15-20 minutes.

**Editorial style:** thoughtful, philosophical, less tactical чем Smashing. Read для perspective, не как howto.

---

## 8. Comparison: A List Apart vs Smashing vs NN/g

| Dimension | A List Apart | Smashing Magazine | NN/g |
|-----------|--------------|-------------------|------|
| **Founded** | 1998 | 2006 | 1998 |
| **Format** | Long-form essays | Tutorials + articles | Research summaries |
| **Authority** | Industry-shaping (history) | Industry-current (now) | Research-backed (always) |
| **Cadence** | 2-3/month | 10-15/month | 2-3/week |
| **Article length** | 2000-4000 words | 1500-5000 words | 800-2000 words |
| **Tone** | Philosophical, edited | Tactical, code-heavy | Academic, measured |
| **Best for** | Vocabulary + perspective | Implementation patterns | UX truth via research |
| **Read frequency** | Per week (deep) | Daily/weekly (varied) | Per topic (search) |

**Combined strategy:**
- A List Apart — read **classics** (top 15) once, latest articles biweekly
- Smashing — read **per LEARNING_PATH week trigger**
- NN/g — search-when-needed reference

---

## 9. A List Apart авторы, которых стоит follow

**Founder/editor era (1998-2018):**
- Jeffrey Zeldman — founder
- Krista Stevens — editor 2007-2014
- Aaron Gustafson — editor 2014-2018

**Current contributors (apr 2026):**
- Mandy Brown — content strategy
- Aaron Gustafson — progressive enhancement
- Karen McGrane — content strategy + mobile
- Sara Soueidan — accessibility + SVG
- Various rotating contributors

**Adjacent ecosystem (не на A List Apart, но same circle):**
- Ethan Marcotte — [ethanmarcotte.com](https://ethanmarcotte.com)
- Jeremy Keith — [adactio.com](https://adactio.com)
- Luke Wroblewski — [lukew.com](https://lukew.com)
- Sarah Drasner — [sarah.dev](https://sarah.dev)

---

## 10. Red flags при использовании

- **«Старые статьи устарели»** — некоторые да (jQuery snippets из 2006), но philosophical essays — evergreen. Critically distinguish.
- **«Прочитаю весь архив»** — 5000+ articles за 25 years. Не нужно. Top 15 + latest 20 — достаточно для middle.
- **«Только tactics»** — A List Apart less tactical чем Smashing. Don't expect copy-paste code. Expect perspective.
- **«А Book Apart — серия — все обязательны»** — нет. Топ 5-7 (Marcotte, Wroblewski, McGrane, Walter, Keith) — достаточно.
- **«Skip контекст / history»** — knowing why RWD появился (mobile explosion 2010, Apple iPad launch) делает application smarter.
- **«Modern frameworks убили эти концепции»** — нет. CUBE CSS, Tailwind, modern React — все built на foundations Allsopp/Marcotte/Zeldman заложили.

---

## 11. Further reading

- [A List Apart](https://alistapart.com/) — основной сайт
- [A List Apart — Articles](https://alistapart.com/articles/) — chronological archive
- [A Book Apart](https://abookapart.com/) — sister publishing
- [Jeffrey Zeldman blog](https://zeldman.com/) — founder's personal blog
- [Ethan Marcotte](https://ethanmarcotte.com/) — RWD author
- [Luke Wroblewski](https://www.lukew.com/) — Mobile First author
- [Information Architects (iA)](https://ia.net/topics) — Reichenstein's blog
- [Adactio (Jeremy Keith)](https://adactio.com/) — practitioner blog
- "Designing with Web Standards" — Zeldman, 3rd ed 2009, ISBN 978-0321616951
- "Resilient Web Design" — Jeremy Keith, 2016, free online: [resilientwebdesign.com](https://resilientwebdesign.com/)

---

## Cross-references
- `./smashing_articles_curated.md` — current best practices (complement)
- `./nngroup_top_50_articles.md` — research-based UX (complement)
- `./key_authors_thought_leaders.md` — many A List Apart authors там
- `./books_canonical_top_20.md` — A Book Apart titles там

## Changelog
- 2026-05-03 — создан
