# Design Vault и personal collected — глубокое исследование (май 2026)

> Источник: research-агент, 2026-05-03. Snapshot на момент создания.
> Покрывает: статус Design Vault (merged into ScreensDesign), концепцию personal swipe file, curation strategy, workflow.

## TL;DR

**Design Vault** (исторически — `designvault.io`) — был курируемой библиотекой UI patterns с web + mobile screenshots от топовых digital продуктов. **В 2025-2026 продукт мёрджнут в ScreensDesign** (`designvault.io` 301 → `screensdesign.com`). Как отдельный продукт **больше не существует**. Этот файл сохраняет ценность концепции — **personal collected library** (свой swipe file) — как практику senior-дизайнера. **Curation strategy:** не «save все красивое», а tagged categorisation по problem-class (e.g. «empty state», «pricing tier», «error message»). Tools для personal vault 2026: **Eagle, Raindrop.io, Notion DB, Mymind, Pinterest (с caveats), Are.na, Milanote**. Для backend-dev → designer: building personal vault с самого начала learning path — критичный senior-навык. Без personal swipe file работаешь только с paid libraries (Mobbin, SaaSFrame), что дороже и менее tailored под твои проекты.

---

## 1. Что это

### 1.1 Design Vault — статус 2026 (DEFUNCT)

**Был (2020-2024):** `designvault.io` — курируемая библиотека screenshots & interaction patterns from world's best digital products. Скоринг: web + app, multiple devices (desktop, tablet, mobile), pattern categorization (modals, navigation, settings, etc.).

**Сейчас (май 2026):** `designvault.io` **301 redirect на screensdesign.com**. Контент скорее всего интегрирован или depreciated. Это **acquisition или consolidation** — оба продукта были в одной нише (curated UI library), и победил ScreensDesign со специализацией на iOS top apps.

**Что делать:**
- Если в roadmap/learning path упоминается Design Vault — обновить на ScreensDesign
- Если ты раньше платил за Design Vault — проверить subscription через support
- Не пытаться использовать `designvault.io` напрямую

### 1.2 Концепция «personal collected library» / swipe file

**Что это:** твоя личная **курируемая коллекция screenshots, patterns, references**, организованная под твои проекты и problem-classes.

**Origin:** копирайтерское понятие «swipe file» (Eugene Schwartz, 1960s) — collection of effective ads и patterns to study and adapt. В дизайне — same idea, для UI/UX patterns.

**Зачем nedeшь:** paid libraries (Mobbin, SaaSFrame, ScreensDesign) — generic. **Personal vault** — tailored:
- Только то, что **ты считаешь** хорошим (subjective curation = signal of taste)
- Tagged под **твои конкретные проекты** (не industry-wide categories)
- **Always available** offline / без subscription
- **Annotated** — твои заметки про why работает
- **Searchable** в твоём wording (не в чужой terminology)

**Senior-дизайнер vs junior:**
- Junior: использует только paid libraries, не имеет personal vault
- Mid: начал собирать ad-hoc, но без структуры
- **Senior: имеет 500-2000 screenshots в structured vault, использует ежедневно**

---

## 2. Scope и data

### 2.1 Что собирать в personal vault

**По типу контента:**
- Full-screen screenshots (apps, websites)
- Component-level screenshots (buttons, modals, forms)
- Interaction GIFs / videos (hover, animation, transitions)
- Copy snippets (CTA wording, error messages, microcopy)
- Email templates
- Landing page sections (hero, pricing, testimonials)
- Print collateral (если релевантно — packaging, posters)

**По проблемам (рекомендуемая taxonomy):**

```
PERSONAL VAULT TAXONOMY (suggestion)

States/
├── Empty state (no data)
├── Loading state
├── Error state
├── Success state
├── Permission/onboarding state
└── Paywall state

Forms/
├── Single field
├── Multi-step form
├── Address forms
├── Payment forms
├── Validation patterns
└── Form errors

Navigation/
├── Top nav (web)
├── Sidebar (web)
├── Bottom tab bar (mobile)
├── Hamburger menu
├── Breadcrumbs
└── Back/forward patterns

Pricing/
├── 3-tier comparison
├── Slider-based pricing
├── Per-seat pricing
├── Usage-based pricing
└── Annual vs monthly toggle

Onboarding/
├── Splash + welcome
├── Permissions request
├── Tutorial walkthrough
├── Account setup
├── First-task / activation
└── Re-engagement

CTAs/
├── Primary CTA (visual hierarchy)
├── Secondary CTA
├── Ghost CTA
├── Sticky CTA (mobile)
└── In-content CTA

Microcopy/
├── Button text
├── Error messages
├── Empty state copy
├── Help text
├── Confirmation dialogs
└── Toast notifications

Patterns/
├── Card layouts
├── Bento grids
├── Sidebar + main content
├── Master-detail
├── Tabbed interfaces
└── Accordion / disclosure

Visual/
├── Color palettes (custom screenshots)
├── Typography combinations
├── Iconography systems
├── Illustrations
├── Photography styles
└── Motion / animation
```

### 2.2 Уровень структурирования (3 tiers)

**Tier 1 — Inbox (firehose):**
- Just save anything you find interesting
- Не categorize в моменте
- Weekly review → move to Tier 2

**Tier 2 — Categorized (organized):**
- Move from Inbox into proper folders (state / form / pattern / etc.)
- Add 1-3 tags
- Add 1-line note: «why interesting»

**Tier 3 — Featured / Favorites (referenced often):**
- Top 10-20% items you reference repeatedly
- Pinned / starred
- Detailed annotation: full context, lessons, when to use

---

## 3. Pricing 2026 (tools для personal vault)

### 3.1 Recommended tools comparison

| Tool | Pricing | Best for | Limitation |
|------|---------|----------|------------|
| **Eagle** | $30 lifetime (one-time, Mac+Win) | Visual library, fast, offline-first | Local only, sync requires Dropbox |
| **Raindrop.io** | Free / $3-4/мес Pro | Bookmark + screenshot, web-focused | Less visual-first |
| **Mymind** | $7-12/мес | AI-curated, beautiful UI, on-device | Subscription, vendor-dependent |
| **Notion DB** | Free / $8-10/мес | Custom DB, rich text annotations | Slower for visual browsing |
| **Are.na** | Free / $7-9/мес Premium | Curated public/private channels | Less private-first |
| **Milanote** | Free / $10-13/мес | Visual mood-board style | Smaller community |
| **Pinterest** | Free | Massive visual archive | Privacy concerns, ads, trend-driven |
| **iCloud + Apple Notes** | Free (with Apple) | Quick capture iOS | Bad for tagging/search |
| **Local folder + Finder tags** | Free | Privacy, no vendor lock | Manual labour |

### 3.2 Recommendation для backend-dev → designer

**Apr 2026 рекомендация:** **Eagle ($30 lifetime)** + **Raindrop.io free** для web bookmarks.

**Why:**
- $30 one-time — нет recurring cost (vs $7-12/мес = $84-144/год)
- Local files (privacy, no vendor lock-in)
- Mac native, fast browsing 1000+ screenshots
- Tags + folders + smart filters
- Browser extension для quick capture
- Sync через Dropbox/iCloud если нужно multi-device

**Альтернатива если хочешь simplicity:** **Notion DB** (free для personal). Custom schema (image, category, tags, notes, source URL). Slower на 1000+ items, но достаточно для первых 6-12 мес.

### 3.3 Cost projection (10-week learning path)

| Setup | Cost | Pros | Cons |
|-------|------|------|------|
| Eagle one-time | $30 | Best long-term ROI | Initial setup time |
| Raindrop Pro × 3 мес | $9-12 | Сloud sync | Subscription |
| Notion free | $0 | Already in use | Slower visual browsing |
| Hybrid (Eagle + Raindrop free) | $30 total | Optimal | Two tools to maintain |

---

## 4. Когда использовать (use cases)

### 4.1 Когда personal vault > paid libraries

**Case 1 — Long-term projects:**
- Ты работаешь над travel/housing app на 6+ месяцев
- Нужны references по конкретным screen types regularly
- Personal vault сохраняет контекст между work-sessions

**Case 2 — Niche industry:**
- Mobbin / ScreensDesign не покрывают твою industry deeply
- Personal vault — твоя curated industry-specific library
- E.g. specific parts: «Russia-focused fintech UX», «Central Asia booking patterns»

**Case 3 — Pattern frequency:**
- Когда ты deals с одной проблемой (e.g. форма paywall) > 3 раз в год — выгоднее иметь свою curated коллекцию топ-20 примеров чем каждый раз искать

**Case 4 — Senior-track development:**
- Personal vault demonstrates **taste** в interview / portfolio
- Можешь показать 10 years of curation как proof of design literacy
- Без vault — only consume, не curate (junior signal)

### 4.2 Когда paid libraries > personal vault

- New project в unknown industry → broad survey нужен fast → Mobbin
- Time-pressured deliverable (дни, не недели) → paid library с готовыми filters
- Team coordination → shared subscription лучше, чем individual vaults

### 4.3 Optimal: combo

```
Discovery phase           → Mobbin / SaaSFrame / ScreensDesign (paid, broad)
   ↓
Identify standout examples → Save в personal vault (for future use)
   ↓
Build current project      → Reference both paid + personal vault
   ↓
Post-project              → Curate best examples из проекта в personal vault
```

---

## 5. Workflow practical

### 5.1 Setting up Eagle vault (1 hour, one-time)

1. Скачать Eagle (https://eagle.cool/), $30 lifetime license
2. Create vault: «Design References»
3. Setup folders по taxonomy (см. секцию 2.1)
4. Install browser extension (Chrome/Safari/Firefox)
5. Sync через Dropbox (опционально) для multi-device
6. Initial seed: import 50-100 references из existing screenshots / Mobbin saves

### 5.2 Daily capture workflow (2-5 min/day)

**Browsing context:**
- Increwzon competitor app → screenshot → Eagle browser extension → tag
- Reading design Twitter / blog → Eagle (or Raindrop)
- Mobbin / SaaSFrame finding → screenshot + save в Eagle (paid library = research, vault = curated)

**Capture template:**
- Screenshot
- Source URL (auto by extension)
- 1-3 tags
- 1-line note: «hero with video bg, kept text minimal — works because…»

### 5.3 Weekly review (15 min, Sunday)

1. Open Eagle → folder «Inbox»
2. Move each item to proper category
3. Add tags & note (if not done в моменте)
4. Mark top 3 of week as «featured»
5. Delete duplicates / weak items

### 5.4 Project-start workflow

**Before starting new project (e.g. travel app):**
1. Eagle → search «travel» / «booking» / «hotel»
2. Browse существующие refs → identify top 5-10 most relevant
3. Pin/feature эти для quick reference во время проекта
4. Open Eagle сбоку во время Figma work

### 5.5 Curation strategy (tactical)

**Save criteria — что попадает в vault:**
- Solves a problem you might have **в будущем**
- Represents **innovation** — pattern you haven't seen before
- Counter-example — bad design that's instructive
- High-quality execution даже если паттерн common (бенчмарк)

**НЕ сохранять:**
- «Beautiful but generic» (Dribbble shots без контекста)
- Already в vault (duplicate check)
- Не имеет lesson value
- Hype-driven (что-то trendy этой неделе, забудется через месяц)

**Quality > quantity:** 500 хорошо-curated screenshots > 5000 random saves.

---

## 6. Limitations / caveats

### 6.1 Time investment

**Initial setup:** 1-2 hours
**Daily capture:** 2-5 min
**Weekly review:** 15 min
**Annual cleanup:** 2-3 hours (delete dated, re-categorize)

**Total annual:** ~30-50 hours. Это инвестиция, не free.

**ROI threshold:** ~1 год регулярного использования. Если работаешь над design < 6 мес/year — vault может быть overkill, paid library достаточно.

### 6.2 Tool lock-in risk

- Eagle uses proprietary format → migration painful
- Notion → can export markdown, but image links могут break
- Raindrop → standard bookmark export

**Mitigation:** keep raw screenshot files в plain folder отдельно от tool's library. Tool — index, raw — backup.

### 6.3 Curation bias

- Что ты curate отражает **твой текущий taste**
- Через 2 года, твой taste эволюционирует — старые saves могут feel dated
- **Solution:** quarterly review featured items, prune outdated

### 6.4 No conversion / metrics data

- Personal vault contains visuals — не «works» / «doesn't work» evidence
- Don't assume saved = effective
- Пара visuals с reading про conversion (growth.design, marketingexamples.com) → лучше curation

### 6.5 Privacy / IP concerns

- Screenshots competitors' products → legal grey area
- В личном vault — defensible (research / education)
- В public sharing → never без attribution + permission

### 6.6 Not a substitute for paid libraries

- Personal vault =depth + relevance
- Paid libraries = breadth + freshness
- Both нужны для serious work

---

## 7. Travel/housing app applicability

### 7.1 Что собирать в vault для travel/housing проекта

**Critical для travel:**
- Map-based search UI (Airbnb, Booking, Hopper)
- Property detail page (hero photos, amenities, reviews, dates)
- Reviews display (rating breakdown, photo reviews, host responses)
- Pricing transparency (taxes, fees, total)
- Date pickers (range selection, calendar UI)
- Host/guest messaging interface
- Booking confirmation screens
- Cancellation/refund flows

**Critical для housing/rental:**
- Long-term rental search (different from short-stay)
- Application/screening flows (background check, income verification)
- Lease signing UI
- Maintenance request flows
- Rent payment screens

### 7.2 Initial vault seeding для travel/housing (1-2 hours)

**Step 1 — Capture from паидных libs:**
1. Mobbin → category «Travel» → top 30 screenshots → save в Eagle
2. ScreensDesign → Airbnb, Booking, Hopper, Vrbo full flows → capture key screens
3. Pinterest → search «booking app UI» → 20-30 saves

**Step 2 — Capture from live apps:**
4. Install Airbnb, Booking, Hopper, Vrbo, Hilton apps на телефон
5. Use → screenshot ключевых screens (search, detail, booking, confirmation)
6. AirDrop / sync → import в Eagle с tag «captured-from-app»

**Step 3 — Capture from web:**
7. airbnb.com, booking.com, vrbo.com → full page screenshot tools (Eagle has built-in)
8. Save landing, search results, listing detail, checkout

**Step 4 — Domestic/regional context:**
9. Capture Russian/CIS apps (Avito, Cian, Yandex Travel) если релевантно для проекта
10. Capture niche / innovative ones (Hipcamp, Hotel Tonight, Headout)

**Output:** 100-150 screenshots ready для project-start reference.

### 7.3 Vault as differentiator для portfolio

**Senior-level signal:** в case study можно показать:
- «Перед началом дизайна я собрал 80 references из 12 travel apps»
- Screenshot of vault или curated mood-board
- Justification: «Я выбрал patterns X, Y, Z потому что…»

Это demonstrates **research rigor** — отличает senior от junior, который сразу прыгает в Figma.

---

## Further reading

- [Eagle.cool — main library tool](https://eagle.cool/) — рекомендуемый tool для personal vault
- [Raindrop.io — bookmark + screenshot](https://raindrop.io/) — альтернатива для web-heavy capture
- [Are.na — curated channels](https://www.are.na/) — public/private curation, design community
- [Mymind — AI-organized memory](https://mymind.com/) — AI-driven categorisation, premium UX
- [Eugene Schwartz — Breakthrough Advertising](https://www.amazon.com/Breakthrough-Advertising-Eugene-Schwartz/dp/0887232981) — origin of «swipe file» concept
- Книга «Steal Like an Artist» — Austin Kleon (про curation as creative practice)
- ScreensDesign acquisition of Design Vault — нет official press release (inferred from 301 redirect)

## Cross-references

- `./screenlane_screensdesign.md` — где Design Vault теперь живёт (merged)
- `./mobbin_deep_dive.md` — paid library как complement vault
- `./saasframe_landing_marketing.md` — для SaaS-context curation
- `../11_practice_workflow/daily_process.md` — daily routines включая capture habits

## Changelog

- 2026-05-03 — создан. Зафиксирован статус Design Vault как merged into ScreensDesign; концепция переориентирована на personal vault practice
