# 06 — Motion design: principles, Lottie, Rive, Framer Motion, GSAP

## TL;DR

Motion в UI ≠ декорация. Это **функциональный язык**: связывает states, обозначает иерархию, объясняет где появилось / куда исчезло, даёт affordance. **Принципы Disney 12** → Material Motion / Apple HIG. Базовые правила: **150-400ms для UI**, easing функция важнее duration, **respect `prefers-reduced-motion`**. Стек: **Figma Smart Animate** (basic), **CSS transitions/animations + Framer Motion** (web runtime), **Lottie** (After Effects → JSON, illustration animation), **Rive** (state machine, smaller files, interactive runtime), **GSAP** (тяжёлый web motion), **Jitter** (browser tool для UI motion). Когда что: **Lottie** для одноразовой иллюстрации; **Rive** когда нужна интерактивность и state; **Framer Motion / CSS** для UI transitions. Bodymovin — старый AE plugin для Lottie, заменён LottieFiles AE plugin'ом.

---

## 1. Зачем motion в UI

Motion решает 5 задач:

1. **State communication.** Object меняет state — анимация показывает переход (button hover → active).
2. **Spatial orientation.** Element куда-то «улетел» — пользователь понимает куда (drawer open from right).
3. **Hierarchy / focus.** Loading shimmer привлекает внимание, error shake — alert.
4. **Continuity.** Page transitions, list reorder, modal entry — без motion пользователь теряет контекст («где я? что произошло?»).
5. **Brand expression.** Character motion — отличает Stripe от Linear от Apple.

**Что motion делать НЕ должен:**
- Замедлять основной flow (300ms × 4 экрана = 1.2 секунды задержки на каждом тапе).
- Отвлекать (моргающие баннеры, autoplay видео).
- Заменять контент (motion sickness — 35% юзеров чувствительны).

---

## 2. Принципы motion (Disney 12 → UI 8)

Disney 12 principles (Frank Thomas, Ollie Johnston, 1981) — основа любой анимации.

В UI применимы:

### 2.1 Squash & stretch (адаптировано)
Объект слегка деформируется при impact / activation. В UI — кнопка чуть «сжимается» (`scale: 0.96`) при tap. Не overdo — visual sugar, не gimmick.

### 2.2 Anticipation
Перед действием — обратное движение. Card перед expand'ом slightly «вдыхает» (scale: 0.98), потом extends. Подготавливает глаз.

### 2.3 Staging
Композиция кадра — что в фокусе. В UI: при modal open — backdrop затемняется ДО появления modal, не одновременно. Сценирует attention.

### 2.4 Follow-through & overlap
Элементы движутся не в один момент. List items появляются с stagger (50-100ms между). Drawer open — header, content, footer — slight delay.

### 2.5 Slow in & slow out (easing)
Объекты в реальном мире не двигаются с постоянной скоростью. Acceleration → deceleration. **Linear easing — антипаттерн**, всегда что-то более естественное.

Стандартные easings:
- `ease-out` — старт быстрый, конец медленный → элемент **появляется** (modal open).
- `ease-in` — старт медленный, конец быстрый → элемент **исчезает** (modal close).
- `ease-in-out` — два конца медленные → element **moves between states** (toggle position).
- `cubic-bezier(0.4, 0, 0.2, 1)` — Material Standard.
- `cubic-bezier(0.16, 1, 0.3, 1)` — soft easeOut, мягко.
- Spring (Framer Motion, Apple): без duration, физика. `{ type: "spring", damping: 20, stiffness: 200 }`.

### 2.6 Arcs
Реальные движения не по прямой. UI: bouncing notification, spring transitions — arcs дают «жизнь».

### 2.7 Timing
Длительность определяет character. Быстро = energetic, медленно = elegant / luxury.

### 2.8 Appeal
Motion должен быть pleasant, не jarring. No flicker, no jitter, no «хочется выключить».

---

## 3. Тайминг — правила

### 3.1 Duration ranges

| Тип | Duration | Рационал |
|--|--|--|
| Hover, focus, active feedback | 50-150ms | Mгновенная реакция, не «think» |
| Small UI (button state, toggle) | 150-250ms | Ощутимо, но не задерживает |
| Medium UI (drawer, modal, accordion) | 250-400ms | Estab spatial transition |
| Large UI (full-page transition, hero anim) | 400-700ms | Storytelling, но max threshold |
| Decorative / loading | indefinite (loop) | Не блокирует action |

**Material Design рекомендации:**
- Small object animation: 100-150ms.
- Medium: 200-300ms.
- Large: 250-500ms.

**Apple HIG**: «animations should feel snappy» — короче лучше.

**Magic number 250ms** — старт от него, корректируй вверх/вниз по ощущению.

### 3.2 Что не должно превышать ~400ms

UI feedback на действие пользователя. Если он нажал — он ожидает реакции до 400ms. Иначе — feels broken.

Исключение: только если это намеренный «thinking» state (loader, paywall transition, onboarding ceremony).

### 3.3 Stagger (для lists, grids)

Каждый элемент с delay: `(index × 30-80ms)`. Создаёт ощущение sequence, а не popcorn'а.

Limit: 10 items × 50ms = 500ms total — приемлемо. 50 items × 50ms = 2500ms — too long, либо урезать stagger, либо animate group.

---

## 4. Material Motion (Google)

[m3.material.io/styles/motion](https://m3.material.io/styles/motion/overview).

### 4.1 Choreography concepts
- **Container transform**: element transforms во weights / shape от A → B (card → page).
- **Shared axis**: transitions between siblings (tab change — slide horizontally).
- **Fade through**: A fade-out → B fade-in (different category).
- **Fade**: simple appear/disappear (not paired).

### 4.2 Easing tokens
- `Standard` — `cubic-bezier(0.2, 0, 0, 1)` — most transitions.
- `Standard accelerate` (exit) — `cubic-bezier(0.3, 0, 1, 1)`.
- `Standard decelerate` (enter) — `cubic-bezier(0, 0, 0, 1)`.
- `Emphasized` — для important moments — spring-like.

### 4.3 Duration tokens
- 50, 100, 150, 200, 250, 300, 400, 500, 700, 1000ms — discrete scale.

**Practical:** даже не используя Material — позаимствовать tokens. Discrete scale > magic numbers.

---

## 5. Apple HIG motion

[developer.apple.com/design/human-interface-guidelines/motion](https://developer.apple.com/design/human-interface-guidelines/motion).

Принципы:
- **Subtle, не флешевая.** Apple stays restrained.
- **Spring physics by default** — UIView animations используют spring.
- **Respect Reduce Motion accessibility setting** — в iOS системный toggle.
- **Use motion to communicate, not entertain.**

Examples:
- App opens → continuous transition с launch screen → first screen.
- Pull-to-refresh — feedback через elastic bounce.
- Swipe gestures — reveal underneath с rubber-band edge.

---

## 6. `prefers-reduced-motion` (a11y!)

CSS media query, system preference: «reduce motion».

```css
@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after {
    animation-duration: 0.01ms !important;
    transition-duration: 0.01ms !important;
  }
}
```

Кому критично: вестибулярные расстройства, сенсорная чувствительность (autism), мигрень. WCAG 2.3.3 (AAA) — **animation from interactions** должна быть disable-able.

В Framer Motion:
```tsx
const shouldReduceMotion = useReducedMotion();
<motion.div animate={shouldReduceMotion ? {} : { x: 100 }} />
```

В Rive — runtime API даёт `respectsReducedMotion` checking.

В Lottie — нужно loaded controller сам проверяет media query.

**Дизайнер обязан** в spec'е указать «if `prefers-reduced-motion` — disable, fade-only, или show static end-state».

---

## 7. Lottie — illustration animation

### 7.1 Что это

[lottiefiles.com](https://lottiefiles.com/), [airbnb.io/lottie](http://airbnb.io/lottie). Open-source format (JSON) от Airbnb (2017). Создаётся в **After Effects** через **Bodymovin** plugin (legacy) или официальный **LottieFiles AE plugin**.

Воспроизводится runtime библиотеками: lottie-web, lottie-ios, lottie-android, lottie-react-native, lottie-flutter.

### 7.2 Когда Lottie

- **Illustration animation**: hero иконка, error 404 character, onboarding mascot.
- **Microinteraction**: success checkmark, like button burst, loading spinner.
- **Loops**: ambient background motion.
- **One-time replay**: triggered анимации без интерактива.

### 7.3 Strengths

- Vector — scales, не теряет качество.
- Маленький filesize (5-50KB типично vs MP4 1MB+).
- Cross-platform (web, iOS, Android, RN, Flutter).
- AE — мощный motion tool.
- Огромная free / paid library на LottieFiles.

### 7.4 Weaknesses

- Не interactive (нельзя «pause при hover», «react на input»).
- Performance issues если сложный (много paths, many layers).
- Не все AE features supported (некоторые expression, 3D).
- Большие animations всё-таки тяжёлые (JSON 100KB+ парсится медленно).

### 7.5 Workflow

1. Дизайнер делает анимацию в After Effects (или импортирует Figma frame в AE).
2. Bodymovin / LottieFiles plugin → Export to JSON.
3. JSON file commit'ится в repo.
4. Frontend: `import animation from './check.json'; <Lottie animationData={animation} />`.
5. Test и tweak parameters (loop, autoplay, speed).

### 7.6 Bodymovin vs LottieFiles AE plugin

- **Bodymovin** — original by Hernan Torrisi (2015). Free, open. Базовый export.
- **LottieFiles AE plugin** (2020+) — улучшенный, поддерживает new features, optimization, color override на runtime. Free.

Использовать **LottieFiles AE plugin** — нет причин держать Bodymovin в 2026.

### 7.7 dotLottie (.lottie)

Compressed format (Lottie JSON + assets в ZIP). Меньше размер, поддерживает темы / variants / interactivity.

Поддерживается dotlottie-web, dotlottie-react.

### 7.8 LottieFiles platform

- Free tier — preview, basic editor.
- Pro — collaboration, larger storage.
- Brand subscription — corporate libraries.

Альтернативы: Lordicon, Iconscout — paid libraries иконок-анимаций.

---

## 8. Rive — interactive runtime

### 8.1 Что это

[rive.app](https://rive.app/). 2018, Guido Rosso (ex-2Dimensions) и команда. **Конкурент Lottie** с фокусом на **runtime interactivity** и **state machines**.

### 8.2 Killer feature: State Machine

Анимации связаны через **states** и **transitions**. Можно переключать через input (boolean / number / trigger) из кода:

```ts
import { useRive } from '@rive-app/react-canvas';
const { rive, RiveComponent } = useRive({
  src: 'button.riv',
  stateMachines: 'ButtonStates',
  autoplay: true,
});

// На событии:
rive?.stateMachineInputs('ButtonStates')[0].fire(); // trigger
```

Кнопка с state machine: idle → hover → press → success. Без code-side animation logic.

### 8.3 Strengths

- **Interactive** — реакция на input, gesture, data.
- **State machines** — declarative animation logic.
- **Меньше file size** чем Lottie (binary format `.riv`).
- **Вec-based**, scalable.
- **Editor in browser** — не нужен AE.
- **Cross-platform runtimes**: web, iOS, Android, RN, Flutter, Unity, Unreal.
- **Data binding** — анимация реагирует на live data (e.g., progress bar driven by API state).

### 8.4 Weaknesses

- Editor имеет learning curve — иной mindset чем AE.
- Меньше иллюстративных pre-made libraries.
- Community меньше Lottie.
- Pricing: free (limited), Pro $14/мес, Team $44/мес/seat.

### 8.5 Когда Rive vs Lottie

| | Rive | Lottie |
|--|--|--|
| One-shot illustration | ⚠ можно, но overkill | ✓ |
| Loading spinner | ✓ | ✓ |
| Interactive button (hover/press/success) | ✓ killer | — |
| Character reacting на input | ✓ killer | — |
| Анимация driven by API data | ✓ | — |
| AE-source workflow существует | ⚠ нужно переучиваться | ✓ |
| Маленький filesize critical | ✓ tiny | medium |
| Onboarding character full-screen | ✓ если interactive, иначе Lottie | ✓ |

**Правило:** если статика → Lottie. Если интерактив или state → Rive.

---

## 9. Framer Motion (web runtime для React)

[framer.com/motion](https://www.framer.com/motion/). Библиотека от Framer (продукт), но используется самостоятельно в React projects.

### 9.1 Что есть

- Declarative animation (`<motion.div animate={{ x: 100 }} />`).
- Spring physics by default.
- `AnimatePresence` для enter/exit transitions.
- `motion.div` как drop-in для любого тэга.
- Gesture support (drag, pan, hover).
- Layout animations (FLIP technique automatic).
- Variants (named animation states, reusable).
- `useMotionValue`, `useTransform`, `useScroll` — для сложных interactions.

### 9.2 Когда

- React-product с custom motion.
- Когда CSS transitions недостаточно (sequenced, gestural, layout-aware).
- Когда нужна decларативность и type safety.

### 9.3 Альтернативы (web)

- **CSS transitions / animations** — для базовых case'ов. Performance лучше, support везде.
- **Web Animations API** — браузерный native, без library.
- **React Spring** — старая alternative, более низкоуровневая.
- **Auto-animate** ([auto-animate.formkit.com](https://auto-animate.formkit.com/)) — drop-in добавляет smooth transitions для list reorder.

---

## 10. GSAP (heavy-duty web motion)

[gsap.com](https://gsap.com/). GreenSock, индустриальный стандарт для сложных web-анимаций (особенно scroll-driven, interactive websites Awwwards-grade).

### 10.1 Когда

- Marketing site с complex scroll storytelling.
- Custom hero animations.
- SVG drawing animation.
- Path morphing.
- Когда Framer Motion / CSS не справляется.

### 10.2 Цена

Bus 2024 — **GSAP free** (после Webflow acquisition). Все plugins (ScrollTrigger, MorphSVG, SplitText) бесплатны для commercial.

### 10.3 Не для

Простых UI transitions (overkill). React app с standard motion (Framer Motion лучше).

---

## 11. CSS animations / transitions

Не недооценивать! Для большинства UI motion — CSS достаточно и cheaper.

```css
.button {
  transition: transform 150ms cubic-bezier(0.2, 0, 0, 1),
              background-color 150ms ease-out;
}
.button:hover { transform: translateY(-1px); }
.button:active { transform: scale(0.97); }
```

Преимущества:
- 0kb runtime cost.
- GPU-accelerated (transform, opacity).
- Browser-optimized.

Limits:
- Сложная sequencing — pain без library.
- Сцепление с JS state — нужно дополнительный CSS class management.
- No physics / spring без custom.

**Практика:** для микро-interaction (hover, focus, active) — всегда CSS. Для page transitions, modal enter/exit, drag — Framer Motion / Rive.

---

## 12. Jitter — browser motion tool

[jitter.video](https://jitter.video/). Уже упоминался в [`03_prototyping_tools.md`](03_prototyping_tools.md). Основное use case — **UI motion для marketing**.

Strengths: Figma import, simple timeline, quick output (MP4 / Lottie / GIF).
Weaknesses: не для production runtime motion, видео.

---

## 13. After Effects — роль в 2026

AE остаётся **professional motion tool**. Что в нём:
- Сложные illustration animations → export Lottie.
- Marketing videos → export MP4.
- Character animation → Lottie или Rive (импорт).
- Storyboarding (для commercials, brand films).

Когда **не** AE: production UI motion (Framer Motion / Rive). AE — для художественного motion, не для button hover.

Цена: Adobe Creative Cloud single app $22.99/мес или Photography $9.99 — без AE.

---

## 14. Decision matrix

| Задача | Best | Альтернативы |
|--|--|--|
| Button hover/active feedback | CSS | Framer Motion |
| Modal open/close | Framer Motion + AnimatePresence | CSS transition |
| Drawer / sheet | Framer Motion | CSS |
| Toggle / checkbox state | CSS / Rive (если нужен fancy) | Framer Motion |
| Loading spinner | CSS / Lottie | Rive |
| Success checkmark animation | Lottie / Rive | CSS SVG path drawing |
| Onboarding mascot character | Rive (если интерактивно) / Lottie (статично) | AE → Lottie |
| Page transition (Next.js) | Framer Motion + Next route events | View Transitions API (modern) |
| Scroll-driven hero animation | GSAP + ScrollTrigger | Framer Motion useScroll |
| List reorder | Auto-Animate / Framer Motion layout | CSS FLIP custom |
| Marketing micro-motion (intro video) | Jitter / AE | — |
| Interactive 404 character | Rive | Lottie (passive) |
| Logo reveal | AE → Lottie | Rive |
| Data viz animation | D3 + GSAP / Framer Motion | Custom Canvas |

---

## 15. Workflow для дизайнера

### 15.1 От идеи до production

1. **Concept** в Figma — ключевые states.
2. **Prototype** в Figma Smart Animate — feel of timing.
3. **High-fidelity** — выбираешь tool:
   - Простое UI → CSS spec в Figma annotation для dev.
   - Иллюстрация → AE → Lottie.
   - Interactive char → Rive.
4. **Export**: Lottie JSON / Rive .riv / Figma annotation.
5. **Handoff**: ссылка на файл / asset, spec timing/easing.
6. **Review с dev** — implement, demo на staging.
7. **A11y check**: prefers-reduced-motion работает.
8. **Performance check**: doesn't drop frames.

### 15.2 Spec в Figma (что писать)

```
Modal open:
- Backdrop fade-in 200ms ease-out, opacity 0 → 0.5
- Modal scale + translate from (0.95, +20px) → (1, 0)
- Duration 250ms cubic-bezier(0.16, 1, 0.3, 1)
- Stagger: backdrop start 0ms, modal start 50ms

prefers-reduced-motion: instant fade only (200ms opacity)
```

Это **достаточно** для dev'а, не нужен Lottie или Rive файл для standard UI motion.

---

## 16. Bодает performance

Performance = 60fps minimum. 60fps = 16.6ms на кадр. Если animation тяжёлая — кадры падают, jank.

### 16.1 GPU-accelerated properties

Дёшево анимировать:
- `transform` (translate, scale, rotate)
- `opacity`
- `filter` (с осторожностью)

Дорого:
- `width`, `height` — triggers layout
- `top`, `left`, `right`, `bottom` — layout
- `box-shadow` — paint
- `border-radius` — paint
- `background-color` (на large area) — paint

### 16.2 will-change

`will-change: transform, opacity` — hint для browser. Использовать осторожно (создаёт composite layer); удалять после animation.

### 16.3 Lottie performance

Большие Lottie → парсинг медленный, render медленный. Optimize:
- Уменьшить layers в AE.
- Использовать LottieFiles optimizer.
- Renderer: Canvas (faster) или SVG (sharper) — выбор по case.

### 16.4 Rive performance

Compact .riv files (binary) — fast parse. Канвас render — efficient. Обычно лучше Lottie на сложных interactive.

---

## 17. Red flags

1. **Linear easing** — looks robotic, всегда что-то non-linear.
2. **400ms+ для UI feedback** — feels laggy.
3. **Все анимации одинаковые duration** — нет hierarchy.
4. **Нет `prefers-reduced-motion` поддержки** — accessibility fail (vestibular disorders).
5. **Lottie 1MB+ JSON** — performance kill, optimize в AE/LottieFiles.
6. **Animation без purpose** — entertain, не communicate.
7. **Auto-play hero video** на каждой странице — bandwidth + attention drain.
8. **Parallax scroll на mobile** — performance + motion sickness.
9. **Bouncy spring на каждом кнопке** — overuse, tiring.
10. **Page transition 700ms+** — multiplicative annoyance на 3-4 экранах.
11. **Использование AE без знания export** — Lottie файлы 5MB, broken effects.
12. **Rive для one-shot illustration** — overkill, Lottie проще.
13. **Lottie для interactive UI button** — limit, перейди на Rive.
14. **GSAP для маленького React app** — bundle bloat (~70KB+), Framer Motion / CSS лучше.
15. **Animation на критическом feedback path** (form submit) — задерживает confirmation.

---

## 18. Cheat-sheet

```
PRINCIPLES (Disney → UI 8)
1. Squash & stretch (subtle)
2. Anticipation
3. Staging
4. Follow-through & overlap (stagger)
5. Slow in & slow out (easing)
6. Arcs
7. Timing
8. Appeal

DURATION
- Hover/focus: 50-150ms
- Small UI: 150-250ms
- Medium UI (modal, drawer): 250-400ms
- Large (page transition): 400-700ms max
- Magic baseline: 250ms

EASING
- ease-out: enter
- ease-in: exit
- ease-in-out: continuous
- spring: physics-based

A11Y
- @media (prefers-reduced-motion: reduce)
- Disable or fade-only fallback
- Avoid >5 Hz flashes (1.4.2)

TOOLS DECISION
- CSS: hover, simple state
- Framer Motion: React UI custom
- Lottie: illustration one-shot
- Rive: interactive char + state
- GSAP: scroll storytelling
- Jitter: marketing motion video
- AE: art-direction motion source

PERFORMANCE
- transform / opacity (cheap)
- avoid width/height/top/left
- lottie < 100KB JSON
- 60fps target
```

---

## 19. Further reading

- [Disney 12 Principles of Animation](https://en.wikipedia.org/wiki/Twelve_basic_principles_of_animation) — фундаментальный.
- [Material Motion docs](https://m3.material.io/styles/motion/overview).
- [Apple HIG — Motion](https://developer.apple.com/design/human-interface-guidelines/motion).
- [Val Head — «Designing Interface Animation»](https://rosenfeldmedia.com/books/designing-interface-animation/) — must-read book.
- [Smashing — UI Animation Principles](https://www.smashingmagazine.com/2018/02/comprehensive-guide-product-design/).
- [Cassie Evans — SVG animation](https://www.cassie.codes/) — practical talks.
- [LottieFiles docs](https://docs.lottiefiles.com/).
- [Rive docs](https://help.rive.app/).
- [Framer Motion docs](https://www.framer.com/motion/).
- [GSAP learning](https://gsap.com/resources/).
- [Sarah Drasner — animation talks](https://sarahdrasnerdesign.com/).
- [WebAIM — Seizure & physical reactions](https://webaim.org/articles/seizure/) — animation safety.
- [a11yproject — Reducing motion](https://www.a11yproject.com/posts/understanding-vestibular-disorders/).

---

## Cross-references

- [`01_stack_by_seniority.md`](01_stack_by_seniority.md) — motion в общем стеке
- [`02_figma_mastery.md`](02_figma_mastery.md) — Figma Smart Animate
- [`03_prototyping_tools.md`](03_prototyping_tools.md) — prototype motion
- [`05_handoff_devmode_storybook.md`](05_handoff_devmode_storybook.md) — handoff motion spec
- [`../03_ux_design/interaction_patterns.md`](../03_ux_design/interaction_patterns.md) — microinteractions
- [`../06_accessibility/inclusive_design.md`](../06_accessibility/inclusive_design.md) — vestibular sensitivity
- [`../05_design_systems/component_architecture.md`](../05_design_systems/component_architecture.md) — motion tokens в DS
- [`../12_specializations_and_components/mobile_ios_material.md`](../12_specializations_and_components/mobile_ios_material.md) — platform motion conventions

---

## Changelog

- **2026-04-20** — создан. Disney → UI principles, Material/Apple motion, durations и easings, Lottie (LottieFiles AE plugin > Bodymovin), Rive (state machine, interactive), Framer Motion / GSAP / CSS / Jitter, decision matrix, performance, prefers-reduced-motion.
