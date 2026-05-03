# 02 — Books by Topic Cluster

## TL;DR

Те же 20+ книг из `books_canonical_top_20.md`, но сгруппированы по теме: UX Research / UI Craft / Design Systems / Interaction Design / Psychology / UX Writing / Communication / Career. Каждый кластер привязан к конкретным weeks LEARNING_PATH. Читай **один кластер за неделю**, не книгу за неделю — кластер даёт triangulation (3-4 источника на одну тему = глубокое понимание). Анти-паттерн: читать все 20 целиком линейно.

---

## 1. Зачем эта подборка

Книги перекрываются. «Refactoring UI» trifecta-overlap'ит с «Designing Interfaces» по pattern catalog, с «100 Things» по hierarchy psychology, с «Atomic Design» по DS thinking.

Читать линейно одну за другой = повторение того же самого 4 раза. Но если читать по кластеру (одну тему сразу 2-3 источников), формируется **mental model** — способность видеть тот же концепт через разные призмы.

**Backend-параллель:** ты не читаешь 20 books по distributed systems линейно. Берёшь Designing Data-Intensive Applications + Database Internals + один paper про Raft = 3 источника на consensus = понимание. Так же тут.

---

## 2. Reading priority order (по кластерам)

### Phase 1 (Weeks 1-2): Visual Foundations
**Cluster:** UI Craft + Psychology basics
- Refactoring UI (Wathan/Schoger)
- Don't Make Me Think (Krug)
- 100 Things (Weinschenk) — главы 1-30 (Vision/Reading)

### Phase 2 (Weeks 3-4): Pattern Vocabulary
**Cluster:** Interaction Design + UI Craft (deep)
- Designing Interfaces (Tidwell) — chapters 4-7
- About Face (Cooper) — chapter 8 (Synthesizing Good Behavior)
- Microinteractions (Saffer) — целиком, короткая

### Phase 3 (Weeks 5-6): Systems Thinking
**Cluster:** Design Systems
- Atomic Design (Frost) — целиком
- Refactoring UI parts 1-3 (Starting from Scratch / Hierarchy / Layout) — re-skim
- Design of Everyday Things (Norman) — главы 4-5

### Phase 4 (Weeks 7-8): UX Process + Forms + Accessibility
**Cluster:** UX Research + Forms + a11y
- Just Enough Research (Hall)
- Form Design Patterns (Silver) + Web Form Design (Wroblewski)
- Inclusive Components (Pickering)

### Phase 5 (Weeks 9-10): Capstone
**Cluster:** Communication + Discovery + Career
- Articulating Design Decisions (Greever)
- Discussing Design (Connor/Irizarry)
- Continuous Discovery Habits (Torres) + JTBD Playbook (Kalbach)

---

## 3. Полный список (table)

| Cluster | Книги | Когда (week) | Тип чтения |
|---------|-------|--------------|------------|
| **UX Research** | Just Enough Research, Continuous Discovery Habits, JTBD Playbook, Rocket Surgery Made Easy | 7-10 | Linear + apply на capstone |
| **UI Craft** | Refactoring UI, Don't Make Me Think, Designing Interfaces (3rd ed) | 1-4 | Linear → apply daily |
| **Design Systems** | Atomic Design, About Face (selected) | 5-6 | Linear, сразу strict notes |
| **Interaction Design** | Microinteractions, About Face, Form Design Patterns, Web Form Design | 3-8 | Reference, по нужде |
| **Psychology** | Laws of UX, 100 Things Every Designer Needs to Know, Design of Everyday Things | 1-6 | Skim → re-visit deeply |
| **UX Writing / Content** | Content Design (Winters) | 7-10 | Linear но short |
| **Communication / Critique** | Articulating Design Decisions, Discussing Design | 9-10 | Linear + role-play |
| **Lean / Agile Process** | Lean UX (3rd ed) | 5+ (если работаешь в команде) | Linear, apply selective |
| **Accessibility / Inclusion** | Inclusive Components | 6-8 | Reference + practical patterns |

---

## 4. По неделям LEARNING_PATH (детально)

### Week 1: Visual Fundamentals — основа

**Primary:** Refactoring UI (parts 1-3: Hierarchy, Layout, Color start)

**Companion psychology:** 100 Things ch. 1-15 (Vision)

**Daily flow:**
- Day 1-2: Read parts 1-2, redesign one screen в Figma, share for self-critique
- Day 3-4: Part 3 (Color) + apply Wathan rules
- Day 5: 100 Things — почему Gestalt работает; tie back to Refactoring UI
- Weekend: Don't Make Me Think (целиком, ≈3 hours)

**Triangulation:** Refactoring UI (ремесло) + 100 Things (наука) + Don't Make Me Think (mindset)

### Week 2: Typography + Color advanced

**Primary:** Refactoring UI parts 4-7

**Companion:** Designing Interfaces ch. 4 (Lists)

**Daily flow:**
- Re-read Refactoring UI typography section, apply to 3 different content types (article, dashboard, form)
- Designing Interfaces — pattern names как vocabulary

### Week 3-4: Hierarchy + Patterns

**Primary cluster:** Interaction Design (Microinteractions + Designing Interfaces selected)

**Triangulation:**
- Microinteractions (Saffer) — focus на single moment polish
- Designing Interfaces — multi-step interactions в context
- 100 Things ch. 30-50 (Memory/Decision-making) — почему microinteractions matter

### Week 5: Design Systems intro

**Primary:** Atomic Design (free online) — целиком за weekend

**Daily flow:**
- Day 1: Atomic Design ch. 1-3 — what + why
- Day 2-3: Refactoring UI re-read parts 1-3 с DS lens (теперь видишь tokens)
- Day 4: Design of Everyday Things ch. 4 (Knowing What to Do) — affordances для components
- Day 5: Tidwell ch. 1 (Patterns) — где patterns ↔ DS components

### Week 6: Design Systems deep

**Primary:** Build mini-DS в Figma (deliverable неделя)

**Reading minimal:** Atomic Design ch. 4-7 (templates, pages), уже мало читать — много делать.

**Optional:** Inclusive Components — accessibility patterns для компонентов твоего DS.

### Week 7-8: UX Flow + AI + Forms

**Primary cluster:** UX Research + Forms + Accessibility

**Books:**
- Just Enough Research — research method для понимания юзеров twoего capstone
- Form Design Patterns (Silver) + Web Form Design (Wroblewski) — каждый input pattern с обоснованием
- Inclusive Components — a11y для каждого компонента

**Optional:** Content Design (Winters) — UX writing для labels, errors, empty states

### Week 9-10: Capstone + Communication

**Primary cluster:** Communication + Discovery

**Books:**
- Articulating Design Decisions — каждый design choice объясняешь
- Discussing Design — critique sessions с peer/mentor/AI
- Continuous Discovery Habits — interview technique для validation
- JTBD Playbook — frame capstone problem как "job to be done"

---

## 5. Если бюджет ограничен (top-5 per cluster)

Если outré time — picк один кластер и read 5 books deeply:

### Top-5 если выбираешь UX Research focus
1. Just Enough Research (Hall)
2. Continuous Discovery Habits (Torres)
3. JTBD Playbook (Kalbach)
4. Rocket Surgery Made Easy (Krug)
5. Mapping Experiences (Kalbach 2016) — bonus

### Top-5 если выбираешь UI Craft focus
1. Refactoring UI (Wathan/Schoger)
2. Don't Make Me Think (Krug)
3. Designing Interfaces (Tidwell)
4. About Face (Cooper) — selected chapters
5. Microinteractions (Saffer)

### Top-5 если выбираешь Design Systems focus
1. Atomic Design (Frost)
2. Refactoring UI (Wathan/Schoger)
3. Inclusive Components (Pickering)
4. Form Design Patterns (Silver)
5. (online) Design Tokens W3C spec + Brad Frost blog

### Top-5 если выбираешь Communication focus
1. Articulating Design Decisions (Greever)
2. Discussing Design (Connor/Irizarry)
3. Don't Make Me Think (Krug) — empathy с user → empathy с stakeholder
4. Lean UX (Gothelf/Seiden)
5. (NN/g articles) Critique articles + ADPList sessions

---

## 6. Triangulation matrix (одна тема × 3+ источника)

| Тема | Книга 1 | Книга 2 | Книга 3 |
|------|---------|---------|---------|
| Affordances | Norman ch. 1-2 | Don't Make Me Think ch. 2 | Yablonski Laws of UX (Jakob's Law) |
| Color theory | Refactoring UI part 5 | Designing Interfaces ch. 11 | Material 3 docs (online) |
| Typography | Refactoring UI part 4 | Robert Bringhurst — Elements of Typographic Style (advanced) | Practical Typography (online) |
| Hierarchy | Refactoring UI part 2 | 100 Things ch. 16-25 | Atomic Design ch. 2 |
| Forms | Web Form Design (Wroblewski) | Form Design Patterns (Silver) | Designing Interfaces ch. 6 |
| Critique | Discussing Design | Articulating Design Decisions | (online) Adam Connor blog |
| Discovery | Just Enough Research | Continuous Discovery Habits | JTBD Playbook |
| Atomic / DS | Atomic Design (Frost) | Design Tokens (W3C spec) | (Bonus: Alla Kholmatova Design Systems 2017) |
| Microinteraction | Microinteractions (Saffer) | Designing Interfaces ch. 13 (Animation) | Refactoring UI bonus video on motion |
| Accessibility | Inclusive Components (Pickering) | Web Content Accessibility Guidelines 2.2 | Inclusive Design Patterns (Pickering 2016) |
| Onboarding | Designing Interfaces ch. 7 | (online) Useronboard.com — case studies | Don't Make Me Think ch. 4 |
| Empty states | Form Design Patterns ch. 9 | Designing Interfaces ch. 8 | Refactoring UI part 8 |

---

## 7. Что читать вместе (bundle deals)

### Bundle A: "Backend-dev quick-start" (2 недели, 3 books)
- Refactoring UI (week 1) + Don't Make Me Think (weekend) + Atomic Design (week 2 free online)

### Bundle B: "Pattern catalog mastery" (3-4 недели)
- Designing Interfaces (Tidwell) — main reference
- About Face (Cooper) — interaction theory
- Microinteractions (Saffer) — polish moments
- (online) Refactoring UI as foundation

### Bundle C: "UX Research crash-course" (2-3 недели)
- Just Enough Research (Hall) — 1 weekend
- Continuous Discovery Habits (Torres) — 1 неделя
- JTBD Playbook (Kalbach) — 1 неделя
- (apply during week 9-10 capstone)

### Bundle D: "Design Systems track" (4 недели)
- Atomic Design (Frost) — week 1 of bundle
- Refactoring UI re-skim — week 1
- Inclusive Components (Pickering) — week 2
- (online) Brad Frost blog + Nathan Curtis Medium articles — weeks 3-4
- Form Design Patterns (Silver) — week 4

### Bundle E: "Communication / Senior preparation" (2 недели)
- Articulating Design Decisions (Greever)
- Discussing Design (Connor/Irizarry)
- (apply via ADPList sessions and self-critique)

---

## 8. Common reading mistakes для backend-dev

1. **Reading все 20 целиком** — burnout до week 4. Pick кластер.
2. **Skipping practice between books** — knowledge не закрепляется. После каждой главы — apply в Figma в 24 часов.
3. **Linear по списку 1→20** — теряется triangulation. Cluster = bedeutet 2-3 books одновременно по одной теме.
4. **Audiobook для visual books** — Refactoring UI / Atomic Design / Designing Interfaces бесполезны audio.
5. **Highlighting без notes** — re-read через 4 недели потерян. Notes в `03_practice/week_NN_*/reading_notes/{book}.md` обязательны.
6. **Не возвращаться к книге** — лучшие книги читаются 2-3 раза за year. Krug, Norman, Refactoring UI — re-read через 3 месяца с new eyes.

---

## 9. Альтернативы книгам (free online)

| Кластер | Книга | Free online alternative |
|---------|-------|-------------------------|
| Design Systems | Atomic Design (Frost) | atomicdesign.bradfrost.com — целиком |
| Accessibility | Inclusive Components | book.inclusive-components.design — целиком |
| Psychology | Laws of UX | lawsofux.com — все законы с примерами |
| UI Craft | Refactoring UI | refactoringui.com/previews — sample chapters |
| UX Research | Continuous Discovery | producttalk.org — Torres blog |
| Forms | Form Design Patterns | adamsilver.io — Silver blog |
| Pattern catalog | Designing Interfaces | (no full alt) ui-patterns.com — close |
| Communication | Articulating Design Decisions | tomgreever.com/blog — Greever blog excerpts |

---

## 10. Reading log template

В `03_practice/week_NN_*/reading_notes/{book_short}.md`:

```markdown
# {Book Title} — Reading Log

## Status
- Started: 2026-MM-DD
- Finished: (или "in progress")
- Edition: {1st/2nd/3rd}, year {YYYY}
- Format: paper / PDF / Kindle

## Chapters read
- [x] Ch 1: {topic} — 2026-MM-DD
- [x] Ch 2: ...
- [ ] Ch 3: ...

## Key insights (3-5 max per chapter)
**Ch 1 — {topic}:**
1. Insight 1 — где применю
2. Insight 2 — где применю

## Where I'd apply (24h check)
- 2026-MM-DD: applied {insight} to {Figma file / project}
- Result: ...

## Re-read date
2026-MM-DD (4 weeks later)

## Rating
{1-5} — для будущей recommendation
```

---

## Further reading

- [r/UXDesign — Reading by topic](https://www.reddit.com/r/UXDesign/wiki/index/learning_resources/)
- [NN/g Books page](https://www.nngroup.com/books/)
- [ADPList Reading Recommendations by mentors](https://adplist.org)
- [GoodReads UX Lists](https://www.goodreads.com/list/show/82574)
- Brad Frost reading lists — [bradfrost.com/blog/post/my-favorite-books](https://bradfrost.com/blog/post/my-favorite-books/)
- Christina Wodtke book list — [eleganthack.com](https://eleganthack.com)

---

## Cross-references
- `./books_canonical_top_20.md` — full ISBN, year, paper/PDF guidance
- `./key_authors_thought_leaders.md` — кто за что отвечает
- `../../roadmap/00_ROADMAP_OVERVIEW.md` — какая книга в каком roadmap-файле упомянута
- `../../../01_plan/LEARNING_PATH.md` — расписание по неделям

## Changelog
- 2026-05-03 — создан
