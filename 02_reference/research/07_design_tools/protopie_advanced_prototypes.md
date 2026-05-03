# ProtoPie — advanced prototypes: variables, sensors, voice, cross-device

## TL;DR

ProtoPie ([protopie.io](https://www.protopie.io/)) — **timeline-trigger-response** prototyping tool для интеракций, которые **Figma Prototype не вытягивает**: physics-based gesture, sensor input (gyro/mic/camera), conditional logic с formulas, real data via API, multi-device sync (phone + watch + tablet), voice prototyping, automotive HMI. Используется BMW, Samsung, LG как **de facto rapid prototyping standard**. Pricing 2026: Free (2 prototypes), Basic $25/mo (1 seat), Pro $47/mo/editor, Enterprise custom + on-premises. **ProtoPie Connect** — отдельный layer для hardware integration (Arduino, OBD car port, IoT). Когда Figma prototype упирается в noodle chaos и бесконечные frames — выходишь в ProtoPie. Steep learning curve (думать как программист), но возможности уровня production app demo.

---

## 1. Что это

ProtoPie — **trigger → response** prototyping engine, основан 2017 ex-Samsung designers. Не «click between frames», а полноценный **interaction model**:

- **Triggers** (что начинает взаимодействие): tap, drag, mic, gyro, voice, conditional, key, mouse, input, sensor
- **Responses** (что происходит): move, scale, rotate, opacity, color, sound, send to other device, conditional logic, set variable
- **Variables** + **formulas** для stateful prototypes
- **Components + Scenes** для reuse и navigation
- **Cloud sharing** + **mobile player app** для real device testing

**Apr 2026:** ProtoPie сильнее всего в **automotive HMI** (instrument cluster prototyping для BMW, Hyundai, GM), **wearable + phone sync** (Samsung Galaxy Watch + phone), **voice UI** (Google Assistant, Alexa flows), **complex mobile gestures**. Не для marketing/web (Framer лучше) и не для click-through prototypes (Figma лучше).

URL: [protopie.io](https://www.protopie.io/)

---

## 2. Ключевые features

### 2.1 Trigger × Response — основа

В отличие от Figma («connection arrow между frames»), ProtoPie — **timeline-based**. Каждый layer на canvas может иметь:

- Multiple triggers (tap, drag, key, voice)
- Каждый trigger → chain of responses на timeline (с delay, easing, duration)
- Responses могут влиять на multiple layers одновременно

**Пример:** drag photo card → simultaneously:
- Card moves with finger (response 1)
- Card scales 1.05x (response 2)
- Background blur 0→10 (response 3)
- Sound «pickup» plays (response 4)
- Variable `isDragging = true` (response 5)

В Figma такое требует variants + workarounds + Smart Animate workaround. В ProtoPie — natural model.

### 2.2 Variables & Formulas

ProtoPie variables работают как реальное programming:
- **Number, String, Boolean, Object** types
- **Math operations**: `cartTotal + itemPrice * quantity`
- **String operations**: `concat(firstName, ' ', lastName)`
- **Conditional formulas**: `if (price > 100, 'expensive', 'cheap')`
- **Functions**: random, ceil, floor, abs, min, max, length, regex
- **Date/time** functions

**Пример use:** shopping cart prototype с real math:
```
itemCount = sum(cart.items.quantity)
subtotal = sum(cart.items.price * cart.items.quantity)
tax = subtotal * 0.08
total = subtotal + tax + shipping
```

Все updates real-time на screen. В Figma этого нет — только Variables (Number/String/Boolean/Color) с примитивными «set value».

### 2.3 Real text input

ProtoPie имеет **native text input field** — пользователь печатает реальный текст, сохраняется в variable, валидируется regex'ом, отображается на других screens.

Use case: **email validation** — input email field → if regex matches `^[^@]+@[^@]+\.[^@]+$` → enable submit button. В Figma такого нет вообще.

### 2.4 Sensor input (мобильные)

ProtoPie имеет access к **device hardware** через Pie Player app:
- **Accelerometer** (tilt phone)
- **Gyroscope** (rotation orientation)
- **Microphone** (sound level / voice recognition)
- **Camera** (capture/preview)
- **Proximity sensor** (close phone to face)
- **3D Touch / Force Touch** (pressure)
- **NFC** (limited)

**Пример:** AR-like prototype — наклоняешь phone → background panorama scrolls (gyro). Или: voice-activated search — say «Find hotels in Paris» → screen transitions с recognition.

### 2.5 Voice prototyping

С 2020 ProtoPie имеет **voice triggers**:
- **Speech-to-text** input (recognized phrases trigger scene navigation)
- **Voice output** (text-to-speech responses)

Use case: **Alexa / Google Assistant flow demos** до production. Дизайнер тестирует «как это звучит» с реальным мобильником.

### 2.6 Multi-device + ProtoPie Connect

**ProtoPie Connect** ($20/user/mo Connect Core add-on) — отдельный desktop app, который синхронизирует prototypes между devices:

- **Cross-device**: phone → watch (например, notification на phone → vibration + display на watch)
- **Multi-screen**: tablet + phone simultaneous (phone controls tablet display)
- **Hardware integration**:
  - **Arduino** — physical buttons control prototype, prototype sends signals to LEDs
  - **OBD port (cars)** — receive real car diagnostics (speed, RPM, fuel level)
  - **APIs** — HTTP requests, WebSocket, MQTT
  - **Plugins** custom (Python, JS) для exotic hardware

**Это main differentiator** — ProtoPie стал de facto standard для **automotive HMI** и **smart home** prototyping. BMW использует для всех iX models cluster.

URL: [protopie.io/connect](https://www.protopie.io/connect)

### 2.7 Components + Scenes

- **Component**: reusable layer group с встроенными triggers/responses (как React component)
- **Scene**: «screen» в navigation — chain scenes для multi-screen flow
- **Container**: визуальная группировка (как Frame в Figma)

Allows building maintainable prototypes 50+ screens (vs Figma noodle chaos в больших prototypes).

### 2.8 Import from Figma/Sketch/XD

- **ProtoPie Studio plugin для Figma** — выбираешь frames → import в ProtoPie с preserved layers
- Layers, text, colors, images, vectors сохраняются
- Auto-layout не переносится (нужно re-do)
- Re-import при изменениях (manual merge)

### 2.9 Pie Player app (mobile + tablet + watch)

Free iOS/Android/watchOS app для **preview prototypes на real device**. Sync через cloud:
- Open ProtoPie Cloud в Player
- Все sensors, gestures, voice работают как в production app

### 2.10 Recording + handoff

- **Built-in screen recording** — генерация .mp4/.gif видео demo
- **Handoff Recording** — eng получает recording + spec doc с triggers/responses (на Pro)

---

## 3. Pricing 2026

| План | Цена | Prototypes | Scenes | Storage | Watermark | Notes |
|---|---|---|---|---|---|---|
| **Free** | $0 | 2 | 2/proto | 50 MB | Yes | Trial-quality |
| **Basic** | $25/mo (~$18.50/mo annual) | 20 | 10/proto | 500 MB | **No** | Solo designer |
| **Pro** | $47/mo/editor | unlimited | unlimited | 5 GB team | No | Team features |
| **Enterprise** | Custom (~$2000–2500/seat/year) | unlimited | unlimited | unlimited | No | On-premises, AWS, SSO |

**Annual billing — до 26% off.**

**Add-ons:**
- **ProtoPie Connect Core** — $20/user/mo для cross-device + Arduino + custom plugins
- **User Testing** — limited-time annual add-on

**Education:** free для students/teachers (с verification).

URL: [protopie.io/plans](https://www.protopie.io/plans)

**Что добавляется снизу вверх:**
- Basic: no watermark, 20 prototypes, voice/camera/text input/gestures
- Pro: unlimited prototypes, team workspace, handoff recordings, Pie components
- Enterprise: dedicated AWS/on-prem, SAML SSO, custom integrations, support SLA

**Pricing шок:** $47/mo Pro per editor — выше Figma Pro ($15). Оправдано, если ты делаешь регулярно interactions, которые Figma не вытягивает.

---

## 4. Сравнение с альтернативами

| Критерий | ProtoPie | Figma Prototype | Framer | Origami Studio | Principle |
|---|---|---|---|---|---|
| **Click-through prototype** | OK (overkill) | **Native** | OK | OK | OK |
| **Smart Animate** | ✓ via responses | **Native** | ✓ via Motion | Node-based | Timeline |
| **Variables/Formulas** | **Strong (math, regex)** | Limited (set value) | Native (JS) | Strong (nodes) | Limited |
| **Sensor input** | **Native (gyro/mic/cam)** | No | Web API | Limited | No |
| **Voice prototyping** | **Native** | No | Possible (custom) | No | No |
| **Multi-device sync** | **Native (Connect)** | No | No | No | No |
| **Hardware integration** | **Arduino/OBD/IoT** | No | No | No | No |
| **Real text input** | **Native** | No (workaround) | Native (HTML) | Limited | No |
| **Real data via API** | **Native (HTTP)** | Limited (variables modes) | Native (Fetch) | Limited | No |
| **Production code output** | No | No | **Yes (React export)** | No | No |
| **Pricing** | $25–47/mo | $15/mo Figma Pro | $10–30/mo | Free (Mac only) | $129 lifetime (legacy) |
| **OS** | Mac/Win/Linux | Browser | Browser | Mac only | Mac only |
| **Team features** | Pro+ | Native (Figma) | Native | Single-user | Single-user |
| **Learning curve** | **Steep** | Easy | Medium | Steepest | Easy |

### 4.1 Когда ProtoPie > Figma Prototype

- Need **physics-based gesture** (drag with momentum, pinch with zoom anchor)
- **Sensor-based** prototype (AR demo, car HMI, smart watch)
- **Real text input** validation
- **Multi-device sync** (phone + watch demo)
- **Voice UI** prototype
- **Conditional logic** на 5+ branches с formulas
- **Real API data** (live weather, currency, location)

### 4.2 Когда Figma > ProtoPie

- 80%+ prototypes — click-through между frames
- Команда уже в Figma (не плодить tools)
- Smart Animate enough
- Time budget низкий (Figma faster для basics)
- Stakeholder review через web URL без install

### 4.3 Когда Framer > ProtoPie

- **Web prototype** (не mobile native)
- Нужен **production code output** (React)
- **Marketing landing** с CMS
- React component reuse важен

### 4.4 Когда Origami Studio > ProtoPie

- **Внутри Meta** (FB/IG/WA designer)
- Free Mac-only OK
- Comfortable с **node-based** programming model
- Не нужны team features (single-user)

### 4.5 Когда Principle уже не использовать

Principle EOL'нул в 2022 (no updates). Legacy installations работают, но:
- Single-platform Mac
- No collab
- ProtoPie/Origami доминируют этот space

---

## 5. Workflow practical: travel app — booking calendar с animated date picker

**Контекст:** дизайнишь travel app. Date picker — критическая UX часть (выбор range дат с visual feedback). Figma prototype не вытягивает interactive calendar (нельзя реально выбирать диапазон с press-drag). Делаешь в ProtoPie.

**Шаг 1 (15 мин): Импорт из Figma**
- В Figma готов calendar grid (6 weeks × 7 days = 42 cells)
- Header с месяцем/годом
- Plugin ProtoPie Studio → import frames
- Calendar appears в ProtoPie с layers

**Шаг 2 (20 мин): Setup variables**
```
checkInDate = null
checkOutDate = null
isSelectingCheckOut = false
hoveredDate = null
nights = 0
```

**Шаг 3 (45 мин): Triggers на cells**

For each date cell:

**Trigger: tap**
- If `checkInDate == null` → set `checkInDate = thisDate`, set `isSelectingCheckOut = true`
- Else if `isSelectingCheckOut == true` → if `thisDate > checkInDate` → set `checkOutDate = thisDate`, set `nights = thisDate - checkInDate`
- Else (re-tap on first) → reset all vars

**Trigger: hover (для desktop) / touch-move (для mobile)**
- If `isSelectingCheckOut == true` → set `hoveredDate = thisDate`
- Highlight всех dates в range (checkIn → hoveredDate) с lighter blue color (response: opacity tweak)

**Шаг 4 (30 мин): Visual feedback**

Conditional responses на каждом cell:
- If `thisDate == checkInDate` → background dark blue, white text, scale 1.1
- If `thisDate == checkOutDate` → background dark blue, white text, scale 1.1
- If `checkInDate < thisDate < checkOutDate` → background light blue, dark text
- If `checkInDate < thisDate < hoveredDate` (during selection) → background lighter blue
- Else → no background, dark text

Анимации: easing «easeOutCubic», duration 200ms — гладкое появление background.

**Шаг 5 (20 мин): Header info**

Top header показывает:
- If `checkInDate != null && checkOutDate == null` → «Pick checkout date»
- If `checkInDate != null && checkOutDate != null` → `nights` nights (1 night → «1 night», 2+ → «N nights»)
- Total price calculation: `nights * pricePerNight + cleaningFee + taxes`

**Шаг 6 (20 мин): Edge cases**

- Cell для **today** — dotted border (visual indicator)
- Cell для **past dates** — opacity 0.3, no tap response
- Cell для **fully booked dates** (predefined в variable list) — strikethrough, red text
- Swipe left/right на header → previous/next month (multi-trigger swipe)

**Шаг 7 (10 мин): Test на real device**
- Cloud share → open в Pie Player на iPhone
- Test real touch/drag interactions
- Adjust easing если feels janky

**Result:** working interactive calendar с realistic UX, который **показывает stakeholder/usability test** как будет выглядеть production app. Невозможно в Figma Prototype.

**Сколько Figma не справился бы:**
- 30+ frames для каждого state combination
- Smart Animate не покроет conditional range highlighting
- Variables не позволяют math operations
- Real-time `nights` count невозможен

В ProtoPie — 2.5 часа работы на полностью working prototype.

---

## 6. Limitations

### 6.1 Не умеет
- **Production code output** — это prototype, не deployable app (Framer лучше для этого)
- **Backend logic** — нет database, auth, multi-user real-time data
- **Web target** — primarily mobile/automotive (web prototypes слабее)
- **Heavy 3D/WebGL** — нет (use Spline + Figma instead)
- **Live multi-user editing** prototype (как Figma collab) — single-user editing only
- **Free tier sufficient** для serious work — 2 prototypes, 2 scenes ограничивает

### 6.2 Risk-факторы
- **Steep learning curve** — программирование mindset (variables, conditions, formulas) требует ~10–20 часов до productive
- **Time-to-prototype выше Figma** для basic flows — overhead если 80% работ — click-through
- **Pricing** $47/mo Pro vs $15 Figma — нужно justify regular use
- **Niche market** — если уйдёшь из automotive/mobile-heavy команды, skill переоценивается
- **Файлы тяжёлые** с media (audio/video/images) — cloud sync slow на slow internet
- **Plugin Figma → ProtoPie** не perfect (manually fix layouts после import)

### 6.3 Когда плохо подходит
- **Web product design** — Framer/Webflow лучше
- **Solo designer без mobile/sensor needs** — Figma достаточно
- **Marketing/landing pages** — Framer
- **Internal dashboards** — high-fi static в Figma + handoff
- **Heavy click-through user testing** (50+ screens) — Figma + Maze easier

---

## 7. Travel/housing app use cases

### 7.1 Booking calendar с date range
Главный use case (раздел 5). Interactive date picker, который Figma не вытягивает.

### 7.2 Map interactions (search results)
Travel apps часто имеют map view с listings. ProtoPie:
- **Pinch to zoom** on map (gesture trigger)
- **Tap pin** → bottom sheet with listing detail (slide-up animation)
- **Drag bottom sheet** → expand/collapse states (snap points)
- **Swipe pins** carousel при множественных listings рядом

В Figma такое — noodle chaos из 50+ frames.

### 7.3 Photo gallery с pinch zoom
Listing detail page обычно имеет 5–20 photos. ProtoPie:
- **Swipe** between photos
- **Pinch zoom** на selected photo (real anchored zoom)
- **Double tap** для quick zoom
- **Drag down** to dismiss (с opacity blur background)

Native iOS/Android-like gallery — невозможна в Figma.

### 7.4 Drag-to-refresh на search results
Mobile pattern — pull down → refresh. ProtoPie:
- Drag trigger on list
- If drag distance > 100px → refresh animation (spinner)
- Release → API call simulation → results update

### 7.5 Voice search demo
Future feature: «Hey app, find me hotels in Paris under $200». ProtoPie:
- Voice trigger «Find me hotels»
- Speech-to-text → `query` variable
- Scene transition → search results screen
- Demo для product/exec review до eng implementation

### 7.6 Multi-device booking confirmation
Booking confirmed на phone → notification на Apple Watch. ProtoPie Connect:
- Phone: «Confirm booking» tap → animation
- Watch (paired в Connect): receives signal → vibrate + show confirmation summary
- Demo для smart watch product team

### 7.7 In-car travel guide (automotive HMI)
Если travel app расширяется в car: ProtoPie Connect + OBD port:
- Connect к real car diagnostics (speed, location)
- Display next destination на car screen
- Voice navigation triggers
- Demo для car OEM partnerships

### 7.8 Form validation (booking checkout)
Email/phone/credit card fields с real validation:
- Real input via ProtoPie text field
- Regex validation в formula
- Visual feedback: green border / red border + error text
- Submit button disabled until all fields valid

В Figma не реализуется без сложных variants workarounds.

---

## Further reading

- [ProtoPie official](https://www.protopie.io/) — главная
- [ProtoPie Plans](https://www.protopie.io/plans) — pricing
- [ProtoPie Connect](https://www.protopie.io/connect) — cross-device + IoT
- [ProtoPie Automotive](https://www.protopie.io/solutions/automotive) — car HMI use cases
- [ProtoPie vs Figma](https://www.protopie.io/blog/protopie-vs-figma) — official comparison
- [ProtoPie & Figma integration (Figma Help)](https://help.figma.com/hc/en-us/articles/360039829254-ProtoPie-and-Figma) — workflow
- [Drag and Release tutorial (Design+Code)](https://designcode.io/protopie-drag-and-release/) — deep practical example
- [Voice & Cross-Device Prototyping (ProtoPie blog)](https://www.protopie.io/blog/voice-and-cross-device-prototyping) — advanced techniques
- [Software & Hardware Integrated Prototyping](https://www.protopie.io/blog/software-hardware-prototyping) — Connect deep dive
- [ProtoPie Review 2026 (UI Guides)](https://www.uxguides.com/tools/protopie-review) — independent review

---

## Cross-references

- [`./prototyping_tools.md`](./prototyping_tools.md) — ProtoPie в общем spectrum'е (главный sibling)
- [`./figma_mastery.md`](./figma_mastery.md) — Figma как source-of-truth design до ProtoPie
- [`./motion_rive_lottie.md`](./motion_rive_lottie.md) — alternative animation tools
- [`./framer_websites_landing.md`](./framer_websites_landing.md) — web альтернатива
- [`../01_foundation/ux_ui_tools_landscape_2026.md`](../01_foundation/ux_ui_tools_landscape_2026.md) — место в общей карте
- [`../03_ux_design/wireframing_prototyping.md`](../03_ux_design/wireframing_prototyping.md) — где ProtoPie в UX-pipeline

---

## Changelog

- 2026-05-03 — создан
