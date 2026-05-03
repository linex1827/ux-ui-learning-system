# UX Archive — «GitHub for UX Patterns» (2026-05-03)

## TL;DR

UX Archive ([uxarchive.app](https://www.uxarchive.app/)) — pattern library с **organisation-first** подходом, позиционируется как «GitHub for UX patterns»: nested folders, version history, forking, public/private patterns. Не competitor Mobbin/Page Flows по содержимому — **дополнение** для **personal pattern repository**. Free tier работающий (3 private patterns + unlimited public). Plus $7/мес снимает private limit + adds downloads. Pro $12/мес добавляет team workspace. История: оригинальный uxarchive.com (Waldo) — мобильный flow library — был sunset'нут после acquisition Tricentis (2024-2025); **uxarchive.app — отдельный, новый product** на той же концепции, но с repository-organisation focus.

---

## 1. Что это (overview)

### 1.1 Текущий UX Archive (uxarchive.app — primary)

**Концепция:** instead of «browse a centralized library» (Mobbin model), UX Archive предлагает **personal/team workspace**, где ты сам curate-ишь patterns в hierarchical structure.

```
UX Archive workspace (analogy: GitHub repo)
├── Repositories          ← top-level pattern collections
│   ├── Folders            ← unlimited nesting
│   │   ├── Patterns       ← screenshots + annotations
│   │   └── Forks          ← duplicate from другой repo
│   └── Snapshots          ← immutable history (как git commits)
└── Public profile         ← share patterns с community
```

**Use case:** аналог personal Notion/Obsidian для UX research, но с native UX-pattern primitives.

### 1.2 История (важная — много confusion)

```
2018-2024:    uxarchive.com — Waldo's mobile flow library
              (популярная free resource, iOS-focus, animated flows)
2024-2025:    Waldo поглощён Tricentis → uxarchive.com sunset
              (URL → www.tricentis.com)
2025+:        uxarchive.app — new product, repository-style organisation
              (отдельный team, не наследник original)
```

**Почему важно:** многие гайды ссылаются на старый uxarchive.com. На май 2026 это **dead link** (redirect на Tricentis). Новый uxarchive.app — другой product с другой моделью.

### 1.3 Two layers: workspace + community

- **Workspace** — твоё personal/team pattern repository
- **Community** — public profiles, public patterns, engagement insights (likes, views, forks)

Это hybrid: personal tool **+** social design platform. Closest analogy: Are.na для дизайнеров.

---

## 2. Scope и data (numbers)

На май 2026 (по uxarchive.app):

| Метрика | Значение | Примечание |
|---------|----------|------------|
| Total patterns | Не указано | Community-driven, growing |
| User count | «UX pros joined» (no exact number) | Пока маленький community |
| Pattern types | Unlimited | User-defined organisation |
| Folder nesting | **Unlimited** | Hierarchy без limits |
| Snapshot history | **Yes (immutable)** | Track design evolution |
| Forking | **Yes** | Duplicate repos/folders |
| Public sharing | **Yes (free tier)** | Personal public profile |

**Key technical features:**

- **Immutable snapshot history** — как git commits, никогда не теряется prior version
- **Smart forking** — дублируй repo или specific folder одной кнопкой
- **Engagement Insights** — views, likes, forks tracking (для public patterns)
- **Original quality downloads** (Plus tier)

**Что НЕ имеет (важно):**

- ❌ Pre-built library из top-apps (как Mobbin)
- ❌ Video recordings (как Page Flows)
- ❌ MCP/AI integration (как Refero)
- ❌ Search across community patterns (только своя workspace)

---

## 3. Pricing 2026

**Источник:** [uxarchive.app](https://www.uxarchive.app/) (verified май 2026).

| Tier | Цена | Что входит |
|------|------|------------|
| **Free** | $0/мес | Unlimited public patterns, **3 private patterns max**, personal public profile |
| **Plus** | **$7/мес** ($84/year) | + Unlimited private patterns, **original quality downloads**, pattern forking |
| **Pro** | **$12/мес** ($144/year) | + Team workspace, advanced analytics, **SSO**, priority support — **«Coming soon»** label на май 2026 |

**Pricing positioning:**

```
UX Archive Plus:    $84/year   ← cheapest «full access» pattern tool
Page Flows annual:  $99/year   ← +video, +annotations
Refero Pro:         $120/year  ← +AI/MCP, +130K screens
Mobbin Pro:         $168/year  ← industry default, +600K screens
```

**Verdict:** UX Archive — самый дешёвый, но это **не one-stop pattern library**. Это **personal organisation tool** + access к community patterns.

---

## 4. Когда использовать (use cases)

### 4.1 Когда UX Archive >> Mobbin/Page Flows

| Сценарий | Почему UX Archive |
|----------|-------------------|
| **Хочу структуру** для своих saved references | Folders, hierarchy, versioning — Mobbin даёт только flat collections |
| **Track design evolution** competitor'a | Snapshot history фиксирует, как Booking.com меняется во времени |
| **Team pattern library** для своей дизайн-системы | Pro tier (coming soon) поддерживает team workspaces |
| **Share personal collection** community | Public profile + engagement insights |
| **Fork существующий pattern set** | Reuse community curation как стартовая точка |
| **Bootstrap budget** | $7/мес — cheapest paid pattern tool |

### 4.2 Когда UX Archive НЕ нужен

- Хочу **готовую** library — UX Archive нужно curate самому
- Нужно **video flows** — нет
- Использую **Claude Code daily** — нет MCP
- Нужно **много apps** — community маленький, contribution шаткий
- **Travel/housing specific** — нет critical mass патернов в этой нише

### 4.3 Best combination

UX Archive — **complement, не replacement**:

```
Mobbin (browse/discover)  → save 30-50 patterns в Mobbin collections
                          → port критичные в UX Archive с annotations
                          → snapshot к week 5, к week 10 (track evolution)
                          → share public как portfolio piece
```

---

## 5. Workflow practical (как backend-dev'у применить)

### 5.1 Personal knowledge base setup

**Аналогия:** UX Archive — это **`~/dotfiles` для UX patterns**. Backend-dev уже знает value persistent personal config — здесь то же для design references.

**Recommended structure для travel project:**

```
UX Archive workspace
└── Repository: «Travel/Housing App Design System»
    ├── 00_principles
    │   ├── DLS (Airbnb Design Language System) — references
    │   └── Material 3 components используемые в travel
    ├── 01_search_and_discovery
    │   ├── Map+List toggle patterns (8 examples с annotations)
    │   ├── Filter sheet variations (12 examples)
    │   └── Search results card layouts (15 examples)
    ├── 02_property_detail
    │   ├── Photo gallery patterns
    │   ├── Amenities display
    │   ├── Reviews integration
    │   └── Trust signals
    ├── 03_booking_flow
    │   ├── Date picker variations
    │   ├── Guest count UX
    │   ├── Payment methods
    │   └── Cancellation policy display
    ├── 04_post_booking
    │   └── Trip management screens
    ├── 05_anti_patterns
    │   ├── Dark patterns observed (Booking urgency abuse)
    │   └── Accessibility failures
    └── snapshots/
        ├── 2026-05-03_initial
        ├── 2026-06-15_post_research_phase
        └── 2026-07-20_capstone_complete
```

### 5.2 Daily/weekly workflow

```
Daily (5 мин):
  - Mobbin browse → mark 1-3 patterns
  - UX Archive: open repo → add to relevant folder
  - 1 sentence annotation: «Why interesting / what extracting»

Weekly snapshot (15 мин):
  - Review folder structure
  - Reorganize если нужно
  - Snapshot current state
  - Optional: share update на personal public profile

Monthly review (1 час):
  - Review snapshots — что изменилось в industry?
  - Fork interesting community patterns
  - Update annotations с insights from learning
```

### 5.3 Forking workflow

```
1. Browse community public patterns
2. Find «Booking Apps Inspiration» repo (hypothetical user-shared)
3. Fork → теперь это твой repo
4. Edit, add своё, snapshot
5. Build на community foundation, не with-the-zero
```

Это **GitHub-style** workflow для design — backend-dev'у это intuitively familiar.

### 5.4 Anti-pattern: «UX Archive как Mobbin»

**WRONG:** «открою UX Archive, чтобы посмотреть, как Booking.com делает paywall»

**RIGHT:** «открою Mobbin, найду 12 paywall patterns, лучшие 5 сохраню в свой UX Archive с annotations о context для своего travel app»

UX Archive — **secondary tool** в research workflow. **Primary** — Mobbin/Page Flows/Refero.

---

## 6. Сравнение с альтернативами

| Аспект | UX Archive | Mobbin | Page Flows | Refero | Nicelydone | Are.na |
|--------|-----------|--------|------------|--------|------------|--------|
| **Pre-built library** | ❌ (community only) | **600K screens** | 79K screens | 130K screens | 224K SaaS | ❌ (user-curated) |
| **Personal organisation** | **Unlimited folders** | Flat collections | Bookmarks | Collections | Tags | **Channels nested** |
| **Versioning/snapshots** | **Yes (immutable)** | — | — | — | — | — |
| **Forking** | **Yes** | — | — | — | — | — |
| **Public profiles** | **Yes** | — | — | — | — | **Yes** |
| **Team workspace** | Pro «coming soon» | Team plan | Team plan | Business | — | Premium |
| **Pricing/year** | **$84 / $144** | $168 | $99 | ~$120 | Free + paid | $5/мес Premium |
| **Best for** | **Personal pattern repo, organisation** | Industry research | Video flows | AI workflow | SaaS | Generic mood boards |

**vs Are.na (closest competitor):**
- Are.na — generic visual organisation tool (любой visual, не только UX)
- UX Archive — UX-specific primitives (patterns, flows, design systems)
- Are.na стоит $5/мес Premium, UX Archive $7/мес Plus
- Если ты не дизайнер — Are.na достаточно. Если дизайнер — UX Archive UX-specific value justifies $2 difference.

---

## 7. Limitations / red flags

### 7.1 Объективные ограничения

- **Community small** — на май 2026 «UX pros joined» без exact numbers (likely <10K). Mobbin community несравненно больше.
- **No pre-built library** — стартуешь с пустого workspace. Всё надо populate самому.
- **«Pro coming soon»** — team features не released на май 2026. Если нужно team — пока ждать.
- **No mobile app** — только web (на момент написания). Capture с iOS неудобный.
- **No browser extension** — для save-to-archive надо вручную upload screenshots.

### 7.2 Brand confusion risk

- Старый uxarchive.com (Waldo) — **dead** на май 2026
- Новый uxarchive.app — новый product, не наследник
- Many guides/lists ссылаются на старый — verify URL перед использованием

### 7.3 Workflow red flags

- **Curation labor high** — нужно дисциплинированно populate-ить, иначе пустой workspace
- **Search ограничен** — только в твоём workspace, не cross-community
- **No bulk import** — нельзя массово импортнуть из Mobbin saved
- **Engagement metrics могут drive vanity-curation** — оптимизация под likes ≠ optimization для собственного learning

### 7.4 Vendor risk

- New company (uxarchive.app launched 2025), young team
- No public funding announcements
- Risk закрытия выше чем у Mobbin/Page Flows
- **Mitigation:** regular export своих patterns (если export feature available)

---

## 8. Travel/housing app applicability (это user's project)

UX Archive для travel project — **valuable как personal organisation layer**, не как primary research source.

### 8.1 Use case в 10-week curriculum

**Week 1-2 (visual fundamentals):**
- Setup UX Archive workspace
- Create initial repo structure (см. 5.1)
- Populate с initial 10-20 patterns from Mobbin

**Week 3-6 (typography, color, design systems):**
- Add design system references (Airbnb DLS, Material 3)
- Add color palette references
- Snapshot к концу week 6

**Week 7-8 (UX flows + AI):**
- Heavy population: research booking flows
- Annotations с insight «почему этот pattern» (a la NN/g critique)
- Fork community travel-inspiration repos если найдутся

**Week 9-10 (capstone):**
- Final snapshot с complete reference library
- Share public profile = portfolio piece
- Recruiters/mentors могут видеть твой research depth

### 8.2 Capstone deliverable как UX Archive public profile

Уникальное преимущество для backend-dev'а в transition:

```
Portfolio piece 1: Figma design files (project deliverable)
Portfolio piece 2: UX Archive public profile с annotated reference library
                   (показывает research depth + design literacy)
Portfolio piece 3: Case study writeup
```

Это **rare** — большинство transitioning designers не показывают research depth visibly. UX Archive public profile = «GitHub commit history для design literacy».

### 8.3 Snapshots как progress documentation

```
Snapshot week 1:  «Initial inspiration capture, 23 patterns»
Snapshot week 5:  «Post-research-phase, 89 patterns с annotations»
Snapshot week 10: «Capstone complete, 156 patterns + own design system»

= visible learning trajectory для interviewers
```

### 8.4 Когда UX Archive НЕ для travel project

- Если bootstrap budget tight ($7/мес = $84 на 10 недель = $21 — fine)
- Если уже используешь Notion/Obsidian heavily для UX notes (overlap)
- Если предпочитаешь private learning (UX Archive optimized для public sharing)

---

## Further reading

- [UX Archive (uxarchive.app)](https://www.uxarchive.app/) — current site, май 2026
- [UX Archive — original (Prototypr)](https://prototypr.io/toolbox/uxarchive) — historical context (старый Waldo)
- [UX Archive on Product Hunt](https://www.producthunt.com/posts/uxarchive-2) — original Waldo launch (2018)
- [Are.na for designers](https://www.are.na/) — closest non-UX-specific alternative
- [GitHub for designers — concept analysis (Smashing)](https://www.smashingmagazine.com/) — search «design pattern repository»

## Cross-references

- [`./mobbin_deep_dive.md`](./mobbin_deep_dive.md) — primary research source, UX Archive — organisation layer
- [`./page_flows_user_journeys.md`](./page_flows_user_journeys.md) — video flows для save-to-archive
- [`./refero_research_tool.md`](./refero_research_tool.md) — AI-augmented альтернатива research
- [`./nicelydone_saas_patterns.md`](./nicelydone_saas_patterns.md) — SaaS-specific complement
- [`../01_foundation/ux_ui_tools_landscape_2026.md`](../01_foundation/ux_ui_tools_landscape_2026.md) — карта 11 слоёв, UX Archive в L0
- [`../03_ux_design/interaction_patterns.md`](../03_ux_design/interaction_patterns.md) — патерны для каталогизации в UX Archive

## Changelog

- 2026-05-03 — создан
