# PRACTICE_DRILLS — упражнения по темам и шаблоны deliverable

> Reading без practice = 0 retention. Drill каждый день — как dev пишет unit tests. Не «когда вдохновение», а **по календарю**. Каждый drill: цель / время / шаги / критерий успеха.

## TL;DR

- **40+ drills** разбиты по **6 темам** (Visual / UX / DS / Tools / A11y / AI)
- **Daily drill rotation** — 3 drills/неделю минимум, 60 мин/день
- **Templates** для каждого weekly deliverable LEARNING_PATH
- **Travel/housing-specific drills** — applied к реальному проекту с week 1
- **Self-evaluation rubric** для каждого drill (что значит «good»)

**Правило:** drill — низкая планка. Не «сделай идеально», а «сделай и зафиксируй ошибку». Mistake = data.

---

## 1. Visual craft drills (week 1-4)

### Drill 1.1 — Button replication × 10 (60 мин)

**Цель:** натренировать глаз на детали — padding, corner radius, shadows, states.

**Шаги:**
1. Открыть Mobbin, выбрать 10 кнопок из 5 разных приложений (Airbnb, Linear, Stripe, Pitch, Notion)
2. В Figma: рекреировать каждую попиксельно — без копирования через скриншот
3. Side-by-side comparison
4. Записать различия (что упустил)

**Success criterion:** 10 кнопок отличаются от оригинала <5% area mismatch (визуально).

**Frequency:** week 1, день 1-3 — все 10 за 3 дня.

---

### Drill 1.2 — Form input replication × 10 (60 мин)

**Цель:** освоить input states (default / focused / filled / error / disabled).

**Шаги:**
1. Mobbin: 10 inputs из login / signup / search / settings экранов
2. Recreate с **всеми states** (5 states × 10 inputs = 50 элементов)
3. Auto Layout для каждого
4. Variant property: state

**Success criterion:** все 50 вариантов имеют consistent padding/typography/border style.

---

### Drill 1.3 — Hero section variations × 10 (90 мин)

**Цель:** одна идея → 10 разных executions через типографику и spacing.

**Шаги:**
1. Выбрать одну landing page (например, Linear / Stripe)
2. 10 вариантов hero сегмента:
   - Var 1-2: меняешь только typography (Inter → Geist → Söhne)
   - Var 3-4: меняешь spacing (compact vs airy)
   - Var 5-6: меняешь visual hierarchy (CTA-first vs headline-first)
   - Var 7-8: меняешь color (light vs dark vs gradient)
   - Var 9-10: меняешь composition (left/right vs center)
3. Side-by-side в 2×5 grid
4. Self-rate каждый: которые работают / нет

**Success criterion:** 7+ из 10 вариантов выглядят publishable (не cursed).

---

### Drill 1.4 — Color palette × 5 brand-characters (60 мин)

**Цель:** научиться designing palettes намеренно, не из генератора.

**Шаги:**
1. 5 бренд-характеров: Energetic / Trustworthy / Premium / Playful / Minimal
2. Для каждого подобрать 10-color palette:
   - 1 brand color
   - 1 accent color
   - 5 neutrals (50 / 200 / 400 / 600 / 900)
   - 3 semantic (success / warning / danger)
3. Объяснить выбор в 1-2 строках для каждой palette
4. Проверить WCAG 4.5:1 для text-on-bg comb

**Tools:** [oklch.com](https://oklch.com), [Leonardo](https://leonardocolor.io), [Stark Figma plugin]

**Success criterion:** все 50 цветов хотя бы 1 раз использованы в applied screenshot (не висят в abstract palette).

---

### Drill 1.5 — Type pairing experiments (45 мин)

**Цель:** освоить combo «display + body + monospace».

**Шаги:**
1. На [fontpair.co](https://fontpair.co) выбрать 10 трио (display + body + mono)
2. Для каждого — landing hero variant с typography only
3. Применить к реальному content (не lorem ipsum, а travel/housing copy)
4. Топ-3 фаворита — обосновать выбор

**Success criterion:** распознаёшь различия Sans/Serif/Slab/Display/Mono без подсказок.

---

### Drill 1.6 — Squint test self-evaluation (15 мин daily)

**Цель:** научиться видеть hierarchy за 1 взгляд.

**Шаги (повторять daily):**
1. Открыть случайный экран свой работы (или Mobbin)
2. Прищуриться (squint) на 3 секунды
3. Записать в журнал: «Вижу: [список самых ярких элементов]»
4. Сравнить с intended hierarchy
5. Если расходится — корректировать

**Success criterion:** intended hierarchy = perceived hierarchy в 90% случаев.

---

### Drill 1.7 — Travel/housing-specific: ListingCard × 5 variants (90 мин)

**Цель:** practice применить в твоём домене.

**Шаги:**
1. Изучить 10 listing cards в Mobbin (Airbnb, Booking, Vrbo)
2. 5 вариантов своей ListingCard (для travel app):
   - Var 1: Image-first (Airbnb style)
   - Var 2: Compact list (Booking style)
   - Var 3: Map context (with mini-map)
   - Var 4: Gallery (multi-image carousel)
   - Var 5: Trust-signal-heavy (Superhost badge, ratings prominent)
3. Каждый с edge states (no image / no rating / new listing)

**Success criterion:** 5 вариантов имеют consistent DS tokens, но different visual feel.

---

## 2. UX process drills (week 5-8)

### Drill 2.1 — User flow diagram × 3 (60 мин)

**Цель:** научиться think process, not screens.

**Шаги:**
1. 3 разных flows для travel app:
   - Sign up + first listing search
   - Booking flow (search → date → guests → listing → checkout)
   - Cancellation flow (booking → reason → confirm → refund)
2. FigJam: nodes + decision diamonds + edge cases
3. Для каждого identify 3 friction points
4. Markdown summary каждого flow (1 paragraph)

**Success criterion:** flow покрывает happy path + 2-3 edge cases (не just successful path).

---

### Drill 2.2 — Information Architecture audit (45 мин)

**Цель:** practice IA thinking перед UI.

**Шаги:**
1. Выбрать существующий travel app (например, Booking.com mobile)
2. Sitemap первого уровня nav + 3 levels deep для booking flow
3. Card sort imagined (если бы делал from scratch — какие categories)
4. Tree test mock — «найди cancellation policy» — сколько кликов

**Success criterion:** видишь IA design choices, не только UI.

---

### Drill 2.3 — Edge states audit × 5 screens (60 мин)

**Цель:** twой backend-edge применить в design.

**Шаги:**
1. Выбрать 5 экранов своего travel design
2. Для каждого описать 6 states:
   - Default (data loaded, normal)
   - Empty (no listings match filter)
   - Loading (skeleton screen)
   - Error (network / 500 / validation)
   - Success (booking confirmed)
   - Partial (some data loaded, some failing)
3. Дизайн каждого состояния

**Success criterion:** 30 экранов (5 × 6 states), все с consistent pattern.

---

### Drill 2.4 — Form usability audit (45 мин)

**Цель:** apply Postel's Law + form best practices.

**Шаги:**
1. Booking checkout form в Figma:
   - Single-column layout
   - Top-aligned labels
   - Inline validation (after blur)
   - Error message: what + why + recovery
   - Optional fields явно помечены
   - Smart defaults (current date, guest=1)
2. Самокритика: применил ли все 10 форм-правил из `03_ux_design/05_forms_inputs.md`

**Success criterion:** form проходит NN/g 10 form heuristics.

---

### Drill 2.5 — Onboarding empty-state (45 мин)

**Цель:** перестать делать tutorial, делать activation.

**Шаги:**
1. Empty state для travel app — first launch:
   - Hero: «Где хочешь поехать?»
   - 1 search input (не 5)
   - 3-4 popular destinations chips
   - Skip onboarding button (но не tutorial slides)
2. Сравнить с Airbnb / Booking первым launch

**Success criterion:** time-to-first-search <10 секунд (себе или другу).

---

### Drill 2.6 — User interview practice (60 мин)

**Цель:** научиться спрашивать «как?» не «что?».

**Шаги:**
1. Найти 1 человека (друг, семья), кто планировал поездку за последний год
2. 30-мин interview через шаблон в [`02_ux_research/02_user_interviews.md`](../../02_reference/roadmap/02_ux_research/02_user_interviews.md):
   - Warm-up (5 мин)
   - Core: «расскажи о последней поездке» — laddering
   - Wrap-up (5 мин)
3. Не предлагать решения. Только questions.
4. Affinity mapping: 5-10 insights из interview

**Success criterion:** ≥3 unexpected insights (что не предполагал).

---

## 3. Design Systems drills (week 5-6)

### Drill 3.1 — Token authoring (90 мин)

**Цель:** освоить primitive vs semantic tokens.

**Шаги:**
1. В Figma Variables создать:
   - **Primitive layer:** color.blue.50 → 950 (10 shades), gray.50 → 950, plus brand color
   - **Semantic layer:** color.action.primary, color.surface.default, color.text.body, color.border.subtle
   - Spacing primitives: 0/4/8/12/16/24/32/48/64
   - Typography primitives: размер, weight, line-height
2. Bind каждый component к semantic, не primitive
3. Switch dark mode (mode change в Figma) — semantic должны переключиться, primitive нет

**Success criterion:** dark mode работает через 1 click, не через переделку.

---

### Drill 3.2 — Component variants × 5 components (90 мин)

**Цель:** освоить variant property + properties в Figma.

**Шаги:**
1. Button: type (primary/secondary/ghost/danger) × size (sm/md/lg) × state (default/hover/active/disabled/loading) = 60 вариантов через variants
2. Input: state × type (text/password/email/search) × layout (with-icon / without)
3. Modal: size (sm/md/lg/full) × type (alert/confirm/form/info)
4. Card: variant (compact/expanded) × hasImage × hasFooter
5. Navigation: variant (top-nav/side-nav/bottom-nav) × items count

**Success criterion:** instance swap variants работает плавно, без ручной правки.

---

### Drill 3.3 — DS documentation (60 мин)

**Цель:** practice writing DS docs.

**Шаги:**
1. Для 5 ключевых компонентов (Button, Input, Modal, Card, Toast) написать в Figma:
   - When to use (1 sentence)
   - When NOT to use (anti-patterns)
   - Anatomy diagram
   - States table
   - Code example (Tailwind / shadcn)
   - A11y notes
2. Использовать Figma's native annotations + Markdown в `05_portfolio/mini_ds/`

**Success criterion:** developer без объяснений может имплементить из docs.

---

### Drill 3.4 — Travel/housing components build (120 мин)

**Цель:** applied DS для своего домена.

**Шаги:**
1. ListingCard (composition: Card + Image + Badge + Rating + Price + HostBadge)
2. SearchBar (composition: Input city + DateRangePicker + GuestPicker)
3. FilterChip (variant: active/inactive, hasIcon)
4. PaymentSummary (composition: Table + Separator + Total)
5. CancellationPolicyBlock (composition: Alert + Markdown)
6. Все на основе твоего mini-DS из drill 3.1-3.2

**Success criterion:** ListingCard переиспользуется в 5+ экранах capstone без переделки.

---

## 4. Tools mastery drills (week 5+)

### Drill 4.1 — Figma Auto Layout mastery (60 мин)

**Цель:** автоматизировать responsive thinking.

**Шаги:**
1. Recreate Twitter/X feed cards с Auto Layout:
   - Card padding автоадаптируется к content
   - Avatar + name + time = horizontal Auto Layout
   - Card stretches при изменении viewport
2. Bonus: nested Auto Layout × 3 levels deep

**Success criterion:** изменение width контейнера → cards адаптируются automatically.

---

### Drill 4.2 — Figma Variables в prototyping (60 мин)

**Цель:** state management в Figma без code.

**Шаги:**
1. Conditional booking flow:
   - Variable `cart_total: number = 0`
   - Click on listing → `cart_total += price`
   - If `cart_total >= 100` → free shipping screen
   - Else → standard checkout
2. Counter, toggle, wizard step counter

**Success criterion:** prototype работает as state machine без post-processing.

---

### Drill 4.3 — Figma Make first prompt (45 мин)

**Цель:** первый AI-generated prototype.

**Шаги:**
1. Prompt: «Mobile booking flow для travel app: search → results → listing → checkout. Use my DS from this Figma file. Apply Liquid Glass iOS 26 aesthetic.»
2. Iterate 3 раза с improvements
3. Compare с твоим manual design (week 7)

**Success criterion:** видишь differences, можешь сказать «AI заменяет 70% groundwork, last 30% — manually».

---

### Drill 4.4 — v0 / Code Connect bridge (60 мин)

**Цель:** Figma → React production code.

**Шаги:**
1. v0 import Figma file (Premium $20/мес)
2. Generate React + Tailwind для 1 экрана
3. Run в Vercel preview
4. Code review: какие компоненты соответствуют твоему DS, какие — generic

**Success criterion:** ≥30% компонентов соответствуют твоему mini-DS, остальные ручная правка.

---

### Drill 4.5 — Claude Code + Figma MCP (60 мин)

**Цель:** design engineering workflow.

**Шаги:**
1. Setup Claude Code + Figma MCP (см. `mcp_for_design_2026.md` §4.1)
2. Select frame в Figma desktop
3. В Cursor: «Implement this design as React component using shadcn/ui»
4. Review output, iterate prompt 2-3 раза

**Success criterion:** работающий React component в <30 мин (vs 2-3 ч manual).

---

## 5. Accessibility drills (от week 1)

### Drill 5.1 — Stark contrast audit (15 мин daily)

**Цель:** caтрак-проверка ежедневно.

**Шаги:**
1. После каждого drill — Stark plugin → Contrast checker
2. Все text-on-bg должны быть ≥4.5:1 (body) или ≥3:1 (large text ≥18pt)
3. Записать в журнал failures + fixes

**Success criterion:** 0 contrast failures на ship-able deliverable.

---

### Drill 5.2 — Focus order verification (30 мин)

**Цель:** keyboard navigation работает logically.

**Шаги:**
1. Stark Figma plugin → focus order overlay
2. Booking checkout flow: проверить порядок Tab navigation
3. Должен быть top-to-bottom, left-to-right
4. Skip-link для main content

**Success criterion:** focus order совпадает с visual reading order.

---

### Drill 5.3 — VoiceOver test (45 мин)

**Цель:** screen reader experience.

**Шаги:**
1. Macbook: Cmd+F5 = VoiceOver on
2. iPhone: Settings → Accessibility → VoiceOver
3. Navigate prototype в Figma Mirror
4. Записать confusion points (где VoiceOver bullshit-произносит)

**Success criterion:** VoiceOver describes UI logically, без «button button button» chains.

---

### Drill 5.4 — axe DevTools CI integration (45 мин)

**Цель:** automated a11y в pipeline (для production code).

**Шаги:**
1. axe DevTools Chrome extension
2. Запустить на vercel preview твоего capstone
3. Fix top-3 critical issues
4. (Optional) jest-axe в Storybook

**Success criterion:** 0 critical, ≤3 moderate axe findings.

---

## 6. AI workflow drills (week 7-10)

### Drill 6.1 — Claude Design weekly critique (45 мин/нед)

**Цель:** еженедельный mentor session.

**Шаги:** см. METHODOLOGY §3.1 — prompt template + 3 screenshots.

**Success criterion:** заметил 3+ issues, которые сам не видел.

---

### Drill 6.2 — Stitch ideation (30 мин)

**Цель:** AI ideation phase.

**Шаги:**
1. Stitch (Google) — free tier, 350 generations/мес
2. Prompt: «Mobile travel app onboarding — 5 screens, modern minimalist»
3. Сгенерировать 5-10 variations
4. Select best 1-2 для дальнейшей работы в Figma

**Success criterion:** 1 vision из AI помогает разблокировать direction.

---

### Drill 6.3 — Prompt engineering для design (30 мин)

**Цель:** освоить CRTCEF structure.

**Шаги:** на основе [`08_ai_era/02_prompt_engineering_for_design.md`](../../02_reference/roadmap/08_ai_era/02_prompt_engineering_for_design.md) — переписать 5 своих неудачных prompts через CRTCEF.

**Success criterion:** новый prompt даёт лучший output чем старый в 3+ из 5 случаев.

---

## 7. Daily drill rotation

```
Day 1 (Mon):     Visual drill (1.1-1.7)         60 мин
Day 2 (Tue):     UX drill (2.1-2.6)              60 мин
Day 3 (Wed):     DS drill (3.1-3.4)              60 мин
Day 4 (Thu):     Tools drill (4.1-4.5)           60 мин
Day 5 (Fri):     A11y drill (5.1-5.4)            45 мин
Day 6 (Sat):     AI drill (6.1-6.3) + Claude critique  60 мин
Day 7 (Sun):     Reflection / journal / plan week N+1
```

Не строго — adapt to current week LEARNING_PATH.

---

## 8. Templates для weekly deliverables

### Template 1 — Before/After redesign (week 1-2)

```markdown
# Redesign #N — [App name / Screen]

## Original
[Screenshot]
- Source: [Mobbin link or app]
- Issues identified:
  1. [Issue + severity 1-4]
  2. ...

## Before/After
[Side-by-side image]

## Changes made
1. **Hierarchy:** [what changed and why]
2. **Typography:** ...
3. **Color:** ...
4. **Spacing:** ...

## Self-critique
What I'd do differently next time: ...

## Time spent
- Reading: X hrs
- Designing: X hrs
- Critique: X hrs
```

### Template 2 — Mini-DS (week 5-6)

```markdown
# Mini Design System — [Project name]

## Tokens
- Colors: [link to Figma file with primitives + semantic]
- Typography: [scale + pairings]
- Spacing: [4/8/12/.../64]

## Components
1. Button — [variants × sizes × states]
2. Input — [variants × states]
3. ...

## Usage examples
[Link to applied screens]

## Future additions
- [What's missing for production]
```

### Template 3 — Case study (week 9-10)

```markdown
# [Project name] — Case Study

## TL;DR (100 words)
What problem, who for, what shipped, what changed.

## Problem (300 words)
- Context (industry, market)
- User pain points
- Business goals
- Constraints

## Research (300 words)
- Methods used (interviews, Mobbin analysis, competitor study)
- Key insights (3-5 bullet points)
- Personas / job stories

## Process (500 words)
- Phase 1: Discovery
- Phase 2: Exploration (3+ direction sketches)
- Phase 3: Selection (why this direction)
- Phase 4: Refinement
- Phase 5: Validation (Maze test, ADPList critique)
- Decisions + tradeoffs (3-5)

## Solution (500 words + screenshots)
- Final designs
- Animation / interaction details
- A11y considerations
- Edge states
- Mobile + desktop responsive

## Outcome (200 words)
- Metrics (если applied to real product)
- Self-evaluation
- ADPList mentor feedback summary

## Learnings (200 words)
- What I'd do differently
- What I learned about myself as designer
- Skills gap identified for next phase
```

---

## 9. Self-evaluation rubric

После каждого drill — quick rate (1-5):

```
Execution quality:    1 (broken) → 5 (publishable)
Time spent:           [actual] vs [expected]
Confidence after:     1 (still confused) → 5 (could teach)
Next drill needed:    [topic name]
```

Запись в журнал. После 4 weeks — review patterns: где consistently <3, там — repeat focus.

---

## 10. Когда drill не работает

Если drill ощущается как chore (3+ skips подряд):

- **Слишком сложно?** → break into smaller pieces. Drill 1.1 не «10 кнопок», а «1 кнопка с 5 states»
- **Слишком легко?** → up the constraint. «10 кнопок за 30 мин» вместо «60 мин»
- **Не релевантно?** → swap для другого drill из той же темы
- **Мотивация умерла?** → 1 day rest, потом возвращайся

Drills — tool, не торжественная клятва.

---

## Cross-references

- [`README.md`](README.md) — карта study system
- [`METHODOLOGY.md`](METHODOLOGY.md) — daily 90/60/15 routine
- [`READING_ORDER.md`](READING_ORDER.md) — что читать перед каждым drill
- [`PROGRESS_TRACKER.md`](PROGRESS_TRACKER.md) — где отмечать
- [`START_HERE.md`](START_HERE.md) — daily entry с current drill
- [`../LEARNING_PATH.md`](../LEARNING_PATH.md) — master plan
- [`../../03_practice/`](../../03_practice/) — куда сохранять результаты

## Changelog

- **2026-05-01** — создан с 30+ drills по 6 темам + daily rotation + templates для deliverables + self-evaluation rubric.
