# Screen Readers — VoiceOver, TalkBack, NVDA, JAWS practical guide

> Дата: 2026-05-03. Hands-on guide для дизайнера, тестирующего product через screen readers. Без manual testing accessibility audit incomplete — automated tools ловят 30–40%.

## TL;DR

1. **4 main screen readers** (по market share WebAIM Survey #10):
   - **JAWS** (Windows paid) — 40.5% primary desktop
   - **NVDA** (Windows free OSS) — 37.7% primary desktop
   - **VoiceOver** (macOS / iOS, built-in) — 9.7% desktop, **70.6% mobile**
   - **TalkBack** (Android, built-in) — 27% mobile
2. **Mobile dominates accessibility usage:** 91.3% screen reader users use mobile. **iOS 72.4% vs Android 27%** среди disabled users — VoiceOver — главный mobile target.
3. **Минимум для дизайнера:** научиться **VoiceOver iOS** (мобильный) + **NVDA Windows** (desktop, free). С ними покрываешь ~78% real users.
4. **2 modes mental model:** screen readers работают в **browse mode** (читать контент, навигация по headings/links) и **focus mode** (форма заполняется, клавиши идут в input). Понимание modes — ключ к ARIA.
5. **ARIA basics для дизайнера:** `role` (что это), `aria-label` / `aria-labelledby` (имя), `aria-describedby` (доп. описание), `aria-live` (динамика). Правило #1: **«No ARIA is better than bad ARIA»**.

---

## 1. Зачем дизайнеру screen reader

### 1.1 Что нельзя поймать без manual testing

Automated tools (axe, WAVE, Lighthouse) ловят:
- Контраст
- Missing alt text
- Form labels
- Heading hierarchy
- Color contrast violations
- Empty links / buttons

Automated tools НЕ ловят:
- **Reading order** — DOM order ≠ visual order
- **Meaningful alt text** (technical alt-text есть, но «image-12345.jpg» — ок для axe, no для users)
- **Context preservation** — modal open, where focus goes, where returns
- **Dynamic content announcements** — toast уведомления announces correctly?
- **Custom widget interactions** — combobox, datepicker, drag-drop accessible?
- **Voice quality** — нагромождение длинных aria-labels делает app unusable
- **Mental model coherence** — как ощущается navigation overall

**Manual testing — единственный способ** проверить, как user with disability **реально** использует продукт.

### 1.2 Market share — кого приоритизировать

WebAIM Screen Reader Survey #10 (early 2024, n=~1500 disabled users):

| Screen reader | Primary desktop | Mobile use |
|---------------|-----------------|------------|
| **JAWS** | 40.5% | — |
| **NVDA** | 37.7% | — |
| **VoiceOver macOS** | 9.7% | — |
| **VoiceOver iOS** | — | **70.6%** |
| **TalkBack Android** | — | ~27% |
| Other (Narrator, ChromeVox, Orca) | <5% combined | <3% |

**Mobile vs desktop:** 91.3% of survey users use screen reader on mobile. Desktop preferences shift, but mobile — overwhelmingly VoiceOver iOS.

**iOS bias:** 72.4% disabled users use iOS vs 27% Android. **VoiceOver iOS = #1 priority** для consumer apps.

### 1.3 Минимум для backend-dev / новый designer

Setup для weekly testing routine:

| Tool | Cost | Why |
|------|------|-----|
| **VoiceOver iOS** (на личном iPhone) | Free | #1 mobile screen reader |
| **NVDA Windows** | Free OSS | #2 desktop, free, dev-friendly |
| **VoiceOver macOS** | Free, built-in | If on Mac, free anyway |
| **TalkBack Android** (на test device) | Free | If product Android-heavy |

**Не нужно для junior dev:** JAWS ($1K+/year), нескольких versions Windows VM. Start free.

---

## 2. Browse mode vs Focus mode — главная mental model

### 2.1 Definition

Все screen readers (на desktop) работают в **2 modes**:

**Browse mode (virtual cursor)**:
- Default mode для reading content
- Single-letter shortcuts работают (H = next heading, L = next link, B = next button)
- Arrow keys — line-by-line / character / word reading
- Tab — между focusable elements
- **Screen reader controls keyboard input**, не sends в form fields

**Focus mode (forms mode, application mode)**:
- Активируется при focus на text input / textarea / contenteditable
- Клавиши идут **в element**, не в screen reader
- Single-letter shortcuts НЕ работают (буква вводится в input)
- Tab — moves focus как обычно

### 2.2 Auto-switching

NVDA / JAWS auto-switch между modes:
- Tab focuses на input → Focus mode
- Tab focuses на link / button → Browse mode
- Можно вручную toggle: **Insert + Space** (NVDA), Plus или Minus (JAWS)

VoiceOver / TalkBack не имеют explicit modes — interaction model другая (gesture-based).

### 2.3 Что это значит для дизайнера

- **Custom widget — нужна правильная role.** «Combobox» role tells screen reader «это input + dropdown», правильно switches modes.
- **`role="application"`** — entirely focus mode. **Используй редко** — disables browse mode shortcuts. Только для true app-like surfaces (e.g., Google Docs).
- **`<input type="text">`** — automatically focus mode. Не нужно ничего делать.
- **Custom dropdown / autocomplete** — нужен `role="combobox"` + правильные aria attributes, иначе users не понимают что это input.

---

## 3. VoiceOver iOS — practical guide

### 3.1 Setup

```
Settings → Accessibility → VoiceOver → On
```

**Optional:** Settings → Accessibility → Accessibility Shortcut → VoiceOver. Тогда **triple-click side button** toggles VoiceOver on/off — invaluable для testing.

**Important:** VoiceOver enables — gestures меняются. **One-finger tap NO LONGER taps.** Required adjustment.

### 3.2 Essential gestures

| Gesture | Action |
|---------|--------|
| **One-finger tap** | Select item, announce |
| **One-finger double-tap** | Activate selected item (= tap normally) |
| **One-finger swipe right** | Next item |
| **One-finger swipe left** | Previous item |
| **Two-finger tap** | Pause / resume speaking |
| **Two-finger swipe up** | Read all from top |
| **Two-finger swipe down** | Read all from current position |
| **Three-finger swipe up/down** | Scroll screen |
| **Three-finger swipe left/right** | Switch screens / pages |
| **Two-finger twist (rotor)** | Choose navigation mode |
| **One-finger swipe up/down (after rotor)** | Navigate by selected mode |

### 3.3 The Rotor — most important feature

**Rotor** = virtual dial для choosing navigation mode. Two-finger twist (как поворот ручки громкости).

Rotor settings:
- **Headings** — swipe up/down jumps между h1–h6
- **Links** — jumps между `<a>`
- **Form Controls** — jumps between inputs / buttons
- **Landmarks** — jumps между `<main>`, `<nav>`, `<header>`, etc.
- **Tables** — navigate cells
- **Words / Characters** — text granularity
- **Speaking Rate** — adjust speed
- **Volume**

**Customize:** Settings → Accessibility → VoiceOver → Rotor → Choose what appears.

### 3.4 Testing flow для booking app (пример)

```
1. Open app с VoiceOver enabled
2. Two-finger swipe up — read from top
3. Listen: правильно ли announces app name, основной content?
4. Rotor → Headings → swipe down — все important sections accessible как headings?
5. Rotor → Links — все links имеют meaningful labels («Book now» NOT «Click here»)?
6. Tap booking CTA → swipe to date picker
7. Date picker — accessible? Announces «check-in date»? Allows date selection с swipes?
8. Filter by price slider — accessible? Hint to use rotor for adjust?
9. Confirm booking — review screen, all info announced clearly?
```

### 3.5 Common iOS issues to spot

- **Custom controls без accessibility traits** — `accessibilityTraits = .button`, `.header`, `.adjustable`, etc.
- **Swift / SwiftUI: missing `.accessibilityLabel`** — VoiceOver announces «button button» instead of meaningful label
- **WebView без proper semantics** — нативное app + WebView должен respect HTML semantics
- **Missing `accessibilityHint`** — хорошая practice для complex interactions
- **Animations interrupting speech** — `prefers-reduced-motion` + UIAccessibility.isReduceMotionEnabled

---

## 4. TalkBack Android — practical guide

### 4.1 Setup

```
Settings → Accessibility → TalkBack → On
```

**Activation shortcut:** Settings → Accessibility → Accessibility Menu → Volume key shortcut. Тогда **press both volume keys 3s** → TalkBack toggle.

### 4.2 Essential gestures (TalkBack 9.1+)

| Gesture | Action |
|---------|--------|
| **One-finger tap** | Select & announce |
| **One-finger double-tap** | Activate |
| **One-finger swipe right** | Next item |
| **One-finger swipe left** | Previous item |
| **Two-finger swipe** | Scroll |
| **One-finger swipe up then right** | Home button |
| **One-finger swipe down then left** | Back button |
| **Three-finger swipe** (TalkBack 9.1+) | Various navigation |

### 4.3 «Angle gestures» — Android-specific

TalkBack uses **angle gestures** (L-shaped swipes) для system actions:
- Up then left → Back
- Up then right → Home
- Down then left → Notifications
- Down then right → Quick settings

Customizable: Settings → Accessibility → TalkBack → Settings → Customize gestures.

### 4.4 Reading controls

- **Single-finger swipe up/down** — change reading granularity (character → word → headings → etc.)
- Similar to iOS rotor concept, но different gesture
- **Continuous reading**: TalkBack menu (3-finger tap) → Read from top

### 4.5 Common Android issues to spot

- **`contentDescription` missing на custom views** — TalkBack announces nothing
- **Not using semantic Compose modifiers** — `Modifier.semantics { contentDescription = "..." }`
- **WebView accessibility** — make sure `WebSettings.javaScriptEnabled` НЕ ломает screen reader
- **Auto-playing video** — same accessibility issues как iOS
- **Bottom navigation** — make sure landmarks работают, не просто Tab order

---

## 5. NVDA Windows — practical guide

### 5.1 Setup

```
Download: https://www.nvaccess.org/download/
Install (Free)
Run NVDA
```

NVDA — **fastest free option** для desktop testing. Lightweight, frequent updates.

### 5.2 Essential keys

NVDA uses **NVDA modifier key** = **Insert** (or Caps Lock if on laptop, configurable).

| Key | Action |
|-----|--------|
| **NVDA + N** | NVDA menu |
| **NVDA + Down Arrow** | Read from current position |
| **NVDA + Space** | Toggle browse / focus mode |
| **NVDA + T** | Read window title |
| **NVDA + B** | Read entire window |
| **NVDA + F7** | Elements list (links, headings, landmarks) |
| **Tab** | Next focusable |
| **H / Shift+H** | Next / prev heading |
| **L / Shift+L** | Next / prev link |
| **B / Shift+B** | Next / prev button |
| **F / Shift+F** | Next / prev form field |
| **D / Shift+D** | Next / prev landmark |
| **T / Shift+T** | Next / prev table |
| **G / Shift+G** | Next / prev graphic |
| **K / Shift+K** | Next / prev link visited |
| **1–6** | Next heading level 1–6 |

### 5.3 Navigation paradigm

NVDA в **browse mode** обращается к page как к **document** — virtual cursor moves через content. Single-letter shortcuts работают только в browse mode.

При focus на input — **auto-switch to focus mode**. Single-letter shortcuts перестают работать (letters typed в input).

**Manual toggle:** Insert + Space.

### 5.4 Testing flow для web app (пример)

```
1. Open browser с NVDA running
2. Navigate to app
3. NVDA + B — read entire page (overview)
4. F7 — open Elements List → check headings hierarchy
5. H, H, H — navigate by heading, intelligible?
6. L — navigate by link, meaningful labels?
7. D — landmarks: main, nav, complementary defined?
8. Tab — focus order matches visual reading order?
9. Test form: Tab to input → focus mode → enter data → escape to browse mode
10. Test custom widget: combobox, datepicker, modal — proper announcements?
```

### 5.5 NVDA-specific tools

- **Speech Viewer** (NVDA + N → Tools) — see what NVDA говорит, useful для debugging
- **Log Viewer** — debug ARIA / focus issues
- **Add-ons** — community plugins для extended functionality

---

## 6. JAWS Windows — overview

### 6.1 Why mention if NVDA free

JAWS — **enterprise standard** ($1K+/year per seat). Когда:
- Company is large enterprise
- Government / regulated industries
- Specific user demands JAWS
- **Test target market includes JAWS users (40.5% of disabled desktop users)**

### 6.2 Essential keys (similar to NVDA)

JAWS modifier — **Insert** (или CapsLock).

| Key | Action |
|-----|--------|
| **Insert + Down Arrow** | Read from current |
| **Insert + B** | Read entire window |
| **Insert + F6** | List of headings |
| **Insert + F7** | List of links |
| **Insert + F5** | List of form fields |
| **Insert + F3** | List of all elements |
| **H** | Next heading |
| **L** | Next link |
| **B** | Next button |
| **F** | Next form field |

JAWS shortcuts mostly compatible с NVDA — easier transition.

### 6.3 JAWS-specific behaviors

- **Different verbosity defaults** — может анonsить more / less context
- **Tutor messages** — first-time encounter элемента, JAWS gives extended description
- **Forms mode prompt** — JAWS предлагает «Press Enter for forms mode»

### 6.4 Where to get JAWS for testing

- **JAWS Trial** — free 40-min sessions, restart for another 40 min
- **40-minute mode** — unlimited, full features, restart-required
- Practical: NVDA + occasional JAWS trial check enough для most testing

---

## 7. ARIA basics для дизайнера

### 7.1 Правило #1

**«No ARIA is better than bad ARIA»** (W3C). Native HTML elements уже accessible. Add ARIA только когда HTML недостаточен.

Wrong:
```html
<div role="button" tabindex="0" onclick="...">Click me</div>
```

Right:
```html
<button onclick="...">Click me</button>
```

### 7.2 ARIA categories

| Category | Purpose | Example |
|----------|---------|---------|
| **Roles** | What is this element | `role="button"`, `role="dialog"`, `role="combobox"` |
| **Properties** | Static characteristics | `aria-label`, `aria-required`, `aria-describedby` |
| **States** | Dynamic conditions | `aria-checked`, `aria-expanded`, `aria-selected`, `aria-disabled` |
| **Landmarks** | Page sections | `role="navigation"`, `role="main"`, `role="complementary"` |
| **Live regions** | Dynamic content announcements | `aria-live="polite"`, `aria-live="assertive"` |

### 7.3 Most-used ARIA для дизайнера

#### `aria-label`

Provides accessible name для element когда visible text не подходит.

```html
<!-- Icon-only button: -->
<button aria-label="Close dialog">
  <svg>...</svg>
</button>

<!-- Search input без visible label: -->
<input type="search" aria-label="Search hotels" />
```

**Дизайнер:** при icon-only buttons — обязательно spec `aria-label`. Не assume что иконка self-explanatory.

#### `aria-labelledby`

References другой element как label. Использовать когда heading или text уже есть на screen.

```html
<section aria-labelledby="filters-heading">
  <h2 id="filters-heading">Filter results</h2>
  ...
</section>
```

#### `aria-describedby`

Дополнительное описание для context (НЕ replaces label).

```html
<input
  type="password"
  aria-label="Password"
  aria-describedby="pwd-hint"
/>
<p id="pwd-hint">Must be 8+ characters with uppercase</p>
```

#### `aria-live` regions

Announces dynamic changes без shift focus.

```html
<!-- Polite: announces when user pause -->
<div aria-live="polite">Loading 47 results</div>

<!-- Assertive: interrupts current speech -->
<div aria-live="assertive" role="alert">Booking failed</div>
```

**Дизайнер:** spec для toast notifications, search results loading, form validation.

#### Landmark roles

Help users navigate page sections via screen reader landmarks.

```html
<header role="banner">...</header>
<nav role="navigation" aria-label="Main">...</nav>
<main role="main">...</main>
<aside role="complementary">...</aside>
<footer role="contentinfo">...</footer>
```

**Дизайнер:** при designing sections — think «как user navigates by landmark?».

### 7.4 Common combobox example (for dropdowns)

Custom dropdown / autocomplete нужен polnyy ARIA combobox pattern:

```html
<div role="combobox"
     aria-expanded="false"
     aria-controls="suggestions"
     aria-haspopup="listbox">
  <input
    type="text"
    aria-autocomplete="list"
    aria-controls="suggestions"
    aria-activedescendant=""
  />
</div>
<ul id="suggestions" role="listbox">
  <li role="option" id="opt-1">Paris</li>
  <li role="option" id="opt-2">London</li>
</ul>
```

**Дизайнер:** spec interactive states (expanded, focused option), accessibility attributes для engineer.

См. полный pattern: [W3C ARIA APG — Combobox](https://www.w3.org/WAI/ARIA/apg/patterns/combobox/).

---

## 8. Common a11y issues, которые ловит manual screen reader testing

### 8.1 Issues NOT caught by automated tools

| Issue | How manual testing catches |
|-------|----------------------------|
| **Reading order ≠ visual order** | Browse mode reads DOM order; jarring if not match |
| **Missing context** | Screen reader announces «button» — не понятно, что button делает |
| **Long aria-labels** | Чтение «Add to favorites this hotel listing in San Francisco from June 15 to June 20 for 2 guests» — overload |
| **Modal без focus management** | Modal opens, focus stays elsewhere, user не aware |
| **Status messages silent** | Form submit success — silent для screen reader user |
| **Custom widget без proper role** | Slider announces «Polzunok» вместо value |
| **Sticky header перекрывает focus** | Visual user видит focused element; screen reader user не |
| **Tab inside vs outside modal** | Browse mode escapes modal → user lost |
| **Links sharing same accessible name** | List of «Read more» — все звучат одинаково, no context |
| **Auto-playing media** | Background sound makes screen reader inaudible |
| **Drag-and-drop only interactions** | No keyboard alternative |

### 8.2 Top 5 most common issues (от audits)

1. **Missing alt text on user-generated images** (hotel photos in travel apps — top issue)
2. **Custom dropdowns без proper combobox role**
3. **Color-only error indication** (red border, no text / icon)
4. **Modal focus trap broken**
5. **Skip links missing or broken**

---

## 9. Testing protocol для дизайнера

### 9.1 Weekly testing routine (30 min)

```
Mon  10 min  VoiceOver iOS pass on 1 user flow
Wed  10 min  NVDA pass on 1 web feature
Fri  10 min  Address findings, update Storybook stories
```

### 9.2 Per-feature checklist

- [ ] All interactive elements reachable by Tab / swipe
- [ ] Focus order = visual reading order
- [ ] All buttons / links have meaningful labels
- [ ] All images have alt text (or `alt=""` if decorative)
- [ ] All form fields have labels (NOT placeholder)
- [ ] Errors announced to screen reader
- [ ] Modals: focus management, Esc closes, focus returns
- [ ] Custom widgets: proper ARIA role + states
- [ ] Dynamic content announced (toast, search results, etc.)
- [ ] Color not sole means of conveying info

### 9.3 Pre-release checklist

- [ ] **VoiceOver iOS** — entire user flow accessible
- [ ] **NVDA Windows** — Chrome + Edge passes
- [ ] **TalkBack Android** — entire mobile flow (if Android target)
- [ ] **Keyboard only** (no screen reader) — all interactions possible
- [ ] **Voice Control** (iOS) — if voice users in target audience
- [ ] **Switch Control** (iOS) — for users with motor disabilities

### 9.4 Quarterly comprehensive

- External audit (Deque / Level Access / Tenon)
- Real-user testing с disabled users (paid testing services)
- WCAG 2.1 AA full conformance check
- Update accessibility statement с new issues / fixes

---

## 10. Red flags при использовании screen readers

- **Skip mobile testing.** 91.3% screen reader users use mobile. Web-only testing — incomplete.
- **Test only NVDA, ignore VoiceOver iOS.** VoiceOver iOS — #1 mobile screen reader. Testing only NVDA missing 70% of mobile users.
- **One-time test, never re-test.** Code меняется → drift. Weekly cadence обязательно.
- **Designer doesn't test, only engineer.** Designer должен **feel** how it sounds to maintain UX intent.
- **Use only automated tools.** Catch ~30%. Manual catches остальные ~70%.
- **Bad ARIA worse than no ARIA.** `role="button"` на `<div>` без proper keyboard handling — broken UX. Just use `<button>`.
- **Long aria-labels.** «Click here to add this premium suite room with king-size bed in our luxury hotel located in central San Francisco to your wishlist for future booking consideration» — overload. Better: «Add to wishlist».
- **Test only с visual eyes open.** Close eyes, navigate purely by sound — different experience.

---

## Further reading

- [WebAIM Screen Reader Survey #10](https://webaim.org/projects/screenreadersurvey10/) — main reference for market share
- [VoiceOver Guide — Apple](https://support.apple.com/guide/iphone/turn-on-and-practice-voiceover-iph3e2e415f/ios)
- [TalkBack Guide — Google](https://support.google.com/accessibility/android/answer/6283677)
- [NVDA User Guide](https://www.nvaccess.org/files/nvda/documentation/userGuide.html)
- [JAWS Documentation — Freedom Scientific](https://support.freedomscientific.com/Products/Blindness/JAWS)
- [Deque University — Screen Reader Shortcuts](https://dequeuniversity.com/screenreaders/)
- [W3C ARIA Authoring Practices Guide](https://www.w3.org/WAI/ARIA/apg/) — patterns + ARIA examples
- [WebAIM — Designing for Screen Reader Compatibility](https://webaim.org/techniques/screenreader/)

## Cross-references
- [`keyboard_screenreader_aria.md`](keyboard_screenreader_aria.md) — extended ARIA patterns + keyboard navigation
- [`wcag_principles.md`](wcag_principles.md) — WCAG SC referenced in this guide
- [`eaa_2025_compliance.md`](eaa_2025_compliance.md) — legal framework requiring screen reader support
- [`accessibility_testing_tools.md`](accessibility_testing_tools.md) — automated tools complementing manual testing
- [`contrast_typography_a11y.md`](contrast_typography_a11y.md) — visual a11y dimension
- [`inclusive_design.md`](inclusive_design.md) — beyond compliance, inclusive thinking

## Changelog
- 2026-05-03 — создан
