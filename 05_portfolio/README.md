# 05_portfolio — финальные case studies

> Финал проекта. Полированные case studies для применения на работу / freelance / public ship. **Здесь живёт твоё лицо как дизайнера.**

## TL;DR

К концу week 10 здесь должно быть:
- **1 capstone** (travel/housing app) — главный
- **2-3 redesigns** (before/after из week 1-2)
- **1 AI-powered case study** (как использовал Claude Design / Figma Make / Stitch)
- **Portfolio site URL** (read.cv / Notion / Framer)

Это **достаточно** для:
- Брать freelance работу
- Претендовать на junior/middle позиции
- Internal transfer backend → product team
- MVP для стартапа

**Не путать с `03_practice/`** — там твоя rough работа, здесь — polished public-ready.

---

## Структура

```
05_portfolio/
├── README.md                              ← ты здесь
├── _template/                             ← copy для новых case studies
│   ├── README.md
│   ├── CASE_STUDY_TEMPLATE.md             ← 1500-word структура
│   ├── PORTFOLIO_CHECKLIST.md             ← quality gates
│   └── _assets/                           ← screenshots / GIFs / Loom
│       └── README.md
│
├── capstone_travel_housing/               ← week 9-10 finale
│   ├── README.md (placeholder)
│   ├── case_study.md (TBD)
│   ├── _assets/
│   ├── figma_link.md
│   ├── vercel_demo_link.md
│   └── loom_walkthrough.md
│
└── portfolio_site/                        ← опционально, если делаешь сайт
    ├── README.md
    ├── url.md (read.cv / Notion / Framer link)
    └── deployment_notes.md
```

---

## Когда заполнять

| Артефакт | Когда |
|----------|-------|
| `_template/` | Создан 2026-05-01, готов к использованию |
| `capstone_travel_housing/case_study.md` | Week 10, после Phase 7 |
| `redesign_*/case_study.md` | Опционально, week 1-2 после polish |
| `ai_powered_workflow/case_study.md` | Опционально, week 5-8 deliverable polish |
| `portfolio_site/url.md` | Week 10 finale |

---

## Качественные критерии (acceptance gates)

### Для каждого case study

- [ ] **Length:** 1500 ± 200 words
- [ ] **Structure:** Problem (300) / Research (300) / Process (500) / Solution (500) / Outcome (200) / Learnings (200)
- [ ] **Screenshots:** 5-10 high-quality, не raw Figma exports
- [ ] **GIFs:** 1-2 для key interactions (e.g. booking flow demo)
- [ ] **Loom embed** (видео 3-10 мин)
- [ ] **Live links:** Figma file + Vercel deploy (если есть)
- [ ] **Outcome metrics** (если applicable): SUS score, conversion lift, ADPList feedback summary
- [ ] **Honest "what I'd do differently"** section
- [ ] **Cross-platform:** desktop + mobile screenshots если applicable
- [ ] **No raw lorem ipsum** — везде real content

### Portfolio site

- [ ] **First impression <5 seconds** — что ты делаешь, что показываешь
- [ ] **3-4 case studies max** (не 10 — quality > quantity)
- [ ] **About / Contact** sections
- [ ] **Fast load** (<3s LCP)
- [ ] **Mobile responsive**
- [ ] **Accessibility** (axe scan pass)

---

## Recommended platforms

| Platform | Pricing | Сильно для |
|----------|---------|------------|
| **read.cv** | Free | Минималистичные one-page портфолио, готовые шаблоны |
| **Notion** | Free / $8 | Гибкость, можно блогом дополнить |
| **Framer** | Free / $10 Basic | Полированный custom site, no-code |
| **Personal Next.js + Vercel** | Free | Если хочешь показать DE skills (рекомендуется!) |
| **Bento.me** | Free | Link-in-bio style, минимум content |
| **Webflow** | Free / $14 | Custom design heavy |

**Для backend-dev → DE recommendation:** Next.js + Vercel + shadcn/ui (показывает DE skill сам сайт).

---

## Что НЕ класть в портфолио

- **Personal data, NDAs, proprietary** — никогда
- **Halfbaked WIP** — это в `03_practice/`, не здесь
- **One-screen "looks pretty"** без context — нужна история (case study)
- **AI-generated без manual touch** — recruiters видят
- **More than 5 case studies** — overwhelming
- **Raw Figma exports без cleanup** — pixel-perfect screenshots only

---

## Workflow перехода `03_practice/week_09_10_capstone/` → `05_portfolio/capstone_travel_housing/`

```bash
# После Phase 7 в week 9-10
cd /Users/bekbolsun/Desktop/pet-projects/design

# Copy chosen artifacts (не всё — только polished)
cp 03_practice/week_09_10_capstone/07_case_study/case_study.md \
   05_portfolio/capstone_travel_housing/

cp -r 03_practice/week_09_10_capstone/07_case_study/screenshots \
   05_portfolio/capstone_travel_housing/_assets/

cp -r 03_practice/week_09_10_capstone/07_case_study/gifs \
   05_portfolio/capstone_travel_housing/_assets/

# Polish — re-write rough sections, optimize images, fix grammar

# Publish — заполнить figma_link.md, vercel_demo_link.md, loom_walkthrough.md

# Push на portfolio site (read.cv / Notion / Framer / Next.js)
```

---

## Frequency target к Week 10

```
README.md (этот)                — done 2026-05-01
_template/                       — done 2026-05-01
capstone_travel_housing/         — week 10 (главный)
redesign_dashboard/ (optional)   — week 2 polish
redesign_settings/ (optional)    — week 2 polish
ai_workflow_case/ (optional)     — week 5-8 polish
portfolio_site/                  — week 10
```

Минимум: **1 capstone** + **portfolio site URL** = достаточно для применения.

---

## Cross-references

- [`_template/README.md`](_template/README.md) — case study template
- [`../03_practice/week_09_10_capstone/`](../03_practice/week_09_10_capstone/) — откуда переезжает
- [`../02_reference/roadmap/11_career/01_case_study_writing.md`](../02_reference/roadmap/11_career/01_case_study_writing.md) — теория writing
- [`../02_reference/roadmap/11_career/02_portfolio_structure.md`](../02_reference/roadmap/11_career/02_portfolio_structure.md) — теория сайтов
- [`../01_plan/LEARNING_PATH.md`](../01_plan/LEARNING_PATH.md) §8 — minimum portfolio content

## Changelog

- **2026-04-20** — папка создана (.gitkeep)
- **2026-05-01** — добавлен README + _template/ + capstone placeholder. Готово к заполнению week 9-10.
