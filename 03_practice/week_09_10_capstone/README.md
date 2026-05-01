# Week 9-10 — Capstone Project

> **Goal:** ship middle-уровневый travel/housing продукт с case study. Финал → копируется в `05_portfolio/capstone_<slug>/`.

## Deliverable specification

**Capstone:**
- Figma file (full app) + code prototype (Vercel) + 1500-word case study + Loom walkthrough

### Acceptance criteria

- [ ] **Discovery doc** — 1-page brief (audience / problem / success criteria)
- [ ] **5 competitors analyzed** через Mobbin (Airbnb, Booking, Agoda, Vrbo, Trip.com)
- [ ] **Sitemap + 3 user flows** (search→book / cancel / host listing)
- [ ] **Lo-fi wireframes** (paper / Excalidraw / Stitch) для 12-15 screens
- [ ] **Hi-fi designs** — минимум 8 screens with edge states
- [ ] Travel components (ListingCard, SearchBar, DatePicker, GuestPicker, MapPin, FilterChip, ReviewBlock, PaymentSummary, CancellationPolicyBlock) — на mini-DS из week 5-6
- [ ] **Mobile-first** (iOS HIG conventions)
- [ ] **Lottie animation** для 1-2 key moments (success booking / empty state)
- [ ] **Figma Prototype** с conditional logic (booking flow с recalc)
- [ ] **Code prototype:** Figma Make или v0 → Vercel deploy
- [ ] **A11y audit:** axe + manual VoiceOver pass
- [ ] **Design review:** Claude Design plugin critique + ADPList session #5
- [ ] **Case study 1500-word** в `case_study.md`
- [ ] **Loom 10-min walkthrough**
- [ ] **Portfolio site** (read.cv / Notion / Framer)

---

## Phase structure (14 days)

```
Day 1-2:    Phase 1 Discovery
Day 3:      Phase 2 IA + Flow
Day 4-5:    Phase 3 Wireframes (lo-fi)
Day 6-9:    Phase 4 Hi-fi designs
Day 10:     Phase 5 Prototype (interactive + code)
Day 11:     Phase 6 Design review (Claude + ADPList)
Day 12-13:  Phase 7 Case study writing
Day 14:     Phase 8 Polish + portfolio site
```

---

## Sub-deliverables (file structure)

```
week_09_10_capstone/
├── README.md (this file)
├── 01_discovery/
│   ├── brief.md
│   ├── competitors_analysis.md
│   └── job_stories.md
├── 02_ia_flow/
│   ├── sitemap.fig (or PNG)
│   ├── flow_search_book.fig
│   ├── flow_cancel.fig
│   ├── flow_host_listing.fig
│   └── journey_map.fig
├── 03_wireframes/
│   ├── lofi_paper_or_excalidraw/
│   ├── stitch_ideation_alt1/
│   ├── stitch_ideation_alt2/
│   └── chosen_direction.md
├── 04_hifi/
│   ├── screens_v1/
│   ├── screens_v2_after_review/
│   ├── components_extended/
│   ├── lottie_animations/
│   └── final_export.fig
├── 05_prototype/
│   ├── figma_prototype_link.md
│   ├── figma_make_or_v0_export/
│   └── vercel_deploy_link.md
├── 06_review/
│   ├── claude_critique.md
│   ├── adplist_session_5.md
│   ├── a11y_axe_report.md
│   └── voiceover_test.md
├── 07_case_study/
│   ├── case_study.md (1500 words)
│   ├── screenshots/
│   ├── gifs/
│   └── loom_walkthrough.md
└── 08_portfolio/
    ├── portfolio_site_url.md
    └── final_assets/
```

---

## Reading checklist

- [ ] `02_reference/roadmap/07_tools_stack/05_handoff_devmode_storybook.md`
- [ ] `02_reference/roadmap/09_workflow/03_design_critique.md`
- [ ] `02_reference/roadmap/09_workflow/05_dev_handoff_qa.md`
- [ ] `02_reference/roadmap/08_ai_era/04_design_engineer_future.md`
- [ ] `02_reference/roadmap/11_career/01_case_study_writing.md`
- [ ] `02_reference/roadmap/11_career/02_portfolio_structure.md`
- [ ] `02_reference/roadmap/10_specializations/01_mobile_ios_material.md`
- [ ] `02_reference/roadmap/07_tools_stack/06_motion_rive_lottie.md`
- [ ] `02_reference/roadmap/09_workflow/04_stakeholder_communication.md` (REC)
- [ ] `02_reference/roadmap/01_foundation/02_design_thinking_frameworks.md` (REC — для case study language)

---

## Self-check (end of week 10 — middle status check)

- [ ] Могу рассказать о проекте 10 минут без запинки: problem → decision → tradeoff
- [ ] Mini-DS из week 5-6 переиспользовался без переработки
- [ ] Есть accessibility report
- [ ] Random developer может посмотреть screens и понять без объяснений
- [ ] Готов постить в Dribbble/Read.cv без стыда
- [ ] ADPList ментор оценил как «middle-уровень»
- [ ] Self-confidence rating: ___

---

## Final 8-Phase quality gate

- [ ] Phase 1 Discovery — brief + 5 competitors + 3 job stories
- [ ] Phase 2 IA + Flow — sitemap + 3 flows + journey map
- [ ] Phase 3 Wireframes — lo-fi + AI ideation alternatives
- [ ] Phase 4 Hi-fi — 8+ screens с edge states + components extended
- [ ] Phase 5 Prototype — Figma interactive + code + Vercel deploy
- [ ] Phase 6 Review — Claude critique + ADPList session + a11y
- [ ] Phase 7 Case study — 1500 words в правильной структуре
- [ ] Phase 8 Polish — portfolio site + Loom + announce

---

## После week 10 — переход в portfolio

Когда capstone готов:

```bash
cp -r 03_practice/week_09_10_capstone/07_case_study \
      05_portfolio/capstone_travel_housing/
cp -r 03_practice/week_09_10_capstone/04_hifi/final_export.fig \
      05_portfolio/capstone_travel_housing/
# Polish + final QA → publish
```

---

## File slots

```
Discovery brief:                   [paste link]
Sitemap + flows:                    [paste link]
Hi-fi Figma:                        [paste link]
Vercel deploy:                      [paste URL]
Case study (markdown):              [paste path]
Loom walkthrough 10 min:            [paste link]
Portfolio site:                     [paste URL]
ADPList session 5 (final):          [date + mentor]
Claude Design critique (final):     [date]
Twitter/LinkedIn announce:          [paste link]
```

---

## Cross-references

- [`../../01_plan/LEARNING_PATH.md`](../../01_plan/LEARNING_PATH.md) §Week 9-10
- [`../../01_plan/study_system/PROGRESS_TRACKER.md`](../../01_plan/study_system/PROGRESS_TRACKER.md) §5
- [`../../01_plan/study_system/PRACTICE_DRILLS.md`](../../01_plan/study_system/PRACTICE_DRILLS.md) §8 templates
- [`../../05_portfolio/`](../../05_portfolio/) — куда уходит финал
- [`../../02_reference/research/production_workflow_deep_dive_2026.md`](../../02_reference/research/production_workflow_deep_dive_2026.md) §3.6 — travel/housing prototyping playbook
