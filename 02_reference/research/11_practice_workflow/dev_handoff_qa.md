# 05 — Dev handoff и QA: непрерывный процесс, не «кидок через забор»

## TL;DR

Handoff в 2026 — это не **момент** («я отдал Figma, теперь твоё»), а **continuous process**: kickoff → mid-design check-in → handoff doc → pair imple → design review staging → QA → ship → post-ship audit. Tools — **Figma Dev Mode + annotations + Code Connect** (mapping Figma component на реальный React/Vue/Swift), **Figma MCP** для AI-augmented imple. Spec **что matters** (tokens, spacing, states, a11y, edge cases), skip **что не matters** (pixels, exact hex). QA checklist: responsive, empty/loading/error/success, a11y (keyboard, contrast, focus, labels), animations, edge cases (long text, i18n, RTL). Design QA session раз в sprint — full pass через все feature work. Backend-dev reflex: handoff = API contract + integration tests. Без обоих — система ломается.

---

## 1. Mental model: handoff как API contract

Backend-dev знает: API contract = schema + behavior + edge cases + errors. Handoff design ↔ eng — точно такая же спецификация:

- **Schema** = component props, variants, tokens, breakpoints.
- **Behavior** = states, interactions, animations.
- **Edge cases** = empty, loading, error, long text, i18n, offline.
- **Errors** = что показывать, когда сломалось.

Дизайнер, который видит handoff как «передачу артефакта» — junior. Senior видит как **shared contract**, который оба ownят.

---

## 2. Handoff как continuous process

```
┌──────────┐  ┌───────────┐  ┌─────────────┐  ┌──────────┐  ┌────────────┐  ┌─────────┐  ┌──────┐
│ Kickoff  │→│Mid-design │→│Pre-handoff  │→│ Handoff  │→│Pair impl   │→│Design   │→│ Ship │
│ (joint)  │  │check-in    │  │review      │  │doc       │  │(opt)        │  │QA staging│  │      │
└──────────┘  └───────────┘  └─────────────┘  └──────────┘  └────────────┘  └─────────┘  └──────┘
                                                                                ↓
                                                                          ┌────────────┐
                                                                          │Post-ship   │
                                                                          │audit       │
                                                                          └────────────┘
```

Каждый этап — **shared moment**, designer + eng оба participate.

### 2.1. Kickoff (joint)

При начале project'а:
- Designer + eng tech lead + PM in room (sync или Loom recording).
- Walk through user need и rough direction.
- Eng surfaces technical concerns / constraints.
- Define boundaries (что в scope, не в scope).
- Confirm timeline + handoff format.

30 минут. Saves weeks downstream.

### 2.2. Mid-design check-in (1–2 раза за project)

После first draft:
- Designer показывает eng draft (Figma или prototype).
- Eng asks «что бы было tricky?», «есть API constraints?», «performance concerns?».
- Designer adjusts before going deep.

Без этого: designer спикает 2 weeks polishing, eng в handoff: «это нельзя build».

### 2.3. Pre-handoff review

За 1–2 дня до formal handoff:
- Eng smaller pass через final mockup.
- Catches last-minute concerns.
- Designer adjusts или confirms acceptable trade-off.

### 2.4. Handoff doc + Figma

Formal artifact (см. § 4).

### 2.5. Pair implementation (optional, high-leverage)

Designer sit with eng для:
- Complex motion / interactions.
- New shared component.
- First-time pattern.

30–60 min pair = saves 3+ hours back-and-forth.

### 2.6. Design QA на staging

Eng deploys to staging → designer reviews live → list of fixes (см. § 8).

### 2.7. Ship + post-ship audit

После ship:
- Designer checks production.
- Reports issues found.
- Updates DS docs если new pattern emerged.

---

## 3. Tools 2026 (handoff stack)

### 3.1. Figma Dev Mode

[Figma Dev Mode](https://www.figma.com/dev-mode/) — IDE-like view в Figma для eng:

- Code snippets (CSS, iOS Swift, Android Compose, Web React).
- Spacing/sizing measurements.
- Color values (hex, RGB, HSL).
- Typography specs.
- Component variants overview.
- Sticky annotations for designer notes.
- Sections / handoff markers.

Cost: $25/seat (2026 pricing), available на Professional+.

### 3.2. Annotations

Built-in feature в Dev Mode. Sticky notes on canvas:
- Spec values (e.g., «Animation: 200ms ease-out»).
- Behavior notes («Disabled when X = false»).
- A11y guidance («Pronounce as 'doh-vuh-tail'»).
- Edge cases.

**Best practice:** annotations live в Figma file, не в separate Notion. Single source of truth.

### 3.3. Code Connect

[Code Connect](https://help.figma.com/hc/en-us/articles/22035621934231) — links Figma component to actual React/Vue/SwiftUI component в codebase.

Workflow:
1. Eng decorates compeon в codebase: `// figma: <Button />`
2. Figma reads mapping → Dev Mode shows real component с props.
3. Designer changes Figma variant → eng знает какой prop в code соответствует.

Это closes loop. Без Code Connect — handoff в Figma «design Button с variant=primary», но в коде это `<button className="btn-primary">` или 17 разных implementations. С Code Connect — singular truth.

### 3.4. Figma MCP

[Figma MCP](https://www.figma.com/blog/introducing-figma-mcp-server/) — server, который IDEs (Claude Code, Cursor, Continue) читают.

Eng в Cursor:
```
"Implement frame at https://figma.com/.../?node-id=123 using our React DS"
```

Cursor через MCP читает frame, Variables, Components, Code Connect mappings → генерирует TSX, использующий именно реальные компоненты. Не shadcn-generic, а ваш `<Button>`.

К апрелю 2026 — open beta, working для most use cases.

См. [`../09_ai_design_tools/claude_skills_ecosystem.md`](../09_ai_design_tools/claude_skills_ecosystem.md).

### 3.5. Storybook

[Storybook](https://storybook.js.org/) — playground для components в коде. Designer + eng work там вместе:

- Eng создаёт story для каждого component variant.
- Designer reviews actual rendered behavior.
- Visual regression (Chromatic / Percy) catches unintended changes.

См. [`../07_design_tools/handoff_devmode_storybook.md`](../07_design_tools/handoff_devmode_storybook.md).

### 3.6. Specifically not used (legacy)

- **Zeplin** — был popular 2015–2020, к 2026 less, Figma Dev Mode replaced.
- **Avocode** — defunct.
- **InVision** — discontinued 2024.
- **Sketch + InVision** — gone.

Если company still on Zeplin / Sketch — это red flag, modernize.

---

## 4. Что включает handoff doc

Не нужен 30-page document. Минимум для each feature:

### 4.1. Project overview

```markdown
# [Feature Name]

**Owner:** designer + eng tech lead
**PM:** [name]
**Linear:** [link]
**Figma:** [link]
**Storybook:** [link, если applicable]
**Target ship:** [date]
**Audience:** [who uses this]
```

### 4.2. Key decisions (1 paragraph каждая)

```markdown
## Decisions

### Why side panel vs modal
Side panel для multi-step config — keeps context visible.
Modal forces context switch, не fits this workflow.
Source: 5 user-interviews + Linear/Notion comp study.
```

Saves «why?» questions in PR review.

### 4.3. Components used

```markdown
## Components

| Figma component | Code component | Notes |
|---|---|---|
| Button (primary, lg) | <Button variant="primary" size="lg"> | New variant, doesn't exist yet — see add to DS |
| SidePanel | <SidePanel> | Existing |
| Combobox | <Combobox> | Existing |
| EmptyState | <EmptyState> | Existing |
```

Если новый component требуется — separate doc, через DS governance (см. [`../05_design_systems/documentation_governance.md`](../05_design_systems/documentation_governance.md)).

### 4.4. Tokens

```markdown
## Tokens

Use semantic tokens only (never hex).
- bg: --color-bg-elevated
- text: --color-fg-primary
- spacing: --space-md (16px)
- radius: --radius-md (8px)
```

Code is ground truth для actual values, designer says только semantic name.

### 4.5. States

Critical. Designer enumerates each:

```markdown
## States

### Empty
Когда: user has no items configured.
Visual: EmptyState component + custom icon + 1 primary CTA.
Copy: "No webhooks yet. Create your first webhook to..."
[Figma frame link]

### Loading
Когда: API call in progress.
Visual: Skeleton row × 3, animated shimmer.
Behavior: Show after 200ms (avoid flash for fast load).
[Figma frame link]

### Error
Когда: API call fails.
Visual: ErrorState component + retry button.
Copy: "Couldn't load webhooks. Try again or contact support."
Behavior: Retry triggers fetch.
[Figma frame link]

### Success (default state with data)
[Figma frame link]
```

Без явного описания states — eng implements happy path only, ships broken edges.

### 4.6. Interactions / animations

```markdown
## Interactions

### Side panel open
Trigger: user clicks "Configure"
Animation: slide-in from right, 200ms ease-out
Backdrop: fade in 50% opacity, 150ms

### Form submit
Trigger: click Save
Behavior: button disable + spinner inline
Success: toast "Webhook created" appears 100ms later, slides up
Failure: error toast, side panel stays open, fields preserved

### Reduced motion
prefers-reduced-motion: opacity-only transitions, no slide
```

См. [`../07_design_tools/motion_rive_lottie.md`](../07_design_tools/motion_rive_lottie.md).

### 4.7. Accessibility

```markdown
## Accessibility

- Keyboard: Tab through fields в logical order. Esc closes panel.
- Focus: visible focus ring on every interactive (см. focus-visible token).
- ARIA: Side panel has aria-modal=true, aria-labelledby pointing to header.
- Screen reader: Form fields have explicit <label>; errors announced via aria-live="polite".
- Contrast: All text passes WCAG 2.1 AA (4.5:1 body, 3:1 large).
- Target size: Minimum 44×44 mobile, 24×24 desktop.
```

См. [`../06_accessibility/`](../06_accessibility/).

### 4.8. Edge cases

```markdown
## Edge Cases

- **Long URL** (>200 chars): truncate в middle с tooltip showing full URL.
- **Long header value** (>100 chars): wrap to next line, max 3 lines.
- **i18n / RTL**: Tested ar-SA, side panel mirrors. Truncation Arabic-aware.
- **Offline**: form preserves state локально, retries on reconnect.
- **Concurrent edit**: optimistic update, rollback с toast если server rejects.
- **Permission denied**: hide create CTA, show read-only banner.
```

Без edge cases — ship broken UI на 5% of users.

### 4.9. Out of scope (explicit)

```markdown
## Out of Scope (this iteration)

- Webhook templates (planned Q3)
- Bulk import (planned Q3)
- Visual webhook builder (no plans)
```

Prevents scope creep. PM/eng знает границы.

---

## 5. Что spec'ить, что не spec'ить

### 5.1. Spec (matters)

- **Semantic tokens** (color-fg-primary, не #1A1A1A).
- **Spacing tokens** (space-md, не 16px).
- **Component variants** (Button variant=primary size=lg).
- **States** (empty, loading, error, success).
- **A11y constraints** (keyboard, focus, ARIA, contrast).
- **Edge cases** (long text, i18n, offline, permission).
- **Animations** (timing, easing, choreography).
- **Responsive breakpoints** (where layout shifts).

### 5.2. Не spec'ить (waste of time)

- **Exact pixels** (eng uses CSS layout, не absolute positioning).
- **Exact hex values** (use tokens; if you specify hex, eng will use that and DS deviates).
- **Font weight numbers** (use token: text-body-default).
- **Specific shadow blur radius** (use elevation token).
- **«How to implement»** (eng's job; you describe what, not how).

Anti-pattern: 50-page spec. Eng не reads, gets info from Figma anyway. Lose-lose.

### 5.3. Border line cases

- **Animation timing** — spec semantic ('quick', 'standard', 'deliberate' tokens) + actual ms если no token exists.
- **Exact icon** — name from icon library, не SVG path.
- **Image asset** — link to source (Figma library, asset cloud) + alt text.

---

## 6. Annotations лучшие практики

### 6.1. Where to annotate

- **Component-level** (e.g., entire button) — top-level note.
- **Property-level** (e.g., disabled state) — direct annotation on variant.
- **Section-level** (e.g., entire form) — overview annotation.

### 6.2. What to annotate

- Behavior (interactions, states).
- A11y (ARIA labels, keyboard).
- Edge cases.
- Animation specs.
- Copy variants (длинные / короткие languages).

### 6.3. What NOT to annotate

- Visual specs (Dev Mode shows them).
- Tokens (Code Connect shows mapping).
- Implementation hints («use flexbox»).
- Personal opinions («I think this is best because...»).

### 6.4. Annotation hygiene

- Consistent vocabulary («Behavior:», «A11y:», «Edge:»).
- Concise (1–2 sentences per annotation).
- Pinned (так eng не lose в layers).
- Updated when design evolves (stale annotations worse than none).

---

## 7. AI-augmented handoff (2026 specific)

### 7.1. Figma MCP + Claude Code / Cursor

См. [`../09_ai_design_tools/claude_skills_ecosystem.md`](../09_ai_design_tools/claude_skills_ecosystem.md).

```bash
# Setup
claude mcp add --transport http figma https://mcp.figma.com/mcp

# In Claude Code
> Implement Figma frame
> https://www.figma.com/file/.../?node-id=123:456
> using our React DS, with tokens and Code Connect mappings
```

Claude reads frame, Variables, Components → generates TSX matching реальные components.

Designer review:
- Imports right? Should be `@/components/ui/button`, не `shadcn/ui/button`.
- Tokens used? Should be `bg-elevated`, не `bg-[#FAFAFA]`.
- States covered? If Figma showed only default, AI generates only default.

### 7.2. AI-generated handoff doc

Skill `dev-handoff` (см. [`../09_ai_design_tools/claude_skills_ecosystem.md`](../09_ai_design_tools/claude_skills_ecosystem.md) § 4.1):

```
> Use dev-handoff skill on
> https://www.figma.com/file/.../?node-id=123:456
> Output: handoff.md
```

Generates structured doc (per § 4 above). Designer reviews + adds context AI can't infer.

### 7.3. AI for QA (audit)

Skill `a11y-audit` на staging URL → severity-grouped issues (см. [`../09_ai_design_tools/claude_skills_ecosystem.md`](../09_ai_design_tools/claude_skills_ecosystem.md) § 4.2).

### 7.4. Cautions

AI generates **starting point**, не финал:
- Always review generated code.
- Always re-test a11y manually + automated.
- Never trust AI on edge cases — they're explicit context.

---

## 8. Design QA на staging

### 8.1. Process

1. Eng deploys feature to staging.
2. Eng tags designer in Linear / Slack: «Ready for design QA».
3. Designer opens staging URL.
4. Compares к Figma + handoff doc.
5. Captures issues:
   - Severity: blocker (ship-stopping), high (must fix), low (post-ship OK).
   - Screenshot + spec violation.
   - Linear issue (или comment в PR).
6. Eng fixes, re-tags.
7. Loop until no blockers.

### 8.2. QA checklist

```markdown
# Design QA Checklist

## Visual
- [ ] Spacing matches Figma (within 4px tolerance)
- [ ] Typography uses correct token (size, weight, leading)
- [ ] Colors use tokens (bg, fg, border)
- [ ] Icons correct size and stroke
- [ ] Border radius consistent

## States
- [ ] Default
- [ ] Hover
- [ ] Active / pressed
- [ ] Focus (keyboard nav)
- [ ] Disabled
- [ ] Loading (skeleton or spinner)
- [ ] Empty
- [ ] Error
- [ ] Success

## Responsive
- [ ] Mobile (375px)
- [ ] Tablet (768px)
- [ ] Desktop (1280px)
- [ ] Wide (1920px)
- [ ] Layout no overlap
- [ ] Tap targets ≥44×44 mobile

## A11y
- [ ] Keyboard nav (Tab, Shift+Tab, Esc)
- [ ] Focus visible (2px+, 3:1 contrast)
- [ ] Screen reader (VoiceOver Mac, NVDA Win) reads logically
- [ ] ARIA labels present and correct
- [ ] Form labels associated
- [ ] Error messages announced (aria-live)
- [ ] Color contrast 4.5:1 body, 3:1 large
- [ ] prefers-reduced-motion respected

## Animations
- [ ] Timing matches spec (within 50ms tolerance)
- [ ] Easing curves match (ease-out vs ease-in-out)
- [ ] No layout-trigger animations (transform/opacity only)
- [ ] No animation > 500ms
- [ ] Reduced motion: animations replaced with opacity

## Edge cases
- [ ] Long text (truncates / wraps correctly)
- [ ] Empty / no data state
- [ ] Loading / pending state
- [ ] Error / network failure state
- [ ] Long load time (>3s)
- [ ] i18n (test 1 RTL language: ar / he)
- [ ] Multi-line input
- [ ] Permission denied state

## Cross-browser
- [ ] Chrome
- [ ] Safari (Mac)
- [ ] Safari (iOS)
- [ ] Firefox
- [ ] Edge

## Performance
- [ ] LCP < 2.5s
- [ ] INP < 200ms
- [ ] CLS < 0.1
- [ ] No layout shift on load
```

Adapt для team. Save в Notion как template.

### 8.3. Severity guidelines

- **Blocker**: prevents shipping. A11y critical (no keyboard, no focus), broken layout breaking functionality, broken state (loading never resolves), legal/compliance issue.
- **High**: would notice immediately to user. Wrong color, wrong font, missing state, wrong copy.
- **Low**: noticeable to designer, not user. Spacing 4px off, hover micro-tweak, animation timing 100ms off.

Don't block ship over low. Track, schedule polish sprint.

### 8.4. Cadence

- **Per feature**: required, before merge.
- **Sprint-end design QA session** (1–2 hours): full pass через все feature work shipped в sprint, catch what slipped.

---

## 9. Working with Code Connect

### 9.1. Setup

Eng decorates code:

```typescript
// Button.tsx
import { figma } from '@figma/code-connect'

export const Button = (...) => { ... }

figma.connect(Button, "https://www.figma.com/file/.../button-component", {
  variant: { Variant: { Primary: "primary", Secondary: "secondary" } },
  size: { Size: { Sm: "sm", Md: "md", Lg: "lg" } },
  props: {
    children: figma.children("*")
  },
  example: ({ variant, size, children }) => (
    <Button variant={variant} size={size}>{children}</Button>
  )
})
```

Now Figma Dev Mode shows actual `<Button variant="primary" size="lg">` — not generic CSS.

### 9.2. Designer responsibility

- Maintain Figma component to match real component (variants align).
- Notify eng when designed new variant — needs Code Connect entry.
- Audit раз в quarter: are mappings still accurate?

### 9.3. Eng responsibility

- Add Code Connect entry для каждого новый component.
- Update when refactoring.

См. [Code Connect docs](https://www.figma.com/code-connect-docs/).

---

## 10. Anti-patterns

### 10.1. Throw over the fence

Designer hands Figma + leaves. Eng surprised by missing states, edge cases, a11y. Loop continuous.

### 10.2. 50-page handoff doc

Eng не reads. Designer wasted 8 hours writing.

### 10.3. Hex everywhere

«Spacing 13px, color #1A1B22» — hardcoded. DS ignored. Drift starts day 1.

### 10.4. Ignore states

Spec only happy path. Eng implements only happy path. Shipped product breaks on edge.

### 10.5. No Storybook

Eng can't see components in isolation. Designer can't review without staging deploy. Slow feedback loop.

### 10.6. No design QA

Eng ships without designer review. 6 weeks later — designer notices wrong color, wrong spacing, missing animation. Hard to fix retroactively.

### 10.7. Designer fixes via PR comments

Designer comments на eng PR: «move 4px left, change padding to 12px». Reasonable for 2 issues. For 30 — exhausting; pair instead.

### 10.8. AI-generated code без review

Cursor + Figma MCP generates 200-line component. Designer + eng both don't fully read. 10 bugs sneak in.

### 10.9. Skipping mid-design check-in

Designer polishes 2 weeks. Eng кickoff comments: «can't build this». Rework 2 weeks.

### 10.10. Out-of-date Figma

Designer ships v3, but Figma file shows v1. New eng joins, implements wrong version. Always update Figma post-ship.

---

## 11. Common edge cases список (паттерны)

Использовать как checklist при design каждого feature:

### 11.1. Текст
- Long username / email
- Long product name
- Long URL
- Empty fields
- Special characters (`<>&"`)
- Emoji / Unicode
- RTL languages (Arabic, Hebrew)
- CJK languages (Chinese / Japanese / Korean — different widths)
- Pluralization (1 item vs 2 items)
- Numbers (1, 1k, 1M, 1B; commas vs dots в локали)
- Dates / times (ISO, locale-specific, relative)

### 11.2. Data
- Empty list
- Single item
- 1000s items (pagination, virtualization)
- Loading
- Error / network failure
- Stale (offline, conflict resolution)

### 11.3. Permission
- Logged out
- Logged in, no access
- Logged in, read-only
- Logged in, full access
- Plan limit reached (free tier)

### 11.4. Network / device
- Slow network (>3s LCP)
- Offline
- Mobile / tablet / desktop / wide
- Touch / mouse / keyboard / screen reader
- Light / dark mode
- High contrast mode
- prefers-reduced-motion
- Browser zoom 200%

### 11.5. Time
- New user (first session)
- Returning user (with state)
- Power user (knows shortcuts)
- After major update (transition)

См. [`../03_ux_design/empty_error_loading_states.md`](../03_ux_design/empty_error_loading_states.md).

---

## 12. Working examples (companies 2026)

### 12.1. Linear
Code Connect heavily used. Designer + eng pair for new components. Storybook + Chromatic для visual regression.
[Linear blog](https://linear.app/blog).

### 12.2. Vercel
DE roles eliminate handoff for many surfaces (one person designs + builds). For multi-team work — Figma MCP + Claude Code pipeline.
[Vercel blog](https://vercel.com/blog).

### 12.3. Stripe
Documentation-heavy. Every new component goes через RFC. Code Connect для core DS. Strong design QA culture.

### 12.4. Figma (внутренне)
Dev Mode + annotations. Multiplayer Figma + comments. Strong DS governance.

### 12.5. Shopify
Polaris DS — extensively documented. Handoff via Polaris docs + Storybook. Cross-functional QA sessions.

---

## 13. Further reading

- [Figma Dev Mode docs](https://www.figma.com/dev-mode/) — official
- [Code Connect docs](https://www.figma.com/code-connect-docs/) — setup guide
- [Figma MCP guide](https://help.figma.com/hc/en-us/articles/32132100833559-Guide-to-the-Figma-MCP-server) — IDE integration
- [Storybook docs](https://storybook.js.org/docs/) — component playground
- [Chromatic](https://www.chromatic.com/) — visual regression CI
- [Brad Frost: Atomic Design](https://atomicdesign.bradfrost.com/) — DS thinking
- [Linear blog: Design + Eng workflow](https://linear.app/blog) — real practice
- [Stripe Design Documentation](https://stripe.com/blog) — examples из Stripe
- [WCAG 2.1 quick reference](https://www.w3.org/WAI/WCAG21/quickref/) — for QA checklist

---

## Cross-references

- [`01_daily_process.md`](01_daily_process.md) — handoff в day workflow
- [`02_agile_scrum_for_designers.md`](02_agile_scrum_for_designers.md) — process around handoff
- [`03_design_critique.md`](03_design_critique.md) — internal review before handoff
- [`04_stakeholder_communication.md`](04_stakeholder_communication.md) — communicating с eng team
- [`../03_ux_design/empty_error_loading_states.md`](../03_ux_design/empty_error_loading_states.md) — states detail
- [`../05_design_systems/design_tokens.md`](../05_design_systems/design_tokens.md) — tokens foundation
- [`../05_design_systems/component_architecture.md`](../05_design_systems/component_architecture.md) — component contracts
- [`../05_design_systems/documentation_governance.md`](../05_design_systems/documentation_governance.md) — DS process
- [`../06_accessibility/`](../06_accessibility/) — a11y foundation
- [`../07_design_tools/handoff_devmode_storybook.md`](../07_design_tools/handoff_devmode_storybook.md) — tooling deep dive
- [`../09_ai_design_tools/claude_skills_ecosystem.md`](../09_ai_design_tools/claude_skills_ecosystem.md) — AI-augmented handoff
- [`../09_ai_design_tools/design_engineer_future.md`](../09_ai_design_tools/design_engineer_future.md) — DE eliminates handoff

---

## Changelog

- **2026-04-20** — создан. Контекст: Figma Dev Mode стандарт, Code Connect mature, Figma MCP open beta март 2026, AI-augmented handoff via Claude Code. Структура: continuous process, tools 2026, handoff doc anatomy, what to spec / not spec, annotations, AI-augmented, design QA staging checklist, anti-patterns, common edge cases.
