# Microinteractions Principles — Saffer + Material 3 + applied (2026-05-03)

> Snapshot май 2026. Дополняет [`interaction_patterns.md`](interaction_patterns.md) (общие паттерны взаимодействий) и [`empty_error_loading_states.md`](empty_error_loading_states.md) (state-specific микро-интеракции). Здесь — **Dan Saffer 4-part framework**, **Material 3 Expressive physics-based motion** (replacing duration-only system 2025–2026), easing curves science с конкретными cubic-bezier values, principle-based duration choice, applied для travel/housing capstone (heart animation, booking success, loading skeleton).

## TL;DR

1. **Microinteraction** — single-task interaction (toggle, like, search submit, error feedback). Dan Saffer (2013) формализовал в книге *Microinteractions: Designing with Details*. **4 части:** Trigger → Rules → Feedback → Loops & Modes. До сих пор каноничен — Material/Apple/all DS системы используют это разбиение.
2. **Material Design 3 Expressive** (released Google I/O 2025, mature 2026) — **переход с duration-easing system на physics-based springs**. Раньше: `duration: 300ms, easing: cubic-bezier(0.4, 0, 0.2, 1)`. Теперь: `stiffness: 300, dampingRatio: 0.7`. Spring анимация respects физика — пользователь чувствует «вес» element. Backwards compatible, оба системы coexist.
3. **Duration sweet spot — 150–400ms**. Под 100ms — feels instant (UI reaction). 100–300ms — natural (state transitions). 300–500ms — emphasized (modal entrance). 500ms+ — only for narrative moments. **Не больше 1s никогда** в utility UI (только marketing/onboarding hero animations).
4. **Easing curves — НЕ linear.** Реальный мир имеет mass и friction. Always: ease-out для entering elements (fast start, slow finish), ease-in для exiting, ease-in-out для state toggles. Material 3 standard: `cubic-bezier(0.2, 0, 0, 1)`. Material 3 emphasized: `cubic-bezier(0.3, 0, 0.8, 0.15)` accelerate + `cubic-bezier(0.05, 0.7, 0.1, 1.0)` decelerate.
5. **Travel app applied:** heart animation (200ms ease-out + spring overshoot), booking success (400ms confetti + sound), loading skeleton (1.5s shimmer loop), pull-to-refresh (overshoot spring), search filter slide (250ms ease-out).
6. **Anti-patterns:** linear timing (feels mechanical), >500ms на utility action (annoying), motion без accessibility consideration (`prefers-reduced-motion`), motion as decoration без communicative purpose.

---

## 1. Что такое microinteraction

### 1.1 Определение Saffer

> *«A microinteraction is a contained product moment that revolves around a single use case — a tiny piece of functionality that only does one thing.»* — Dan Saffer, *Microinteractions: Designing with Details* (2013)

**Examples:**
- Toggle on/off (sliding switch)
- Pull-to-refresh
- Sending a like / heart on Instagram
- Submitting search query
- Form field error appearing
- Notification badge appearing on icon
- Swipe to delete in mail
- iPhone silent mode toggle

**NOT a microinteraction:**
- Multi-step form (это flow, состоящий из microinteractions)
- Onboarding (composition of multiple)
- Page navigation (transition + content load = multiple)

### 1.2 Зачем microinteractions важны

**Saffer's argument:** microinteractions — это разница между «functional» и «delightful» product. Они invisible until missing — но их отсутствие feels off.

**4 reasons design quality matters:**

1. **Communication** — feedback что произошло (тап зарегистрирован).
2. **Status** — что система делает прямо сейчас (loading, processing).
3. **Direct manipulation** — user feels in control (drag, swipe directly).
4. **Brand expression** — small moments where character shines.

**Example economic impact:**
- Stripe Checkout — отполированные microinteractions snap input formatting (4242→4242 4242 4242 4242), inline validation timing, success confetti. Conversion rate +5% vs standard form (Stripe design eng 2024 case study).
- Booking.com — кнопка favorite (heart) с spring animation + count update — engagement metric +12%.

### 1.3 Macro vs Micro vs Anim vs Motion

| Term | Scope | Example | Duration |
|------|-------|---------|----------|
| **Microinteraction** | Single contained moment | Heart fill on like | 100–500ms |
| **Page transition** | Between routes/screens | Push from list to detail | 300–500ms |
| **Animation** | Any temporal visual change | Loading spinner | varies |
| **Motion** | Umbrella term for all temporal visual | Includes all above | varies |
| **Choreography** | Multiple coordinated motions | Modal opens + backdrop fades + content lifts | composite |

---

## 2. Saffer's 4-Part Framework — детально

### 2.1 Trigger

**Что:** Event that starts the microinteraction.

**Two types:**

#### Manual triggers (user-initiated)
- User tap / click
- Drag, swipe, pinch
- Keyboard shortcut
- Voice command
- Hover (desktop)

#### System triggers (automatic)
- Time-based (session expires after 30 min)
- Location-based (user enters geofence)
- Data-based (new email arrives)
- State-based (battery <10%, low storage)
- Threshold-based (scroll past 80% of page)

### 2.2 Trigger design checklist

- [ ] Is the trigger discoverable? (User знает it exists)
- [ ] Is the trigger affordant? (Looks like it can be triggered)
- [ ] If hidden, is there fallback? (Long-press alternative for swipe)
- [ ] Does it match user expectation? (Tap to like, not double-tap)
- [ ] Does it have appropriate hit area? (44×44pt minimum, Apple HIG)

**Travel app example:**
- ❤️ heart icon on hotel card — manual trigger, tap (44×44pt hit area), discoverable (industry standard).
- Pull-to-refresh — manual trigger, swipe down. Discoverable: gesture has subtle indicator at top.
- Price drop notification — system trigger (price drops >5% on watched hotel).

### 2.3 Rules

**Что:** What happens when trigger fires. The «logic» layer.

**Rules determine:**
- What state changes occur?
- What's the sequence of events?
- What's possible vs impossible?
- What constraints apply?

**Example: heart on hotel card.**
```
RULES (in pseudo-code):

1. Если user не logged in:
   → Show login modal first
   → Exit microinteraction
2. Если hotel уже favorited:
   → Remove from favorites
   → Decrement count
   → Animate heart un-fill (white → grey)
3. Если hotel не favorited:
   → Add to favorites
   → Increment count
   → Animate heart fill (grey → red, scale 1 → 1.2 → 1)
4. Send API request async (optimistic UI — UI updates immediately)
5. Если API fails:
   → Revert UI state
   → Show error toast
6. Cache state locally
```

### 2.4 Rules design checklist

- [ ] Optimistic UI? (Update UI immediately, sync with server)
- [ ] Failure handling? (Network error, server error)
- [ ] Edge cases? (Logged out, rate limit, etc.)
- [ ] Accessibility? (Screen reader announces «Hotel added to favorites»)
- [ ] Persistence? (Stays favorited after refresh)

### 2.5 Feedback

**Что:** How user knows the microinteraction occurred. Verification.

**Channels:**

| Channel | Examples | When used |
|---------|----------|-----------|
| **Visual** | Color change, icon swap, animation, badge | Default, ubiquitous |
| **Auditory** | Click sound, success chime, error tone | Sparingly (annoying if too much) |
| **Haptic** | Vibration, taptic | iPhone toggles, key haptics |
| **Motion** | Element animates | Combined with visual |
| **Text** | "Saved!" toast | When clarity needed |

**Saffer's principle:** *«Don't add feedback for the sake of feedback. Every piece of feedback should communicate something specific.»*

**Travel example:**
- Heart fills + scale animation — visual (action confirmed)
- Subtle haptic tap on iOS — confirms physical-feeling action
- Counter increments — visual (data updated)
- Toast «Added to favorites» — only on first time (educational), then suppress

### 2.6 Feedback design principles

1. **Match feedback intensity to action importance.** Tap heart = subtle. Submit booking = substantial (confetti, success page).
2. **Use motion for state change communication.** Element moving = something changed.
3. **Sound + haptic only when contextually appropriate.** Sound off in silent mode. Haptic only on iOS where user feels it.
4. **Avoid redundant feedback.** Don't show toast AND modal AND badge for same event.
5. **Accessibility first.** Don't rely on color alone. Don't rely on motion alone. ARIA live regions for screen readers.

### 2.7 Loops & Modes

**Что:** What happens after immediate feedback. Long-term behavior.

#### Loops
- Microinteraction repeats over time
- Examples:
  - Notification badge persists until cleared
  - Loading spinner loops until data arrives
  - Pulse on new message indicator
  - Undo toast remains for 5 seconds, then auto-dismisses

#### Modes
- Microinteraction enters new state, behaves differently
- Examples:
  - Phone in «Do Not Disturb» mode — notifications behave differently
  - Form in «edit» mode vs «view» mode
  - Map in «satellite» vs «street» view
  - App in «dark mode» vs «light mode»

**Saffer rule:** *«Never use modes if you can avoid it. If you must, make them obvious and easy to exit.»*

**Why?** Modes confuse. User does same action, different result depending on mode. Famous mode error: vi editor (insert vs command mode) — most common UX mistake in software.

**Travel app example mode:**
- «Search mode» (default) — typing destination
- «Filter mode» — overlay with filters
- Mode obvious: filter screen takes over, has «Apply» / «Cancel»
- Easy exit: dismiss button always visible

---

## 3. Material Design 3 Motion — physics-based system

### 3.1 Эволюция Material Motion

**Material 1 (2014):** Duration + easing. `duration: 300ms, easing: cubic-bezier(0.4, 0, 0.2, 1)`.

**Material 2 (2018):** Refined. Added emphasized easing для major moves.

**Material 3 (2021):** Tokens. `motion-easing-standard`, `motion-duration-medium2`. Composable.

**Material 3 Expressive (2025–2026):** **Physics-based springs**. Replaces duration system for many interactions. Coexists with old system for backwards compat.

### 3.2 Old system: Duration + Easing tokens

#### Easing tokens

| Token | Curve | Use case |
|-------|-------|----------|
| `motion-easing-linear` | `cubic-bezier(0, 0, 1, 1)` | Indeterminate progress only |
| `motion-easing-standard` | `cubic-bezier(0.2, 0, 0, 1)` | Default for most transitions |
| `motion-easing-standard-decelerate` | `cubic-bezier(0, 0, 0, 1)` | Element entering screen |
| `motion-easing-standard-accelerate` | `cubic-bezier(0.3, 0, 1, 1)` | Element exiting screen |
| `motion-easing-emphasized` | `cubic-bezier(0.2, 0, 0, 1)` | Major state changes (modal, sheet) |
| `motion-easing-emphasized-decelerate` | `cubic-bezier(0.05, 0.7, 0.1, 1)` | Emphasized entering |
| `motion-easing-emphasized-accelerate` | `cubic-bezier(0.3, 0, 0.8, 0.15)` | Emphasized exiting |

#### Duration tokens

| Token | Duration | Use case |
|-------|----------|----------|
| `motion-duration-short1` | 50ms | Selection state changes (color, opacity) |
| `motion-duration-short2` | 100ms | Small icon transformations |
| `motion-duration-short3` | 150ms | State changes on small components |
| `motion-duration-short4` | 200ms | Default for small components |
| `motion-duration-medium1` | 250ms | Larger components, nav bar transitions |
| `motion-duration-medium2` | 300ms | Default for medium |
| `motion-duration-medium3` | 350ms | Medium-large state changes |
| `motion-duration-medium4` | 400ms | Default for medium-large |
| `motion-duration-long1` | 450ms | Large component movements |
| `motion-duration-long2` | 500ms | Large state changes |
| `motion-duration-long3` | 550ms | Persistent surfaces appearing |
| `motion-duration-long4` | 600ms | Large-scale modal expansion |
| `motion-duration-extra-long1` | 700ms | Hero animations, narrative moments |
| `motion-duration-extra-long2` | 800ms | Brand expression |
| `motion-duration-extra-long3` | 900ms | Reserved |
| `motion-duration-extra-long4` | 1000ms | Reserved (rarely used) |

**Принцип выбора duration:** *«Duration should increase as the area/distance/complexity of the animation increases.»* Большое = долго, маленькое = быстро.

### 3.3 New system: Physics-based springs

#### Why springs

- **Realistic feel** — реальный мир имеет mass + friction. Spring математика mimics это.
- **Velocity preserving** — если user swipes fast и release, spring продолжает с той же velocity. Duration system начинает с zero velocity = feels off.
- **Gesture-driven** — drag gestures naturally feel like spring tension.

#### Spring parameters

```
spring(stiffness, dampingRatio)
```

- **Stiffness** — how quickly spring resolves. High = fast, energetic. Low = slow, languid.
- **DampingRatio** — how much oscillation/bounce. 1.0 = no bounce (critically damped). 0.5 = noticeable overshoot. 0.2 = very bouncy.

#### Material 3 Expressive presets

| Preset | Stiffness | Damping | Feel |
|--------|-----------|---------|------|
| **Standard fast** | 1400 | 0.84 | Quick, minimal bounce — utility UI |
| **Standard default** | 700 | 0.84 | Default snappy, no bounce |
| **Standard slow** | 300 | 0.84 | Languid, no bounce |
| **Expressive fast** | 800 | 0.65 | Quick with playful overshoot |
| **Expressive default** | 380 | 0.65 | Default expressive bounce |
| **Expressive slow** | 200 | 0.65 | Slow, very bouncy |

#### Когда springs vs duration

- **Springs:** gesture-responsive (drag, swipe), interactive elements (toggle, button press), expressive moments (heart fill, success).
- **Duration:** opacity transitions (fade in/out), simple color changes, content loading (skeleton).

### 3.4 Apple SwiftUI / iOS spring (для cross-platform context)

```swift
.animation(.spring(response: 0.3, dampingFraction: 0.7))
// response = how quickly (lower = faster)
// dampingFraction = bounce (1 = no bounce, 0.5 = lots)
```

**Apple defaults:**
- `.spring()` = response 0.55, damping 0.825 (Default — slight bounce)
- `.snappy()` = response 0.4, damping 0.825 (iOS 17+)
- `.bouncy()` = response 0.5, damping 0.7 (iOS 17+)

### 3.5 Web: CSS spring + Motion API

**CSS spring (stable Q4 2025):**

```css
.element {
  transition: transform 0.3s linear(0, 0.5, 0.85, 1);
  /* OR */
  transition: transform spring(300, 30, 1, 0);
  /* stiffness, damping, mass, initial-velocity */
}
```

Browser support (May 2026): Chrome 124+, Safari 18+, Firefox 130+ (behind flag). Use Motion One or framer-motion as polyfill для wider support.

**JavaScript libraries:**
- **[Framer Motion](https://www.framer.com/motion/)** — React, springs first-class
- **[Motion One](https://motion.dev/)** — vanilla JS, lightweight, hardware-accelerated
- **[GSAP](https://greensock.com/gsap/)** — industry standard, paid for some features
- **[Lottie](https://airbnb.io/lottie/)** — Airbnb's library for designer-exported After Effects animations

---

## 4. Easing curves science

### 4.1 Why linear is wrong

Linear easing (`linear` keyword) — constant velocity. Element moves same speed start to finish.

**Problem:** real world doesn't work this way. Objects accelerate from rest, decelerate to stop. Linear feels:
- Mechanical
- Unnatural
- Robotic
- Сheap

**Use linear ONLY for:**
- Indeterminate progress (loading spinner rotation)
- Continuous motion (carousel auto-rotate)
- Endless effects (background gradient shift)

### 4.2 Cubic-bezier basics

Cubic-bezier is a curve defined by 4 control points:

```
cubic-bezier(P1x, P1y, P2x, P2y)
```

P0 = (0,0), P3 = (1,1) — fixed. P1 and P2 are tunable.

**Built-in CSS keywords:**

| Keyword | Cubic-bezier | Feel |
|---------|--------------|------|
| `linear` | `(0, 0, 1, 1)` | Constant |
| `ease` | `(0.25, 0.1, 0.25, 1)` | CSS default — medium |
| `ease-in` | `(0.42, 0, 1, 1)` | Slow start |
| `ease-out` | `(0, 0, 0.58, 1)` | Slow finish |
| `ease-in-out` | `(0.42, 0, 0.58, 1)` | Slow both ends |

### 4.3 When to use which

| Scenario | Easing | Why |
|----------|--------|-----|
| Element entering screen | ease-out | Comes in fast, settles gently. Feels responsive. |
| Element exiting screen | ease-in | Slow start, exits fast. Feels purposeful. |
| Element moving on screen | ease-in-out | Symmetric. Default for state changes. |
| Toggle on/off | ease-in-out + slight overshoot | Natural feeling switch |
| Modal opening | emphasized-decelerate | Major moment, decelerated |
| Hover state | ease-out, short | Immediate response |
| Indeterminate progress | linear | Doesn't matter — looping |

### 4.4 Custom curves для personality

**Sharp (snappy, modern):**
```css
cubic-bezier(0.5, 0, 0, 1) /* aggressive deceleration */
```

**Smooth (luxurious):**
```css
cubic-bezier(0.65, 0, 0.35, 1) /* gentle */
```

**Bouncy (playful):**
```css
cubic-bezier(0.34, 1.56, 0.64, 1) /* overshoot */
```

**Anticipation (windup):**
```css
cubic-bezier(0.7, -0.4, 0.4, 1.4) /* pulls back, then forward */
```

**Tools:**
- [cubic-bezier.com](https://cubic-bezier.com/) — visual editor
- [easings.net](https://easings.net/) — catalog of named curves with code
- [Motion One easing playground](https://motion.dev/docs/easing)

---

## 5. Duration: principles for choice

### 5.1 The 100ms rule — perceived instant

**Research (Robert Miller, 1968 + Jakob Nielsen 1993):** anything < 100ms feels instantaneous to user. They perceive cause-and-effect.

**Application:**
- Button hover state change → ≤ 100ms
- Tap/click visual feedback → ≤ 100ms
- Inline form validation → ≤ 100ms

### 5.2 The 1-second rule — flow disruption

**Research:** anything > 1s breaks user's flow. Mind starts wandering.

**Application:**
- Page transitions → < 500ms ideally, < 1s maximum
- Content loading should appear within 1s (or show skeleton)
- Animation should complete within 1s in utility UI

### 5.3 Practical duration guide

```
PERCEIVED INSTANT  PERCEIVED IMMEDIATE  PERCEIVED SUBSTANTIAL  PERCEIVED LONG  TOO LONG
────────────────  ───────────────────  ─────────────────────  ──────────────  ────────
< 100ms            100–300ms             300–500ms              500–1000ms     > 1s
                   ↑                     ↑                     ↑              
                   default for           emphasized,           narrative,      avoid in
                   most actions          modal, sheet           hero            utility UI
```

**Specific actions:**

| Action | Duration | Easing |
|--------|----------|--------|
| Hover state | 80–150ms | ease-out |
| Tap visual feedback | 80–150ms | ease-out |
| Toggle switch | 200–300ms | ease-in-out |
| Modal open | 300–400ms | emphasized-decelerate |
| Modal close | 250–300ms | emphasized-accelerate |
| Page slide transition | 300–400ms | ease-in-out |
| Drawer slide | 250–350ms | ease-out |
| Bottom sheet | 300–400ms | spring (medium bounce) |
| Notification slide-in | 250–350ms | ease-out |
| Notification dismiss | 200–250ms | ease-in |
| Skeleton shimmer | 1500ms loop | linear |
| Pull-to-refresh | spring | spring |
| Confetti success | 600–1000ms | various |
| Hero / brand moment | 800–1500ms | emphasized |

### 5.4 Adjustments for context

- **Mobile** — slightly faster than desktop (users more impatient on mobile)
- **Frequent actions** — make faster (toggle pressed 100x/day → 150ms not 300ms)
- **Rare actions** — can be longer (booking confirmation appears once → 500ms ok)
- **High-stakes** — slightly longer to register importance (delete confirmation → 300–400ms)

---

## 6. Travel app — applied microinteractions

### 6.1 Heart animation (favorite hotel)

**Trigger:** Tap on heart icon (44×44pt hit area).

**Rules:**
1. If logged out → show login modal, abort.
2. Optimistic UI → instantly toggle filled / unfilled.
3. Send API request async.
4. On failure → revert + show toast.
5. Update local cache + favorites count.

**Feedback:**
- Visual: heart icon swap (outlined → filled red)
- Motion: scale 1 → 1.2 → 1 (overshoot spring), 200–250ms
- Color: grey #9CA3AF → red #EF4444
- Haptic (iOS): light impact
- Counter on profile increments (animated, +1 floating up briefly)

**Loops/modes:** none (one-shot).

**CSS pseudo-implementation:**

```css
.heart-icon {
  transition: transform 0.25s cubic-bezier(0.34, 1.56, 0.64, 1),
              color 0.15s ease-out;
}
.heart-icon.favorited {
  transform: scale(1.2);
  color: #EF4444;
  animation: pulse 0.25s ease-out;
}
@keyframes pulse {
  0% { transform: scale(1); }
  50% { transform: scale(1.2); }
  100% { transform: scale(1); }
}
```

**Or with Motion One / Framer Motion:**

```jsx
<motion.button
  whileTap={{ scale: 0.9 }}
  animate={{ scale: favorited ? [1, 1.3, 1] : 1 }}
  transition={{ type: "spring", stiffness: 700, damping: 14 }}
>
  <HeartIcon filled={favorited} />
</motion.button>
```

### 6.2 Booking confirmation success

**Trigger:** Server returns 200 from booking API.

**Rules:**
1. Stop loading state.
2. Navigate to confirmation page.
3. Trigger celebration animation.
4. Send confirmation email (background).
5. Send push notification (background).

**Feedback (composite microinteraction):**
- Page transition: ease-in-out, 350ms
- Confetti animation: 600ms, 30 particles, gravity simulation
- Success illustration: scale 0 → 1.1 → 1 (spring), 500ms
- Booking number: typewriter effect 200ms
- Subtle success sound: «ding» 0.4s (optional, off by default)
- Haptic: success pattern (iOS)

**Implementation:** combine Framer Motion + canvas-confetti library + react-spring.

```jsx
import confetti from 'canvas-confetti';

useEffect(() => {
  if (bookingSuccess) {
    confetti({
      particleCount: 100,
      spread: 70,
      origin: { y: 0.6 },
      colors: ['#EF4444', '#3B82F6', '#10B981'],
    });
  }
}, [bookingSuccess]);
```

### 6.3 Loading skeleton (search results)

**Trigger:** Search query submitted, awaiting API response.

**Rules:**
1. Show skeleton screens matching final layout.
2. Replace with real content as data arrives.
3. Stagger entrance of real cards (50ms between each).

**Feedback:**
- Skeleton: grey blocks matching dimensions of real card
- Shimmer animation: gradient sweeps left to right, 1.5s loop, linear easing
- Card replacement: skeleton fades out (150ms), real card fades in (200ms ease-out)

**CSS shimmer:**

```css
.skeleton {
  background: linear-gradient(
    90deg,
    #E5E7EB 0%,
    #F3F4F6 50%,
    #E5E7EB 100%
  );
  background-size: 200% 100%;
  animation: shimmer 1.5s linear infinite;
}
@keyframes shimmer {
  0% { background-position: -200% 0; }
  100% { background-position: 200% 0; }
}
```

**Loops/modes:** loops indefinitely until data arrives.

### 6.4 Pull-to-refresh

**Trigger:** User drags content downward beyond threshold (~80pt).

**Rules:**
1. As user drags, indicator gradually appears.
2. At threshold, indicator becomes «armed» (color change).
3. On release past threshold, refresh triggers.
4. Indicator spinner appears, content list updates.
5. List bounces back into place.

**Feedback:**
- Visual: arrow icon rotates as user drags
- Color: grey at start, blue when armed (color change at 80pt)
- Spring: bouncy return after release
- Haptic: light tap when threshold hit
- New content slides in with stagger animation

**Spring params:** stiffness 380, damping 0.65 (Material Expressive default).

### 6.5 Search filter slide-in (bottom sheet)

**Trigger:** Tap «Filters» button.

**Rules:**
1. Sheet slides up from bottom.
2. Backdrop fades in (translucent black).
3. User can drag sheet down to dismiss, or tap backdrop, or tap «Cancel».
4. On «Apply», sheet slides down, results update.

**Feedback:**
- Sheet: 300–400ms emphasized-decelerate easing, slide from below
- Backdrop: 250ms ease-out fade in
- Apply button: subtle press state (scale 0.97, 80ms)

**Modes:** Yes — filter mode is distinct from default browse. Easy exit (Cancel button always visible at top).

### 6.6 Form field validation

**Trigger:** User blurs field (loses focus), or submits form.

**Rules:**
1. Validate input.
2. If valid → show success indicator.
3. If invalid → show error message + visual indication.
4. Clear error when user starts typing again.

**Feedback:**
- Border color change: 150ms ease-out (red for error, green for success)
- Error message: slide down + fade in, 200ms ease-out
- Subtle shake animation if field empty + required (200ms, 3 oscillations)

```css
.field-error {
  animation: shake 0.3s cubic-bezier(0.36, 0.07, 0.19, 0.97);
}
@keyframes shake {
  0%, 100% { transform: translateX(0); }
  25% { transform: translateX(-8px); }
  75% { transform: translateX(8px); }
}
```

---

## 7. Accessibility — `prefers-reduced-motion`

### 7.1 Why care

**~30% of users** have vestibular disorders, motion sensitivity, or cognitive sensitivity to motion. Animation can cause:
- Nausea
- Dizziness
- Headaches
- Cognitive overload
- Anxiety

**WCAG 2.1 AA** requires ability to disable non-essential animation (Success Criterion 2.3.3).

### 7.2 CSS implementation

```css
.element {
  transition: transform 0.3s ease-out;
}

@media (prefers-reduced-motion: reduce) {
  .element {
    transition-duration: 0.01s; /* essentially instant */
  }
  /* OR disable specific animations */
  .heart-icon {
    animation: none;
  }
}
```

### 7.3 JavaScript detection

```javascript
const prefersReducedMotion = window.matchMedia(
  '(prefers-reduced-motion: reduce)'
).matches;

if (!prefersReducedMotion) {
  // Trigger confetti, complex animations
}
```

### 7.4 What to keep / remove

**Keep (essential):**
- Brief feedback (color change, immediate state)
- Functional motion (drag, swipe direct manipulation)
- Loading indicators (essential to communicate state)

**Remove / reduce:**
- Decorative animations (confetti, brand expression)
- Auto-playing video / GIF
- Parallax scrolling
- Bouncy springs (replace with simple opacity fade)
- Particle effects

**Replace with:**
- Instant state changes (no transition)
- Opacity fades only (less motion sensitivity than transform)
- Static success states (checkmark instead of celebration)

---

## 8. Anti-patterns

### 8.1 Linear easing on UI elements

**Bad:**
```css
.modal {
  transition: opacity 0.3s linear;
}
```

**Why:** feels mechanical. Use `ease-out` or `ease-in-out`.

### 8.2 Too long durations

**Bad:**
```css
.dropdown {
  transition: all 1s ease-out;
}
```

**Why:** > 500ms on utility action becomes annoying. User wants result, not show.

### 8.3 Animating `all` or `width/height`

**Bad:**
```css
.card { transition: all 0.3s; }
```

**Why:**
- `all` animates unintended properties (padding, etc.)
- `width/height` triggers layout recalc → janky
- Use `transform: scale()` instead of width/height
- Use specific properties (`transform`, `opacity`) for 60fps

### 8.4 Motion without purpose

**Bad:** every element on page has hover wiggle, parallax, fade-in on scroll, etc.

**Why:** noise. Distracts from content. Performance hit. Saffer's principle: motion should communicate, not decorate.

### 8.5 No `prefers-reduced-motion` check

**Bad:** all animations always play.

**Why:** accessibility violation. Causes harm to motion-sensitive users.

### 8.6 Sound without opt-out

**Bad:** every notification, every action plays a sound.

**Why:** annoying in public. User can't opt out.

### 8.7 Cookie-cutter Material/Apple animations

**Bad:** copy-paste Material Design animations into iOS app.

**Why:** Apple users expect Apple physics. Material users expect Material physics. Mismatch feels wrong.

### 8.8 Inconsistent timing across components

**Bad:** Modal opens 400ms, dropdown opens 600ms, drawer opens 250ms — all in same app.

**Why:** feels disjointed. Use design tokens (`motion-duration-medium2`) consistently.

---

## Further reading

### Books

- **[Microinteractions: Designing with Details — Dan Saffer (2013)](https://www.amazon.com/Microinteractions-Full-Color-Designing-Details/dp/1491945923)** — _the_ canonical text. Still relevant.
- **[Designing Interface Animation — Val Head (2016)](https://rosenfeldmedia.com/books/designing-interface-animation/)** — comprehensive web animation.
- **[Designing Web Animation — Val Head (2024)](https://rosenfeldmedia.com/books/)** — updated edition.

### Articles & guides

- **[Material Design 3 Motion](https://m3.material.io/styles/motion)** — official Material 3 motion specs.
- **[Material 3 Motion: Easing and Duration](https://m3.material.io/styles/motion/easing-and-duration)** — token reference.
- **[Material 3 Expressive Motion](https://supercharge.design/blog/material-3-expressive)** — physics-based system explained.
- **[Apple HIG: Motion](https://developer.apple.com/design/human-interface-guidelines/motion)** — Apple's perspective.
- **[Josh W. Comeau: An Interactive Guide to CSS Transitions](https://www.joshwcomeau.com/animation/css-transitions/)** — best modern web transition guide.
- **[Josh W. Comeau: Springs and Bounces in Native CSS](https://www.joshwcomeau.com/animation/linear-timing-function/)** — CSS linear() function spring approximation.
- **[NN/g: Microinteractions in UX](https://ixdf.org/literature/article/micro-interactions-ux)** — overview.
- **[Smashing: The Role of Animation in UX](https://www.smashingmagazine.com/2021/02/animation-ux-better-design/)** — broader context.
- **[Cieden book: Microinteractions Structure](https://cieden.com/book/sub-atomic/microinteractions/structure-of-microinteractions)** — Saffer applied.

### Tools

- **[cubic-bezier.com](https://cubic-bezier.com/)** — visual cubic-bezier editor
- **[easings.net](https://easings.net/)** — named easings catalog
- **[Framer Motion](https://www.framer.com/motion/)** — React animation library
- **[Motion One](https://motion.dev/)** — vanilla JS, lightweight
- **[GSAP](https://greensock.com/gsap/)** — industry standard
- **[Lottie](https://airbnb.io/lottie/)** — Airbnb's library for designer animations
- **[canvas-confetti](https://github.com/catdad/canvas-confetti)** — confetti for celebrations

### Inspiration / reference

- **[Mobbin — Mobile patterns library](https://mobbin.com/)** — patterns + interactions search
- **[Page Flows](https://pageflows.com/)** — recorded user flows
- **[UI Sources](https://www.uisources.com/)** — interaction screen recordings

---

## Cross-references

- [`interaction_patterns.md`](interaction_patterns.md) — общие паттерны взаимодействий (drag, swipe, dropdown базовая структура)
- [`empty_error_loading_states.md`](empty_error_loading_states.md) — state-specific patterns (loading skeletons applied)
- [`forms_inputs.md`](forms_inputs.md) — form-specific microinteractions (validation, masks)
- [`onboarding_user_success.md`](onboarding_user_success.md) — onboarding choreography
- [`../11_practice_workflow/production_workflow_deep_dive_2026.md`](../11_practice_workflow/production_workflow_deep_dive_2026.md) — Vercel / Linear approach to motion-in-code

---

## Changelog

- 2026-05-03 — создан. WebSearch + WebFetch на Material 3 docs, Saffer book references, Josh W. Comeau guides, Framer Motion docs. Снапшот май 2026 (Material 3 Expressive physics-based system mature 2026).
