# 10 — Pattern Libraries: Aggregated Index

## TL;DR

17 pattern libraries в одном месте — catalog без deep-dive (deep-dives живут в `../08_reference_libraries/`). Категории: **mobile UI** (Mobbin, Page Flows, UX Archive, Pttrns, Refero, Screenlane), **web/landing** (Land-book, Lapa Ninja, Httpster, SiteInspire, Awwwards, SaaSFrame, Nicelydone), **mixed/community** (Behance, Dribbble), **AI/new** (Banani — design-from-prompt). Pricing — от $0 (Httpster, Lapa free, Behance) до $40/mo (Mobbin Pro). Senior strategy: build personal swipe file (Notion/Raindrop) **с context tags**, не collect ссылки. Used правильно — pattern libraries = research shortcut. Used wrong — endless scrolling, paralysis. Apr 2026 trend: AI-augmented search (Refero v4 added AI 2025), но curation все же manual для top services.

---

## 1. Зачем нужны pattern libraries

**Backend-параллель:** Stack Overflow + GitHub trending для design. Не reinvent button states / onboarding flows / empty states — найди как делают другие, стилизуй своё.

**3 use cases для middle/senior:**

1. **Pattern reference** — "как X делают onboarding для finance app?" → Mobbin filter → 50 examples → распознать pattern
2. **Design crit** — "наш checkout vs top 10 e-commerce" — visual comparison готов за 30 минут
3. **Stakeholder pitching** — "вот как Notion / Linear делают это, мы можем адаптировать" — convince non-design stakeholders проще с visual evidence

**Что pattern libraries НЕ дают:**
- Не show **why** — только что (visual). For "why" → NN/g, A List Apart, books
- Не show **failure modes** — только успешные. Rare to see "we tried X, failed, switched to Y"
- Не show **performance/business metrics** — selected for visual quality, не conversion data

---

## 2. Полный catalog — 17 libraries

### Tier 1: Premium mobile/web (paid, ~$10-40/mo)

| Library | URL | Focus | Pricing apr 2026 | Deep-dive |
|---------|-----|-------|------------------|-----------|
| **Mobbin** | [mobbin.com](https://mobbin.com) | Mobile + web, 100K+ screens, top apps | Free tier; Pro ~$8-12/mo annual | `../08_reference_libraries/mobbin_deep_dive.md` |
| **Page Flows** | [pageflows.com](https://pageflows.com) | Video user flows (annotated) | $40/mo or $300/yr | `../08_reference_libraries/page_flows_user_journeys.md` |
| **Refero** | [refero.design](https://refero.design) | Web + iOS, AI search v4, 6K+ flows | Free tier; Pro ~$12/mo annual | `../08_reference_libraries/refero_research_tool.md` |
| **UX Archive** | [uxarchive.com](https://uxarchive.com) | Mobile flows, top apps | Free tier; Pro ~$5-10/mo | `../08_reference_libraries/ux_archive_pattern_repo.md` |
| **Nicelydone** | [nicelydone.club](https://nicelydone.club) | SaaS UI patterns | $9.99/mo or $89/yr | `../08_reference_libraries/nicelydone_saas_patterns.md` |
| **SaaSFrame** | [saasframe.io](https://www.saasframe.io) | SaaS landing + product UI | Free tier; Pro ~$14/mo | `../08_reference_libraries/saasframe_landing_marketing.md` |
| **Screenlane / ScreensDesign** | [screenlane.com](https://screenlane.com) | Mobile UI updates by app | Free; some premium | `../08_reference_libraries/screenlane_screensdesign.md` |

### Tier 2: Free / community

| Library | URL | Focus | Pricing |
|---------|-----|-------|---------|
| **Awwwards** | [awwwards.com](https://www.awwwards.com) | Award-winning websites, judged daily | Free browse; submission paid | `../08_reference_libraries/awwwards_design_curation.md` |
| **Land-book** | [land-book.com](https://land-book.com) | Curated landing pages, daily updates | Free |
| **Lapa Ninja** | [lapa.ninja](https://www.lapa.ninja) | 3000+ landing pages, conversion-focused | Free |
| **Httpster** | [httpster.net](https://httpster.net) | Minimal/typography-driven sites | Free |
| **SiteInspire** | [siteinspire.com](https://www.siteinspire.com) | Curated web design, clean filtering | Free |
| **Pttrns** | [pttrns.com](https://www.pttrns.com) | Mobile UI patterns (iOS focus) | Free tier; Pro ~$15/mo |
| **Behance** | [behance.net](https://www.behance.net) | Adobe portfolio platform, all design types | Free | `../08_reference_libraries/dribbble_behance_caveats.md` |
| **Dribbble** | [dribbble.com](https://dribbble.com) | Designer portfolio shots, often non-functional | Free; Pro $5/mo | `../08_reference_libraries/dribbble_behance_caveats.md` |

### Tier 3: AI-native / experimental

| Library | URL | Focus | Pricing apr 2026 |
|---------|-----|-------|------------------|
| **Banani** | [banani.co](https://banani.co) | AI-generated UI from prompts (2024+) | Free tier + paid |
| **InspoAI** | [inspoai.io](https://www.inspoai.io) | AI-curated design inspiration | Free tier |

### Tier 4: Vault / archived

| Library | URL | Focus |
|---------|-----|-------|
| **Design Vault** | [design-vault.co](https://design-vault.co) | Web app UI screens, organized | Curated free | `../08_reference_libraries/design_vault_collected.md` |

---

## 3. Pricing comparison matrix (apr 2026)

| Library | Free tier | Paid | Annual deal | Best for |
|---------|-----------|------|-------------|----------|
| Mobbin | Yes (limited filters) | $8-12/mo | $96-144/yr | Mobile-first product designers |
| Page Flows | No | $40/mo | $300/yr | Flow study, videos preferred |
| Refero | Yes | $12/mo | $144/yr | Web + iOS, AI search early adopter |
| UX Archive | Yes | $5-10/mo | $60-120/yr | Mobile-only, budget option |
| Nicelydone | No (preview) | $9.99/mo | $89/yr | SaaS specifically |
| SaaSFrame | Yes | $14/mo | $168/yr | SaaS landing + product |
| Screenlane | Yes | $5/mo (premium) | ~$60/yr | App update tracking |
| Pttrns | Yes (limited) | $15/mo | $180/yr | iOS-only deep |
| Awwwards | Yes | N/A | N/A | Web-only, award context |
| Land-book | Yes | N/A | N/A | Landing pages only |
| Lapa Ninja | Yes | N/A | N/A | Landing pages, conversion |
| Httpster | Yes | N/A | N/A | Minimal/typography aesthetic |
| SiteInspire | Yes | N/A | N/A | Curated web, clean UX |
| Behance | Yes | N/A | N/A | Browse portfolios |
| Dribbble | Yes | $5/mo Pro | $60/yr | Inspiration shots, careful w/ pure aesthetics |
| Banani | Yes | Paid | TBD | AI-generated UI experimentation |
| Design Vault | Yes (curated) | N/A | N/A | Web app UI screens |

**Total ecosystem cost if all-Pro:** $90-150/mo (~$1500/yr). **Realistic budget:** 2-3 paid services = $30-50/mo.

---

## 4. When to use which

### Mobile app design / refresh
**Primary:** Mobbin (broadest), UX Archive (free baseline), Pttrns (iOS deep)
**Secondary:** Screenlane для tracking app updates

### Landing page design
**Primary:** Land-book (curated taste), Lapa Ninja (conversion focus)
**Secondary:** SaaSFrame, Awwwards (premium aesthetic)

### Web app / SaaS product UI
**Primary:** Nicelydone (SaaS-specific), SaaSFrame, Refero
**Secondary:** Design Vault, Mobbin web section

### User flow study (multi-step)
**Primary:** Page Flows (videos), UX Archive (mobile flows), Refero (added flows v4)

### Visual aesthetic / inspiration mood
**Primary:** Awwwards, Land-book, Httpster, SiteInspire
**Caveat:** for inspiration only, not product patterns

### Competitive analysis
**Primary:** Mobbin (filter by company), Refero (curated brands)

### Edge case patterns (empty states, errors, loading)
**Primary:** Mobbin (filter by pattern type), Pttrns

### Onboarding study
**Primary:** UX Archive (organised by flow), Mobbin (large library)

---

## 5. Senior strategy: building personal swipe file

**Problem:** subscribe ко всем services → 100K+ examples → paralysis. Browse → find nothing → forget.

**Solution: structured personal swipe file.**

### Tooling

**Option A: Notion / Notion-like**
- Database с fields: Pattern, Source URL, Screenshot, Tags (industry, pattern type, why I saved), Date
- Filter by tags
- Cost: Notion free tier sufficient

**Option B: Raindrop.io**
- Bookmark manager with tags + screenshots
- $3/mo Pro для full-text search
- Better for URL-collection mindset

**Option C: Eagle (mac, $30 one-time)**
- Designer-specific, image-organising
- Tags + folders + boards
- Recommended если visual-first

**Option D: Figma libraries**
- Drag screenshots into Figma board
- Group by topic
- Annotate with sticky notes
- Cost: Figma free tier

### What to save

Save with **why-context**:

```
[Screenshot]
- Source: Mobbin / Linear / 2025-12-01
- Pattern: Empty state for new project
- Why saved: "Concise illustration + 2 actions + helpful text"
- Tags: empty-state, b2b, illustration, micro-copy
- Use trigger: "next time I design empty state for B2B SaaS"
```

### What NOT to save

- "Looks cool" without articulated reason → endless cluttered file
- Marketing screenshots for product UI use → wrong context
- One-off clever ideas you'll never replicate → bookmark instead
- Trends that won't stick (skeuomorphism revival, etc.) → wait 6 months

### Maintenance

- Review monthly: delete saves that no longer serve
- Tag consistently: choose 8-10 master tags, не 50 unique
- Promote favourites: "best practices folder" for top 20

**Backend-параллель:** swipe file ≈ private GitHub of code snippets. Curate, не hoard.

---

## 6. Workflow: how to actually find what you need

### Bad workflow
1. Random scroll on Dribbble for 2 hours
2. Save 30 things you'll never look at
3. Forget what you found
4. Start design from blank canvas anyway

### Good workflow
1. **Define exact pattern** — "B2B SaaS empty state, no items, encouraging next action"
2. **Choose 1-2 most relevant libraries** — Mobbin (search "empty state") + Nicelydone (B2B filter)
3. **Spend 20 minutes max** — collect 5-7 examples
4. **Identify common elements** — "all have illustration + CTA + secondary action"
5. **Identify divergences** — "some have humor, some are formal"
6. **Choose direction** — "I'll go formal, illustrated"
7. **Reference 2-3, не copy** — sketch own version

### Time-boxing

Set timer:
- Quick reference: 15 минут
- Pattern study: 45 минут
- Competitive analysis: 90 минут (one-time per project)

If you exceeded: stop and design with what you have.

---

## 7. Curation quality — comparison

| Library | Curation level | Refresh rate | Editorial bias |
|---------|---------------|--------------|----------------|
| Mobbin | Auto-captured + categorised | Daily, automated | Top apps only (popular) |
| Page Flows | Manual + annotated | Monthly | Quality > quantity |
| Refero | Manual + AI-augmented | Weekly | Industry diverse |
| UX Archive | Manual | Monthly | Mobile, US-centric |
| Nicelydone | Manual | Weekly | SaaS-focused |
| SaaSFrame | Manual | Weekly | SaaS marketing + product |
| Awwwards | Crowd + jury voted | Daily | Innovative > usable |
| Land-book | Manual | Daily | Aesthetic-focused |
| Lapa Ninja | Auto + manual | Daily | Conversion + landing focus |
| Httpster | Manual | Weekly | Minimal/typography aesthetic |
| SiteInspire | Manual | Daily | Clean, restrained |
| Pttrns | Manual | Weekly | iOS-focused |
| Behance | User-uploaded | Continuous | Self-promotional bias |
| Dribbble | User-uploaded | Continuous | Aesthetic > functional |

**Key insight:** Mobbin/Page Flows/Refero — production-quality patterns. Behance/Dribbble — aesthetic shots, often non-functional concepts. Use accordingly.

---

## 8. Library categorization by domain

### Mobile-first
Mobbin, Page Flows, UX Archive, Pttrns, Screenlane

### Web/SaaS-first
Nicelydone, SaaSFrame, Design Vault, Refero (mixed)

### Landing/marketing pages
Land-book, Lapa Ninja, SaaSFrame (overlap)

### Aesthetic/award-driven
Awwwards, SiteInspire, Httpster

### Community/portfolio
Behance, Dribbble

### Experimental/AI
Banani, InspoAI

---

## 9. Caveats per library

### Mobile/web premium
- **Mobbin** — пропускает emerging apps (focus top 1000), может miss innovative startups
- **Page Flows** — small library, high quality. Limit ~200 flows total
- **Refero** — younger product, smaller library vs Mobbin

### Free
- **Awwwards** — innovation > usability. "Site of the day" often unusable
- **Dribbble** — aspirational shots, не production. Beautiful UI rarely works as functional product
- **Httpster** — restrictive aesthetic (minimal only)

### Community
- **Behance** — Adobe-owned, biased к Adobe-tool projects. Quality variable
- **Dribbble** — pure inspiration, not patterns. Don't copy directly

### AI
- **Banani** — apr 2026 still experimental. Output quality variable

---

## 10. Subscription decision tree

```
Are you mobile-product designer?
├── Yes → Mobbin Pro (most ROI)
│         + Free: UX Archive, Pttrns
│
Are you SaaS web designer?
├── Yes → Nicelydone OR SaaSFrame ($10-14/mo)
│         + Free: Awwwards, Land-book
│
Are you landing page focused?
├── Yes → Land-book + Lapa Ninja (free) often enough
│         Optional: SaaSFrame если SaaS specifically
│
Mixed product designer (web + mobile)?
├── Yes → Refero ($12/mo) covers both
│         + Free: Awwwards, Behance browsing
│
Just starting / budget = $0?
├── Yes → Free tier of Mobbin + Land-book + Lapa Ninja
│         Add 1 paid после месяца regular use
│
Studying user flows specifically?
├── Yes → Page Flows ($40/mo) — pricey but unique
│         Or wait until specific project requires
```

**Recommendation для middle-level:** start free (Mobbin free + Awwwards + Land-book + Lapa Ninja). Add 1 paid после 2 months когда понимаешь where gap.

---

## 11. Red flags при использовании

- **«Subscribe ко всем»** — $1500/year + paralysis. Pick 1-2 paid
- **«Browse без цели»** — endless scroll = wasted time. Define query first.
- **«Copy directly»** — pattern libraries — для inspiration + understanding, не source code. Always design own
- **«Pattern works on Mobbin → works в моём product»** — context matters. Banking app pattern может fail в consumer app
- **«Trends > research»** — pattern libraries show what's popular, не what works. NN/g for what works
- **«Save без context»** — saved screenshots без tags — useless within 3 months. Tag at save time
- **«AI search → best result»** — AI search assists, не decides. Human judgement still needed
- **«Skip library because subscription»** — many free tiers sufficient for occasional use. Don't gatekeep yourself
- **«Dribbble = production reference»** — Dribbble = aspirational art, often non-functional. Reference for vibe, не functionality

---

## 12. Further reading

- [Mobbin](https://mobbin.com/) — top mobile + web pattern library
- [Page Flows](https://pageflows.com/) — video user flows
- [Refero](https://refero.design/) — web + iOS with AI search
- [UX Archive](https://uxarchive.com/) — free mobile flows
- [Nicelydone](https://nicelydone.club/) — SaaS UI specifically
- [SaaSFrame](https://www.saasframe.io/) — SaaS landing + product
- [Awwwards](https://www.awwwards.com/) — web design awards
- [Land-book](https://land-book.com/) — curated landing pages
- [Lapa Ninja](https://www.lapa.ninja/) — landing page library
- [Httpster](https://httpster.net/) — typography-driven minimal
- [SiteInspire](https://www.siteinspire.com/) — curated web design
- [Pttrns](https://www.pttrns.com/) — iOS UI patterns
- [Screenlane](https://screenlane.com/) — app UI updates
- [Behance](https://www.behance.net/) — Adobe portfolios
- [Dribbble](https://dribbble.com/) — designer shots
- [Banani](https://banani.co/) — AI UI generation
- [Design Vault](https://design-vault.co/) — web app UI catalog
- [Eagle app](https://eagle.cool/) — visual asset organiser ($30 one-time)
- [Raindrop.io](https://raindrop.io/) — bookmark manager with images

---

## Cross-references
- `../08_reference_libraries/` — deep-dives на каждый из top 9 libraries
- `../08_reference_libraries/mobbin_deep_dive.md` — primary mobile reference
- `../08_reference_libraries/dribbble_behance_caveats.md` — почему careful с этими
- `./key_authors_thought_leaders.md` — designers за curated content
- `./designer_blogs_to_follow.md` — alternatives к pattern libraries для inspiration

## Changelog
- 2026-05-03 — создан
