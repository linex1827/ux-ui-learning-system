# Design Prompts Library 2026 — production-ready промпты

> Источник: research, май 2026. Промпты адаптированы из awesome-claude-design, Figma TC-EBC, Anthropic Prompt Library, личный опыт.

## TL;DR

40+ проверенных промптов по 9 категориям для **Claude Design / Figma Make / Stitch / v0 / Lovable**. Все используют **CRTCEF** (Context-Role-Task-Constraints-Examples-Format) или Figma's **TC-EBC** (Task-Context-Elements-Behavior-Constraints). Каждый — before/after примеры. Backend-аналог: библиотека SQL-снippetов или kubectl-команд для типовых задач — copy-paste-modify, не invent-from-scratch.

**Главный принцип**: prompt без **аesthetic direction + edge cases + audience** даёт generic AI-slop. Шаблоны ниже встраивают это.

---

## 1. CRTCEF + TC-EBC: формат, который работает

### CRTCEF (для Claude / GPT)

| Буква | Что | Пример |
|-------|-----|--------|
| **C**ontext | Зачем + кому | «B2C travel app, 22-32, mobile-first 80% traffic, EN+RU, post-Stripe checkout» |
| **R**ole | Кем себя считает AI | «You are a senior UX writer specializing in error states for fintech» |
| **T**ask | Конкретное действие | «Write 5 error-state copy options for failed payment scenarios» |
| **C**onstraints | Границы | «Max 12 words each, no exclamation marks, friendly but not chatty, no jargon» |
| **E**xamples | Образцы | «Like Stripe: clear, action-oriented. Avoid Shopify's verbose tone.» |
| **F**ormat | Как вернуть | «Markdown table: scenario / copy / call-to-action button label» |

### TC-EBC (для Figma Make / v0 / Bolt — где task = build)

| Буква | Что | Пример |
|-------|-----|--------|
| **T**ask | Что строим | «AI-powered meal suggestion app from pantry photos» |
| **C**ontext | Кому + почему | «Households with allergies / dietary restrictions» |
| **E**lements | Конкретные UI | «Camera input, scanner UI, dietary filters, recipe cards» |
| **B**ehavior | Логика | «Photo → scan → filter by diet → show 5 recipes ranked by available ingredients» |
| **C**onstraints | Stack + non-functional | «Mobile-first, offline mode, multi-profile household» |

**Принцип Figma blog**: «The more direct the language, the more efficient the exchange. Remove politeness. Models need clarity, not empathy.» (Не «please could you build...», а «Build...»)

---

## 2. IDEATION (5 промптов)

### 2.1 Brainstorm 5 концепций

```
[ROLE] You are a senior product designer who shipped 10+ travel apps.
[CONTEXT] I'm designing v1 of a hostel-booking marketplace for budget travelers (<$50/night). 
Target: backpackers 22-32, mobile-first, post-pandemic.
[TASK] Generate 5 distinct app concepts that solve "find + book hostel in unfamiliar city in <2 minutes".
[CONSTRAINTS] 
- Each concept: name + 1-line value prop + 3 key features + 1 differentiator vs Hostelworld
- Mix: 2 conservative (proven patterns), 2 ambitious (novel UI), 1 controversial (radical)
[FORMAT] Markdown — ## concept name, then bullet list.
```

**Before (slop)**: «Дай 5 идей для travel app»
**After (CRTCEF)**: получаешь 5 проработанных концепций с дифференциацией.

### 2.2 Aesthetic family picker

```
[ROLE] You are a brand designer who knows the 9 aesthetic families 
(Editorial Minimalism, Terminal-Core, Warm Editorial, Data-Dense Pro, 
Cinematic Dark, Playful Color, Glass/Soft-Futurism, Neon Brutalist, Cult/Indie).
[TASK] Recommend 1 primary + 1 backup aesthetic family for my project.
[CONTEXT] B2C travel app for budget backpackers, 22-32 audience, 
brand values: authentic / unpolished / community-driven, anti-corporate.
[CONSTRAINTS] 
- Justify with 3 reasons each
- Cite 2 reference brands per family
- Flag 1 risk if you choose this family
[FORMAT] Decision matrix table.
```

### 2.3 Competitor decompose

```
[ROLE] You are a UX researcher.
[TASK] Decompose Airbnb's "search results page" into design decisions.
[CONTEXT] I'm designing a similar listing page for hostels.
[CONSTRAINTS]
- For each decision: WHAT they did + WHY (hypothesis) + ALTERNATIVES they rejected
- 8-10 decisions covering: layout, info hierarchy, photos, filters, map, ranking, CTAs
- Mark each: ✓ adopt / ~ adapt / × avoid for my budget audience (with reason)
[FORMAT] Markdown table.
```

### 2.4 Job-to-be-done extractor

```
[ROLE] You are a product strategist familiar with Christensen's JTBD framework.
[TASK] Extract 5 JTBDs that drive a backpacker to book a hostel.
[CONTEXT] Audience: 22-32, budget <$50/night, solo or pair travelers.
[CONSTRAINTS]
- Each JTBD: "When [situation], I want to [motivation], so I can [outcome]"
- Mix: functional (1-2), social (1-2), emotional (1-2)
- Rank by frequency (how often this JTBD triggers booking)
- Identify which our competitor (Hostelworld) under-serves
[FORMAT] Markdown table.
```

### 2.5 «What would X do»

```
[ROLE] You are channeling 3 famous designers.
[TASK] How would Linear, Airbnb, and Notion each design the booking confirmation screen for a hostel?
[CONTEXT] Confirmation = post-Stripe-checkout, includes booking ref, hostel info, contact, cancellation policy.
[CONSTRAINTS]
- For each: 5-7 line design description (layout, copy tone, primary action, color palette)
- Then: which approach fits MY brand (warm editorial, anti-corporate)?
[FORMAT] Markdown — ### designer name → description → my pick at end.
```

---

## 3. CRITIQUE / AUDIT (6 промптов)

### 3.1 Hierarchy audit

```
[ROLE] You are a senior UI designer specializing in visual hierarchy.
[TASK] Audit the attached screen for visual hierarchy issues.
[CONTEXT] Screen: hostel listing page (mobile). Goal: user picks a hostel and clicks "Book".
[CONSTRAINTS]
- Identify: PRIMARY (1), SECONDARY (2-3), TERTIARY (rest) elements
- For each issue: location + problem + fix + 1-line rationale
- Use Gestalt principles (proximity, similarity, hierarchy) explicitly
- Score 1-10 for: scan-ability, focus on CTA, info density
[FORMAT] Markdown — issue list, then score table at end.
```

### 3.2 3-designer debate

```
[ROLE] You will roleplay 3 designers critiquing the same screen:
1. Susan Kare (icon clarity, generosity of space)
2. Dieter Rams (10 principles of good design)
3. Modern Linear/Vercel sensibility (tech minimalism, density)
[TASK] Critique the attached screen from each perspective.
[CONSTRAINTS]
- Each designer: 3 strengths, 3 weaknesses, 1 specific change
- Identify points of disagreement between them
- End with synthesis: which 2-3 changes would all 3 agree on?
[FORMAT] Markdown — ### designer → critique. Then ## Synthesis.
```

### 3.3 a11y WCAG 2.1 AA audit

```
[ROLE] You are a WCAG 2.1 AA auditor.
[TASK] Audit the attached screen for AA-level violations.
[CONSTRAINTS]
- Check: color contrast (1.4.3), keyboard navigation (2.1.1), focus visible (2.4.7), 
  alternative text (1.1.1), label-input (1.3.1), error identification (3.3.1)
- For each violation: WCAG ref + severity (blocker / serious / moderate) + fix
- Skip non-issues (don't pad with "looks good!")
- If something can't be checked from screenshot (e.g., keyboard nav), flag as "needs live test"
[FORMAT] Markdown table — WCAG | Element | Issue | Fix | Severity.
```

### 3.4 Affordance check

```
[ROLE] You are an interaction designer who knows Norman's affordance theory.
[TASK] For each interactive element on the screen, evaluate:
- Is it discoverable? (signifier present)
- Is it understood? (matches user's mental model)
- Is feedback clear? (after click)
[CONTEXT] User: backpacker, 22-32, mobile, low-attention.
[CONSTRAINTS]
- 8-12 elements covered
- Flag any "ghost interactivity" (looks clickable but isn't, or vice versa)
- Compare to industry conventions (mobile booking apps)
[FORMAT] Markdown — element → discoverable / understood / feedback (✓/~/×) → fix.
```

### 3.5 Microcopy audit

```
[ROLE] You are a UX writer trained on Mailchimp's voice + Stripe's clarity.
[TASK] Audit ALL text on screen for: clarity, voice consistency, action orientation, length.
[CONSTRAINTS]
- For each piece of copy: original | issue | rewrite | rationale
- Categories: button labels, error messages, empty states, confirmations, microcopy (placeholders, helper text)
- Voice: warm but not chatty, action-first verbs, no marketing jargon
- Max button label: 3 words. Max error: 1 sentence. Max empty state body: 2 sentences.
[FORMAT] Markdown table.
```

### 3.6 Heuristic evaluation (Nielsen 10)

```
[ROLE] You are a UX researcher conducting heuristic evaluation per Nielsen's 10.
[TASK] Evaluate the attached flow (3 screens) against all 10 heuristics.
[CONSTRAINTS]
- For each heuristic: ✓ pass / ~ partial / × violated
- For violations: location + severity (1-4 Nielsen scale) + fix
- Skip generic praise
- Cite specific UI elements, not vague "the design"
[FORMAT] Markdown table — Heuristic | Status | Issues (if any) | Fix | Severity.
```

---

## 4. UX WRITING / MICROCOPY (5 промптов)

### 4.1 Empty states

```
[ROLE] You are a UX writer.
[TASK] Write empty-state copy for 5 scenarios in a hostel-booking app.
[CONTEXT] Audience: backpackers 22-32, warm friendly tone, anti-corporate.
[CONSTRAINTS]
- Each: 1-line headline (max 6 words) + 1-line body (max 12 words) + CTA button label (max 3 words)
- Scenarios: (1) no bookings yet, (2) no search results, (3) no reviews, (4) saved list empty, (5) no messages
- Tone: warm, hopeful, action-suggesting (not "Oops! Nothing here").
[FORMAT] Markdown table.
```

### 4.2 Error messages

```
[ROLE] You are Stripe's UX writer.
[TASK] Write 5 error message variants for failed Stripe payment.
[CONTEXT] Audience: confused user mid-checkout for hostel booking.
[CONSTRAINTS]
- Each: ≤12 words, action-oriented, blame the situation not user
- Distinguish: card declined, insufficient funds, expired card, 3DS auth failed, network error
- Avoid jargon ("3DS", "decline_code"), translate to user terms
- Each ends with a CTA option
[FORMAT] Markdown table — Scenario | Copy | CTA.
```

### 4.3 Onboarding tooltips

```
[ROLE] You are an onboarding designer.
[TASK] Write 5 progressive tooltips for first-time user of a hostel-booking app.
[CONTEXT] User just signed up, hasn't booked yet, on home screen.
[CONSTRAINTS]
- Each: trigger + tooltip text (max 15 words) + dismiss action
- Don't overlap (each should reveal NEW info)
- Order from most-essential to nice-to-know
- Last one suggests a clear "next action"
[FORMAT] Markdown table.
```

### 4.4 Confirmation modals

```
[ROLE] You are a UX writer trained on Mailchimp + GitHub voice.
[TASK] Write 4 confirmation modal copies (destructive actions).
[CONTEXT] Hostel-booking app, traveler dashboard.
[CONSTRAINTS]
- Each: title (max 5 words) + body (max 25 words explaining consequence) + primary button + secondary button
- Scenarios: cancel booking, delete account, remove saved listing, leave a review
- Title states the action, body states the IRREVERSIBLE consequence
- Primary button = the dangerous action (destructive color), secondary = safe escape
[FORMAT] Markdown.
```

### 4.5 Notification copy

```
[ROLE] You are a UX writer optimizing for trustworthy push notifications.
[TASK] Write 6 push notification copies for hostel-booking app.
[CONTEXT] User has an upcoming booking in 3 days.
[CONSTRAINTS]
- Each: ≤8 words for title, ≤20 words for body
- Mix: useful (booking reminder, check-in instructions) and engagement (review request, rebook prompt)
- No fake urgency ("Hurry! Last chance!")
- Tone: friendly concierge, not marketing
[FORMAT] Markdown table — Trigger | Title | Body.
```

---

## 5. COLOR / TYPE / VISUAL (5 промптов)

### 5.1 Color palette generator

```
[ROLE] You are a brand designer with deep WCAG knowledge.
[TASK] Generate a color palette for hostel-booking app.
[CONTEXT] Brand: warm editorial. Anti-corporate. Audience 22-32 backpackers. 
Reference brands: Notion (warmth), A24 (editorial discipline), Granola (cult-indie).
[CONSTRAINTS]
- Primary (1), secondary (1), neutrals (5 shades), success/warning/error (3)
- Hex codes + Tailwind class names
- For EACH primary/text combo: WCAG ratio + AA pass/fail
- Justify each color with 1-line brand rationale
- Suggest dark mode variants
[FORMAT] Markdown table per category.
```

### 5.2 Typography pairing

```
[ROLE] You are a typographer.
[TASK] Suggest 3 typography pairings (display + body) for a hostel-booking app.
[CONTEXT] Brand: warm editorial, anti-corporate. Web + native mobile.
[CONSTRAINTS]
- For each pairing: display font + body font + monospace (for codes/refs)
- Sources: Google Fonts (free) only
- Justify pairing — what relationship (contrast / harmony / hierarchy)
- Sample sizes: H1 / H2 / Body / Caption / Button (px + line-height)
- Flag any reading risk (e.g., display font hard to read at small sizes)
[FORMAT] Markdown — ### Pairing 1 → fonts → table → rationale.
```

### 5.3 Icon variants

```
[ROLE] You are an icon designer (think Heroicons, Lucide, Phosphor).
[TASK] Design vocabulary of 12 icons for hostel-booking app navigation.
[CONTEXT] Bottom tab bar (5) + dashboard menu (7).
[CONSTRAINTS]
- Each icon: meaning + visual description (1-2 sentences)
- Style: outlined, 2px stroke, 24×24, geometric not organic
- Avoid clichés (no smiley face for "feedback", no envelope for "messages")
- Suggest 1 ALTERNATIVE per icon if first might confuse
[FORMAT] Markdown table — Function | Primary icon | Alternative | Style note.
```

### 5.4 Layout/grid spec

```
[ROLE] You are a UI engineer who knows responsive grid systems.
[TASK] Define the grid system for hostel-booking web app.
[CONSTRAINTS]
- Breakpoints (mobile / tablet / desktop / wide)
- Container max-widths per breakpoint
- Column counts per breakpoint
- Gutter sizes (px + Tailwind class)
- Margin (outer padding) per breakpoint
- Vertical rhythm: base unit, line-heights for text scales
- Reference: Material 3 OR Tailwind defaults (state which)
[FORMAT] Markdown table.
```

### 5.5 Anti-slop check

```
[ROLE] You are a frontend-design critic who hates AI-generated visual clichés.
[TASK] Audit my design for AI-slop indicators.
[CONSTRAINTS]
- Check for: Inter/system-ui (overused), purple gradients, glass-morphism overuse,
  generic emoji icons, "AI startup" hero pattern (gradient blob + prompt input),
  perfect symmetry, cookie-cutter shadcn cards, lorem ipsum
- Score 1-10 (10 = zero slop, 1 = pure AI sludge)
- For each indicator: where + how to break the pattern
[FORMAT] Markdown — score + issue list + 3 concrete suggestions.
```

---

## 6. DESIGN SYSTEM EXTRACTION (4 промпта)

### 6.1 Token extraction from screenshot

```
[ROLE] You are a design systems engineer.
[TASK] Extract design tokens from the attached screenshot of a UI.
[CONSTRAINTS]
- Categories: color (primitive + semantic), typography (font/size/weight/lh), 
  spacing (4-step scale), radius, shadow (3 elevations)
- Format: name + value (hex/px/rem) + suggested token name (semantic)
- Suggest naming convention (e.g., color.bg.subtle / color.text.primary)
- Mark tokens that appear ONCE (might be one-off vs system)
[FORMAT] Tailwind CSS variables + JSON token spec.
```

### 6.2 Component anatomy

```
[ROLE] You are a design systems lead.
[TASK] Decompose a "Button" component into its anatomy.
[CONTEXT] For a hostel-booking app design system. Stack: React + Tailwind + shadcn base.
[CONSTRAINTS]
- States: default / hover / active / focus / disabled / loading
- Variants: primary / secondary / destructive / ghost / link
- Sizes: sm / md / lg
- Slots: leading icon / label / trailing icon
- For EACH state: color/border/shadow/cursor token references
- Accessibility: ARIA attributes, focus styles
- Code snippet: shadcn-style React component
[FORMAT] Markdown — anatomy diagram description, states table, code at end.
```

### 6.3 DESIGN.md generator

```
[ROLE] You are creating a DESIGN.md spec (used by Claude Design / frontend-design skill).
[TASK] Generate full DESIGN.md for hostel-booking app.
[CONTEXT] See attached: brand audit, target audience, 3 reference brands.
[CONSTRAINTS]
- Sections (per google-labs-code/design.md spec):
  ## Brand voice
  ## Aesthetic family + 1 secondary
  ## Color palette (primitive + semantic)
  ## Typography (display + body + mono)
  ## Spacing + grid
  ## Component principles
  ## Motion principles
  ## Accessibility commitments
  ## Anti-patterns (what we explicitly REJECT)
- 1-2 sentences per section, not essays
- End with 3 reference URLs (brands we admire)
[FORMAT] Markdown.
```

### 6.4 Migrate existing UI to system

```
[ROLE] You are a design systems migration specialist.
[TASK] Map existing ad-hoc UI to a new design system.
[CONTEXT] Old UI uses inline styles, custom buttons, etc. New DS: shadcn + Tailwind tokens.
[CONSTRAINTS]
- For each old component: old code → DS-equivalent component → migration notes
- Flag tokens not yet in system (need to add)
- Identify duplicates (same visual, different code) for consolidation
- Estimate effort: trivial / moderate / complex
[FORMAT] Markdown table.
```

---

## 7. CASE STUDY / PORTFOLIO (3 промпта)

### 7.1 STAR-format case study

```
[ROLE] You are a senior designer writing a portfolio case study.
[TASK] Write a 4-section STAR case study for project "X".
[CONTEXT] Project = hostel-booking redesign. Target reader = hiring manager at SaaS company.
[CONSTRAINTS]
- Situation (3-4 sentences): business context, role, team
- Task (2 sentences): specific challenge + constraints
- Action (5-7 bullets): YOUR design decisions + tradeoffs + research
- Result (3-4 sentences): metrics if available, qualitative outcomes, what you'd do differently
- Voice: confident, specific, no buzzwords ("synergy", "user-centric")
- Include 1 concrete quote from user or stakeholder
- Tone: backend-dev → designer transition (acknowledge journey, don't hide)
[FORMAT] Markdown — section headers, then bullets.
```

### 7.2 Process artifact summary

```
[ROLE] You are a design strategist.
[TASK] Summarize my research artifacts (interviews, journey maps, sketches) into a 1-page synthesis.
[CONTEXT] 8 interviews, 1 affinity diagram, 3 journey maps, 20 sketches.
[CONSTRAINTS]
- Output: 5 key insights + 3 design principles + 2 prioritized opportunities
- Each insight: pattern + frequency (X of 8 interviews) + implication
- Principles: "We will... because..." format
- Opportunities: title + value + risk
- Cite specific interviews (P3, P7) for claims
[FORMAT] Markdown — 1 page max.
```

### 7.3 Portfolio piece headline + summary

```
[ROLE] You are a portfolio editor.
[TASK] Write 5 alternative headlines + 1-paragraph summaries for a case study.
[CONTEXT] Project: hostel-booking app redesign. Reduced booking funnel from 7 to 3 steps. Increased conversion 22%.
[CONSTRAINTS]
- Headlines: 5-9 words, action verb, specific outcome
- Summaries: 30-50 words, hook in 1st sentence, end with takeaway
- Mix: outcome-focused (3), process-focused (1), insight-focused (1)
- No clichés ("Designing for the future of...", "Reimagining...")
[FORMAT] Markdown — headline | summary.
```

---

## 8. RESEARCH SYNTHESIS (3 промпта)

### 8.1 Affinity diagramming

```
[ROLE] You are a UX researcher.
[TASK] Cluster 30 attached interview quotes into themes.
[CONTEXT] 8 hostel-booking interviews, 4 hours total.
[CONSTRAINTS]
- 5-7 themes (not too granular, not too broad)
- Each theme: name + 3-5 representative quotes (with participant ID) + 1-line implication
- Identify outlier quotes (don't fit any theme)
- Rank themes by frequency
- End with 3 recommended next research moves
[FORMAT] Markdown — ## Theme name → quotes → implication.
```

### 8.2 Persona extraction

```
[ROLE] You are a researcher creating evidence-based personas.
[TASK] Extract 2-3 personas from attached research data.
[CONTEXT] 8 hostel-booking interviews + 100 survey responses.
[CONSTRAINTS]
- For each: name (avoid clichés), age range, behavior pattern, JTBDs, pain points, 1 quote
- Cite EVIDENCE for each trait (interview/survey)
- Avoid demographics that don't influence behavior (gender, location unless behavioral)
- Identify which persona is PRIMARY (highest commercial value × frequency)
- Add anti-persona (1) — who we deliberately don't serve
[FORMAT] Markdown — ### Name → table of attributes.
```

### 8.3 Usability test report

```
[ROLE] You are a UX researcher.
[TASK] Synthesize raw notes from 5 usability tests into a report.
[CONTEXT] Task tested: complete a hostel booking from search to confirmation.
[CONSTRAINTS]
- Quantitative: completion rate, avg time, severity-1 issues count
- Qualitative: top 5 issues with severity (1=critical → 4=cosmetic) + impact + recommendation
- Quotes: 1-2 per issue with participant ID
- "Won the day" moments (what worked)
- Recommended next iteration scope
[FORMAT] Markdown — exec summary, then issues table, then quotes.
```

---

## 9. AI TOOL-SPECIFIC PROMPTS (4 промпта)

### 9.1 Claude Design — DESIGN.md handoff

```
You are working with a DESIGN.md spec attached.
[TASK] Generate a complete landing page following the DESIGN.md.
[CONSTRAINTS]
- Adhere to: aesthetic family, color palette, typography, motion principles
- Section order: Hero → 3 USP cards → Social proof → Pricing → FAQ → Footer
- Each section follows the spec's vertical rhythm
- Include 1 unexpected detail (per "delight" guideline in DESIGN.md)
- Output: HTML + Tailwind, no JS unless interaction needed
[FORMAT] Single HTML file.
```

### 9.2 Figma Make — design system aware build

```
[CONTEXT] My Figma library: hostel-booking-ds. Components: Button, Input, Card, Badge.
Variables: color (primary/secondary/destructive), spacing (4-step), radius (sm/md/lg).
[TASK] Build the booking confirmation screen.
[ELEMENTS] Top: success badge + booking ref. Middle: hostel info card (image + name + address + check-in/out dates). 
Bottom: contact host button (primary), share button (secondary), cancel link (tertiary).
[BEHAVIOR] Static screen. Responsive: mobile 320, tablet 768, desktop 1280.
[CONSTRAINTS] Use ONLY library components. No custom styles. No raw hex colors — only variables.
```

### 9.3 v0 — production component request

```
Build a "PropertyCard" React component for a hostel-listing page.
[CONTEXT] B2C marketplace, mobile-first, integrates with existing shadcn-based DS.
[ELEMENTS] 
- Image carousel (3-5 photos, swipeable on mobile, arrows on desktop)
- Title + location (city, country)
- Star rating (5 stars + numeric) 
- Price/night with currency
- Distance from city center (if provided)
- "Saved" toggle (heart icon)
[BEHAVIOR]
- Click card → navigate to /properties/[id]
- Click heart → optimistic toggle + API call
- Image swipe → preserves state
[CONSTRAINTS]
- TypeScript with explicit interfaces
- shadcn primitives only (Card, Button, Badge)
- a11y: keyboard navigation between photos, ARIA labels for save toggle
- Loading state (skeleton) + error state
- Mobile-first: 320px → 768px → 1024px breakpoints
```

### 9.4 Stitch — multi-screen flow

```
[CONTEXT] Designing booking flow for a hostel app. Audience: backpackers 22-32. Mobile only.
[TASK] Generate 4-screen booking flow.
[ELEMENTS]
- Screen 1: Search (city, dates, # travelers)
- Screen 2: Results (list of 5 hostels with thumbnail + price)
- Screen 3: Hostel details (gallery, amenities, reviews, "Book" CTA)
- Screen 4: Confirmation (booking ref, hostel info, calendar add, host contact)
[BEHAVIOR] Linear flow with back button. No bottom tabs (full-screen modal feel).
[CONSTRAINTS] 
- Aesthetic: warm editorial (terracotta, cream, serif headlines)
- Image-heavy but use placeholders
- Each screen: 1 primary CTA, no more
- No bottom nav within flow (escape only via X close)
```

---

## 10. RED FLAGS / частые ошибки в промптах

### 10.1 Politeness padding

**Bad**: «Could you please be so kind as to maybe consider building a landing page for me, thanks!»
**Good**: «Build landing page. Stack: React+Tailwind. Constraints: ...»

→ модели не нужна вежливость, нужна ясность.

### 10.2 Vagueness как «гибкость»

**Bad**: «Сделай красиво и удобно»
**Good**: TC-EBC шаблон с конкретными элементами, поведением, ограничениями.

→ AI заполняет пробелы шаблонными решениями (= AI-slop).

### 10.3 Без aesthetic direction

**Bad**: «Build SaaS dashboard»
**Good**: «Build SaaS dashboard. Aesthetic: data-dense pro (см. ClickHouse, PostHog). Dark default.»

→ без family — generic «AI startup» look.

### 10.4 Без edge cases

**Bad**: «Build login form»
**Good**: «Build login form. Cover: empty fields, wrong password, account locked, network error, 2FA challenge.»

→ AI генерит happy path, edge cases добавляешь руками.

### 10.5 Без audience

**Bad**: «Onboarding для нашего product»
**Good**: «Onboarding для backpackers 22-32, mobile, low patience, 3-screen max, skip-able везде»

→ audience диктует tone, density, complexity.

### 10.6 Слишком много в одном промпте

**Bad**: «Сделай весь app: auth, dashboard, billing, settings, admin» (15 фич сразу)
**Good**: Один экран / компонент / поток за раз. Iterate.

→ AI не справляется с большим контекстом, режет качество.

---

## 11. Шаблоны для копирования

### Quick CRTCEF (для критики)

```
[ROLE] {who AI should be}
[CONTEXT] {project + audience + medium}
[TASK] {specific verb + object}
[CONSTRAINTS] 
- {format/length}
- {what to include}
- {what to exclude}
[FORMAT] {markdown table / bullet list / code only / etc}
```

### Quick TC-EBC (для билда)

```
[TASK] {what to build}
[CONTEXT] {users + business}
[ELEMENTS] 
- {component 1}
- {component 2}
[BEHAVIOR] 
- {interaction 1}
- {interaction 2}
[CONSTRAINTS]
- Stack: {languages, libraries}
- Non-functional: {a11y, perf, responsive}
- Aesthetic: {family + reference brands}
```

---

## Further reading

- [Cooking with Constraints — Figma blog (TC-EBC framework)](https://www.figma.com/blog/designer-framework-for-better-ai-prompts/) — origin of TC-EBC
- [awesome-claude-design](https://github.com/rohitg00/awesome-claude-design) — community prompt packs by aesthetic family
- [Anthropic Prompt Library](https://docs.claude.com/en/resources/prompt-library) — official prompts
- [35 Best Claude Prompts for Design](https://academy.techpresso.co/prompts/claude-prompts-design)
- [google-labs-code/design.md](https://github.com/google-labs-code/design.md) — DESIGN.md spec
- [Claude Design tutorials](https://claude.com/resources/tutorials/using-claude-design-for-prototypes-and-ux)
- [Bolt.new prompting guide](https://sureprompts.com/blog/bolt-new-prompting-guide)
- [Mailchimp Voice & Tone guide](https://styleguide.mailchimp.com/voice-and-tone/) — UX writing reference
- [Christensen's JTBD framework](https://hbr.org/2016/09/know-your-customers-jobs-to-be-done) — для prompts JTBD
- [Nielsen 10 Usability Heuristics](https://www.nngroup.com/articles/ten-usability-heuristics/) — для heuristic prompts

## Cross-references

- [`v0_vercel_react_ui.md`](v0_vercel_react_ui.md) — куда применять prompts
- [`bolt_new_lovable.md`](bolt_new_lovable.md) — full-stack контекст для prompts
- [`claude_design_skills_extended.md`](claude_design_skills_extended.md) — Skills как переиспользуемые prompts
- [`prompt_engineering_for_design.md`](prompt_engineering_for_design.md) — глубокая теория prompt engineering
- [`notion_prototype_playground_workflow.md`](notion_prototype_playground_workflow.md) — где prompts работают на code-prototype
- [`../01_foundation/ux_ui_tools_landscape_2026.md`](../01_foundation/ux_ui_tools_landscape_2026.md) — общий контекст AI-инструментов

## Changelog

- 2026-05-03 — создан. Сборник 40+ промптов в 9 категориях для Claude Design / Figma Make / Stitch / v0 / Lovable. Базируется на TC-EBC (Figma) + CRTCEF + awesome-claude-design.
