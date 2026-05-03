# 03 — Prototyping tools: Figma, Framer, ProtoPie, Origami и AI-prototyping

## TL;DR

Прототип — то, что отделяет дизайнера от иллюстратора. Цель прототипа — **проверить гипотезу** (usability, технический риск, аппетит) до написания production-кода. Спектр fidelity: от paper sketch → клик-прототип в Figma → высокоточный motion-prototype в ProtoPie / Framer → AI-генерируемый working app в Figma Make / Claude Design (2026). **Figma Prototype покрывает 80% задач** middle-дизайнера. **Framer** — для marketing-сайтов и code-prototypes. **ProtoPie** — для sensor-based / mobile-нативных интеракций. **Origami Studio (Meta)** — для node-based logic. **Principle** — устаревший, не использовать. **AI-layer (Figma Make + Claude Design + MCP)** — выбирает реальный код вместо макета, меняет жанр прототипа в 2026.

---

## 1. Зачем нужен прототип (mental model)

Прототип ≠ финальный дизайн. Это **дешёвая проверка** до дорогой реализации.

Spectrum fidelity:

| Уровень | Время | Цель | Инструмент |
|--|--|--|--|
| Paper sketch | мин | Brainstorm, alignment с PM | Карандаш |
| Wireframe | часы | IA, flow correctness | Figma, Whimsical, Balsamiq |
| Hi-fi static | дни | Visual direction | Figma |
| Click-through prototype | дни | Usability test | Figma Prototype |
| Motion-prototype | дни-неделя | Specific interaction (gesture, transition) | ProtoPie, Framer, Principle (-) |
| Code-prototype | неделя | Technical feasibility, real data | Framer, v0, Figma Make, Claude Design |
| Pilot / production | недели-месяцы | Real users, scale | React/Vue/Swift |

**Закон:** не делай fidelity больше, чем нужно для текущего вопроса. Hi-fi прототип под brainstorm — лоss времени и фиксация деталей раньше времени.

См. [`../03_ux_design/wireframing_prototyping.md`](../03_ux_design/wireframing_prototyping.md).

---

## 2. Figma Prototype — что покрывает

### 2.1 Базовая модель

- Frame → Frame через **connection** (drag handle).
- Trigger: On click, On drag, On hover, While pressing, Mouse enter/leave, Key/Gamepad, After delay.
- Action: Navigate to, Open overlay, Close overlay, Swap with overlay, Scroll to, Open URL, Set variable, Conditional.
- Animation: Instant, Dissolve, Smart Animate, Move in/out, Push, Slide in/out.

### 2.2 Smart Animate

Если elements между frames имеют одинаковый layer name — Figma анимирует разницу (position, size, opacity, color, rotation). Это **morph между макетами** без timeline.

Использование:
- Toggle (animate handle).
- Card hover/expand.
- Tab switch.
- Drawer open/close.

Limit: всё же frame-based, не keyframe. Для сложного motion — выходишь в ProtoPie/Framer.

### 2.3 Variables в prototyping (с 2023)

Variables работают в prototype mode. Можно:
- Считать клики (`clickCount + 1`).
- Хранить state (`isModalOpen: true`).
- Conditional navigation (`if cartItems > 0 → checkout`).
- Set variable as action.

Это позволяет делать **stateful prototypes без глобального ремоделирования**: counter, toggle, stepper, form validation (basic).

### 2.4 Conditional logic

Action «If/Else»: based on variable, разные nav targets. Можно вложить в цепочку «If A & B → ... else if C → …».

### 2.5 Component preview interactions

Prototyped interaction может быть **внутри component** (на variant). Тогда хover/state работает в любом instance автоматически. Useful для buttons, accordions, dropdowns.

### 2.6 Overlay

Modal как overlay: prototype overlay с тёмным backdrop. Появляется поверх current frame, не replaces.

### 2.7 Что Figma Prototype НЕ может (хорошо)

- Реалистичный physics (spring, gesture momentum).
- Sensor input (accelerometer, gyro, camera).
- Реальные данные (только static text).
- Custom timing curves сложнее cubic-bezier preset.
- Audio.
- Multi-finger gesture (только simple drag).
- Длинная анимация в timeline (multi-step keyframes).

Для этого — выходишь в специализированный tool.

---

## 3. Framer

### 3.1 Что это сейчас (2026)

Framer — **website builder** + **prototyping tool**. С 2022 пивотировал в полноценный Webflow-конкурент с no-code сайтами. Прototyping остался, но это уже **side feature**.

[framer.com](https://www.framer.com/).

### 3.2 Сильные стороны

- **Code components**: React-компоненты, написанные в браузере. Доступ к npm packages, hooks, real data.
- **CMS**: контентные коллекции, фильтры, пагинация. Marketing/blog-сайты целиком в Framer.
- **Publish**: SSL, CDN, preview URL — деплой одним кликом.
- **Animations**: Framer Motion (родственная библиотека) — гладкие spring-анимации.
- **Forms** с встроенным backend (или Webhook → Make/Zapier).
- **Smart components**: variants по примеру Figma + interactivity.

### 3.3 Слабые стороны

- Не для production app (DB, auth, complex backend) — это всё ещё no-code. Limit features.
- Цена: $5 mini / $15 basic / $30 pro / $40 startup / per site/month.
- Vendor lock-in: ты на Framer hosting, миграция = переписать.

### 3.4 Когда использовать

- **Marketing landing/homepage** — публикуешь за день.
- **Portfolio site** — личный/студийный.
- **Hi-fi prototype для usability test** на реальном URL.
- **Microsite / event page** — быстро, красиво, дёшево.
- **Pre-MVP demo** для инвесторов / customer interview.

### 3.5 Когда НЕ использовать

- Production app с user accounts, payments, complex data.
- Long-term maintained product (lock-in цена растёт).
- Когда команда пишет код — лучше сразу Next.js + Vercel.

### 3.6 Workflow с Figma

- Импорт Figma frames → Framer pages (плагин Framer Bridge).
- Перенос вручную для сложных layout — Auto Layout пока не perfect конвертится.
- Лучше: дизайнить отдельно в Framer, ссылаясь на Figma DS как reference.

---

## 4. ProtoPie

### 4.1 Что это

[protopie.io](https://www.protopie.io/) — **timeline-based** prototyping для сложных interaction, особенно **mobile native**. Origin: ex-Samsung designers, 2017.

### 4.2 Сильные стороны

- **Sensor support**: accelerometer, gyroscope, microphone, camera, NFC, voice — реально использует hardware.
- **Multi-touch**: pinch, rotate, multi-finger gesture.
- **Variables, formulas, conditions** — гибкая логика.
- **Components, scenes** — переиспользование.
- **Connect** (cross-device prototype): работает на phone + watch + tablet одновременно.
- **Bridge** для kiosk / car HMI / автомобильных дисплеев.
- **Real data via API** (HTTP request action).
- **Audio + video playback**.

### 4.3 Слабые стороны

- Steep learning curve. Не «открыл и побежал».
- Цена: $15 personal / $35 pro / $80 enterprise per user/month.
- Не для marketing/web — нативно ориентирован на app.
- Файлы тяжёлые с media.

### 4.4 Когда использовать

- **Сложная гесtural interaction** (custom drag, swipe with momentum).
- **Wearable + phone sync** (Apple Watch + iPhone prototype).
- **Automotive HMI** — instrument cluster + central display.
- **Kiosk / IoT** — сенсоры, hardware-specific.
- **VR/AR prototype** (limited).
- **Демо на реальном устройстве** для usability test или stakeholder pitch.

### 4.5 Когда НЕ использовать

- Простая click-through — overkill (Figma).
- Web product — Framer лучше.
- Когда нет реального устройства для тестирования.

### 4.6 Workflow

Импорт макетов из Figma/Sketch (Studio plugin). Layers становятся ProtoPie objects, на них вешаешь Triggers (Tap, Drag, Tilt, Voice) → Actions (Move, Scale, Rotate, Sound, Send to other device).

---

## 5. Origami Studio (Meta)

[origami.design](https://origami.design/) — **node-based** prototyping от Facebook / Meta. Используется внутри Meta для всех major products (FB, IG, WhatsApp).

### 5.1 Сильные стороны

- **Node-based logic**: Quartz Composer-like, gives total control. Если знаешь programming — мощно.
- **Free** (Meta free tool).
- **Layer-based + animation timing**.
- **Patches** (reusable logic blocks) — DRY.
- **Real device preview** через USB.

### 5.2 Слабые стороны

- Mac only.
- Steepest learning curve среди всех. Нужно мыслить как programmer + designer.
- Маленькое community, мало tutorials (по сравнению с Figma).
- Не для team collaboration (single-user).
- Не публикуется в web URL — только app preview.

### 5.3 Когда использовать

- Если работаешь в Meta или хочешь работать там.
- Если есть time invest и нравится node-based.
- Сложные interactions, где другие tools не дают control.

### 5.4 Когда НЕ использовать

- Большинство случаев. Высокий entry cost редко окупается за пределами specific niche.

---

## 6. Principle

[principleformac.com](https://principleformac.com/).

**Status в 2026: dying.** Не обновляется с 2019 (последний release). Mac-only. Не работает stable на новых macOS Sonoma+.

**Что было сильным:** timeline-based, простая Smart Animate-подобная модель. Многие до Figma Smart Animate использовали Principle.

**Что делать сейчас:** не учить. Если унаследовал .prd-файлы — мигрируй в Figma + Smart Animate или в ProtoPie.

---

## 7. Jitter

[jitter.video](https://jitter.video/) — **browser-based motion design** (не interactive prototype, а pre-rendered motion video).

### 7.1 Что это

Простой timeline-based motion editor для UI animations. Импорт из Figma, экспорт в MP4/Lottie/GIF/MOV.

### 7.2 Use cases

- Marketing motion (intro анимация на сайт).
- Showcase для портфолио.
- Concept video для stakeholder.
- Лёгкая Lottie-продукция (см. [`06_motion_rive_lottie.md`](06_motion_rive_lottie.md)).

### 7.3 НЕ для

- Interactive prototype (это play-only video).
- Production runtime motion (для этого Lottie/Rive нативно).

Цена: free + Pro $19/мес.

---

## 8. AI-prototyping (2025-2026 layer)

С 2024 появился новый класс инструментов: **prompt → working code prototype**. Меняет game.

### 8.1 Figma Make

- Prompt + frame + design system context → React app.
- Backend: Supabase (auth, key-value).
- Publish to URL.
- См. [`../09_ai_design_tools/figma_ai_suite.md`](../09_ai_design_tools/figma_ai_suite.md).

**Use case:** middle-fidelity prototype с реальной интеракцией. Раньше требовал dev — сейчас 2-4 часа дизайнера.

### 8.2 Claude Design + Claude Code (Anthropic)

- Релиз 17 апреля 2026, **research preview**.
- Prompt → interactive HTML prototype + handoff to Claude Code → production-ready code.
- См. [`../09_ai_design_tools/claude_ecosystem.md`](../09_ai_design_tools/claude_ecosystem.md).

**Use case:** end-to-end pipeline дизайн → prod код в одной сессии. Гибче чем Figma Make для не-React stacks.

### 8.3 v0 by Vercel

[v0.app](https://v0.app/) — Vercel's AI UI generator. React + Tailwind + shadcn/ui компоненты. Интеграция с Vercel deployment.

**Use case:** компонент-генерация для NextJS-stack команд.

### 8.4 Lovable, Bolt.new

- [lovable.dev](https://lovable.dev/) — full-stack MVP, GitHub export.
- [bolt.new](https://bolt.new/) — WebContainer в браузере, полноценная IDE-как-prompt.

**Use case:** не дизайнерские тулы, скорее vibe-coding. Дизайнер использует для standalone prototype.

### 8.5 Figma MCP в IDE

С marta 2026 — **MCP server** доступен на всех paid plans. IDE (Cursor, Claude Code) запрашивает Figma через MCP, получает actual variables и component code.

**Workflow:**
1. Дизайнер делает макет в Figma (с правильным DS).
2. Dev в Cursor/Claude Code: «implement Login screen from Figma».
3. AI читает Figma через MCP, использует реальные tokens, реальные components.
4. Прототип/код готов за час, не неделю.

См. [`05_handoff_devmode_storybook.md`](05_handoff_devmode_storybook.md), [`../09_ai_design_tools/`](../09_ai_design_tools/).

---

## 9. Decision matrix: какой tool под задачу

| Задача | Best | Альтернативы |
|--|--|--|
| Click-through usability test | Figma Prototype | Maze (auto recording) |
| Modal / drawer / state toggle | Figma + Variables | — |
| Marketing landing с CMS | Framer | Webflow, Wix Studio |
| Portfolio site | Framer | Webflow, Bento, Read.cv |
| Mobile native gesture | ProtoPie | Origami |
| Wearable + phone sync | ProtoPie | — |
| Automotive HMI | ProtoPie | Origami, Unity |
| Кастомная сложная анимация | ProtoPie / Origami | After Effects export to Lottie |
| Marketing intro motion | Jitter | Rive, AE |
| Production-ready prototype с real data | Figma Make / v0 / Lovable | Bolt.new |
| End-to-end design → deploy | Claude Design + Code | Make + Cursor |
| Cross-platform (web+iOS+Android) | Native code | Flutter prototype |
| Voice / sensor IoT | ProtoPie | Origami |

---

## 10. Workflow recipes

### Recipe 1: Junior usability test prototype

**Цель:** проверить, что пользователь find «Reset password» link.

1. Figma — нарисовать 5 экранов: Login, Forgot, Email Sent, New Password, Success.
2. Connect frames (on click).
3. Smart Animate transitions.
4. Share prototype URL.
5. Maze — настроить test, отправить 10 участникам.

**Time:** 4 часа. Цена: $0 (Figma free).

### Recipe 2: Middle motion-prototype для card swipe

**Цель:** показать, что swipe-to-dismiss feels right.

1. Figma — макет карточки.
2. Не пытаться в Figma — только static.
3. ProtoPie — импорт, повесить Drag trigger, Move + Scale + Opacity actions.
4. Test на реальном телефоне через ProtoPie Player.
5. Iterate timing curves.

**Time:** 1 день. Цена: $35/мес ProtoPie.

### Recipe 3: Senior end-to-end

**Цель:** отвалидировать новый dashboard concept перед dev'ом.

1. Figma — design system + макеты.
2. Figma Make — prompt с frame + Make Kit (DS-package) → React prototype с real-looking data.
3. Опубликовать URL.
4. Senior testing с 5 customers через Lookback.
5. Iterate в Figma → re-prompt → re-publish.
6. После validation: Claude Code + Figma MCP → production implementation.

**Time:** 3 дня вместо 2 недель. Цена: $50/мес combined.

### Recipe 4: Marketing site

**Цель:** новый product page за неделю.

1. Figma — дизайн в pixel.
2. Framer — recreate (или Figma Bridge import).
3. CMS-collection для testimonials, features.
4. Forms → Webhook to HubSpot.
5. Publish to www.product.com/feature.

**Time:** 1 неделя без dev. Цена: $30/мес Framer Pro.

---

## 11. Tools comparison table

| | Figma Prototype | Framer | ProtoPie | Origami | Jitter | Make | v0 |
|--|--|--|--|--|--|--|--|
| **Цена/мес** | included | $5–40 | $15–80 | free | $0–19 | included w/ Figma | free–$20 |
| **Web** | ✓ | ✓ | preview | — | export | ✓ | ✓ |
| **Mobile native preview** | ~ | ~ | ✓ | ✓ | — | — | — |
| **Sensor input** | — | — | ✓ | ✓ | — | — | — |
| **Multi-touch** | — | — | ✓ | ✓ | — | — | — |
| **Real data API** | — | ✓ | ✓ | ✓ | — | ✓ | ✓ |
| **Code export** | — | ✓ (React) | — | — | — | ✓ (React) | ✓ (React) |
| **Publish URL** | share link | ✓ | preview link | — | embed | ✓ | ✓ |
| **Learning curve** | low | medium | high | very high | low | low | low |
| **Team collab** | excellent | good | OK | poor | OK | OK | OK |
| **AI-generation** | — | ~ | — | — | — | ✓ | ✓ |

---

## 12. Choosing your stack

### Solo / freelance: Figma + Framer

$16 + $5 = **$21/мес**. Покрывает 90% работ. Web, marketing, prototypes — всё внутри.

### In-house product designer (middle): Figma + occasional ProtoPie

$16 + $35 (если нужен) = **$16-51/мес**. ProtoPie берёшь под конкретный mobile-feature.

### Senior / lead in product company: Figma Pro + Framer + Make + Claude Pro

$16 + $30 + included + $20 = **$66/мес**. AI-layer обязателен в 2026.

### Mobile-first studio (Apple Watch, automotive): Figma + ProtoPie Pro

$16 + $35 = **$51/мес**. Origami добавляешь, если нужно (free).

---

## 13. Red flags

1. **Hi-fi prototype для wireframe-stage вопроса** — сжигаешь время.
2. **Использование Principle в 2026** — мёртвый стек, мигрируй.
3. **Build prototype, который ближе к production codebase** — путаешь, тратишь время на «почти как Production».
4. **Game-grade animations в Figma Prototype** — упираешься в limit и frustrate.
5. **AI prototype без human review** — код может выглядеть, но иметь broken accessibility, no error states, hardcoded data.
6. **ProtoPie без реального устройства** — не получаешь main value.
7. **Framer как production app для customer signups** — limit features прорываются месяца через 3.
8. **Не share с PM/eng в early stage** — собираешь feedback в last hour, теряешь time.
9. **Figma Make без design system context** — generic AI slop, теряет brand.
10. **Не учитываешь edge states в prototype** — happy path выглядит, но usability test проваливается на error.

---

## 14. Further reading

- [Figma — Prototyping basics](https://help.figma.com/hc/en-us/categories/360002042553-Prototyping).
- [Figma — Variables in prototypes](https://help.figma.com/hc/en-us/articles/15339657135767).
- [Framer — Learning](https://www.framer.com/learn/) — официальные tutorials.
- [ProtoPie School](https://www.protopie.io/learn) — guided lessons.
- [Origami Tutorials](https://origami.design/learn/).
- [Smashing — Mobile Prototyping with ProtoPie](https://www.smashingmagazine.com/category/protopie).
- [Figma Make GA blog](https://www.figma.com/blog/figma-make-general-availability/).
- [Anthropic — Claude Design](https://www.anthropic.com/news/claude-design-anthropic-labs).
- [v0 docs](https://v0.app/docs) — AI UI generator.
- [UX Tools — Prototyping survey](https://uxtools.co/survey/) — что используют дизайнеры реально.

---

## Cross-references

- [`01_stack_by_seniority.md`](01_stack_by_seniority.md) — где prototyping в общем стеке
- [`02_figma_mastery.md`](02_figma_mastery.md) — Figma как основной prototyping tool
- [`05_handoff_devmode_storybook.md`](05_handoff_devmode_storybook.md) — handoff после prototype
- [`06_motion_rive_lottie.md`](06_motion_rive_lottie.md) — motion дополнительно к prototype
- [`../03_ux_design/wireframing_prototyping.md`](../03_ux_design/wireframing_prototyping.md) — fidelity ladder
- [`../09_ai_design_tools/ai_augmented_workflow.md`](../09_ai_design_tools/ai_augmented_workflow.md) — AI-prototyping
- [`../09_ai_design_tools/figma_ai_suite.md`](../09_ai_design_tools/figma_ai_suite.md) — Figma Make
- [`../09_ai_design_tools/claude_ecosystem.md`](../09_ai_design_tools/claude_ecosystem.md) — Claude Design

---

## Changelog

- **2026-04-20** — создан. Figma Prototype с Variables, Framer pivot to website builder, ProtoPie sensor-based, Origami node-based, Principle dying, Jitter motion, AI-prototyping (Make + Claude Design + v0 + MCP), decision matrix, recipes.
