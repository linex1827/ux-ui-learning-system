# 01 — Mobile: iOS HIG, Material Design 3, cross-platform

## TL;DR

iOS и Android — две разные платформы с разными гайдлайнами, разной типографикой, разной навигацией. **Apple HIG** (Human Interface Guidelines) — закон для iOS: tab bar снизу, nav bar сверху, sheets вместо modals, SF Pro + SF Symbols, safe areas, Dynamic Type. **Material Design 3** (Google, 2023+) — Material You: tonal palettes, dynamic color, M3-компоненты. Cross-platform (Flutter / React Native) — выбор между «адаптировать под платформу» (привычно) и «единая identity» (бренд). Mobile-specific patterns: bottom sheet, pull-to-refresh, swipe actions, thumb zones (Scott Hurff). На апрель 2026 актуально iOS 17/18/26 (Liquid Glass) и Android 15.

---

## 1. Почему mobile — отдельная специализация

Десктоп-веб дизайнер не делает mobile «по аналогии». Слишком много платформенной специфики:

- **Input modality** — touch, не mouse: hit-target ≥44pt iOS / 48dp Android, нет hover, нет cursor
- **Form factor** — экран 4–6.7", вертикальная ориентация, держится одной рукой
- **OS-level patterns** — back gesture, system share sheet, keyboard, status bar, home indicator
- **Performance budget** — 60/120fps, ограниченная RAM, battery, network (3G/wifi/offline)
- **App lifecycle** — foreground/background, push notifications, deep links, app states
- **Distribution** — App Store / Play Store review, обновления через store, версионирование платформы

Backend-параллель: разница как между REST API и gRPC — общая идея «передать данные», но протокол, runtime и tooling разные. На mobile — два протокола (iOS / Android) и пара рантаймов поверх (Flutter, RN, Kotlin Multiplatform).

---

## 2. Apple HIG — каноническая структура iOS-приложения

### 2.1 Навигация

iOS канон: **навигация двухслойная** — нижняя (между разделами) и верхняя (внутри раздела).

**Tab bar (UITabBar / TabView в SwiftUI):**
- 2–5 вкладок (Apple жёстко: больше = `More` overflow)
- Иконка SF Symbols + label (label опционально с iOS 18, но a11y требует)
- Активная — с tint color (системный accent или brand)
- Sticky снизу, не исчезает при скролле (с iOS 26 — может collapse в Liquid Glass)
- Тема: persistent locations app (Music, Photos, Mail). Не для wizard / linear flows.

**Nav bar (UINavigationBar):**
- Title (large по умолчанию с iOS 11, схлопывается в стандартный при скролле)
- Back button с названием предыдущего экрана
- 1–2 правых action (`+`, share, edit)
- Search встроен в nav bar (`searchable()` в SwiftUI)

**Push navigation:**
- Slide-in справа, back-swipe от левого края — ОБЯЗАТЕЛЬНЫЙ gesture
- Hierarchy: list → detail → sub-detail (Apple Mail, Notes)
- Не путать с modal: push = «глубже в иерархию», modal = «отдельный контекст»

### 2.2 Modals и sheets

С iOS 15 sheets — главный modal-паттерн, modal full-screen — для редких случаев.

**Sheet (.sheet в SwiftUI / pageSheet в UIKit):**
- Слайдится снизу, поверх контента
- Detents: `.medium`, `.large`, кастомные `.fraction(0.4)` (с iOS 16)
- Drag indicator опционально (`.presentationDragIndicator(.visible)`)
- Background interaction (с iOS 16): `.presentationBackgroundInteraction(.enabled)` — карта снизу, sheet сверху (Apple Maps паттерн)
- Использование: settings, compose, picker, quick action

**Full-screen cover:**
- `.fullScreenCover` — для immersive flows (camera, video player, onboarding)
- Без drag-down, нужен явный X / Done
- Modal presentation style `.fullScreen` в UIKit

**Popover:**
- iPad: всплывает рядом с anchor
- iPhone: автоматически становится sheet (adaptive presentation)

**Alert vs ActionSheet vs ConfirmationDialog:**
- Alert — критичное подтверждение, 1–2 кнопки, заголовок + сообщение
- ConfirmationDialog (бывший ActionSheet) — выбор из 2–6 опций, destructive выделяется красным
- Не использовать alert для рекламы / onboarding hints — Apple отклоняет

### 2.3 SF Symbols

С iOS 13 — системная библиотека векторных иконок, ~6000+ символов на 2026.

- **Hierarchical / Palette / Multicolor рендеринг** — один символ, разная глубина цвета
- **Variable color** (с iOS 16) — для прогресса, signal strength
- **Animation API** (с iOS 17) — `bounce`, `pulse`, `wiggle`, `replace`
- Веса (ultralight → black) и scale (small/medium/large) согласованы с SF Pro
- Скачать SF Symbols app (бесплатно от Apple) — браузер + экспорт SVG/PDF

**Правило:** не рисуй кастомные иконки если есть SF Symbol — пользователь привык, OS обновляет, поддерживает Dynamic Type / Dark Mode автоматически.

### 2.4 Типографика — SF Pro + Dynamic Type

**SF Pro** (Display / Text / Rounded / Mono) — системный font iOS, бесплатный для дизайна iOS-апп.
- SF Pro Text — до 19pt
- SF Pro Display — от 20pt
- Optical sizes — переход автоматический

**Text styles** (semantic):
- Large Title (34pt), Title 1/2/3, Headline, Body (17pt), Callout, Subheadline, Footnote, Caption 1/2
- Используй semantic styles, не raw size — иначе ломается Dynamic Type

**Dynamic Type:**
- Пользователь меняет размер текста в Settings → Accessibility → Display & Text Size
- Поддерживает 12 уровней: xSmall → AX5 (Accessibility 5, ~310% от default)
- App **обязан** масштабироваться (Apple Review проверяет)
- В Figma — установить SF Pro + соблюсти стандартные размеры; в Xcode preview — `dynamicTypeSize(.accessibility3)` для проверки

### 2.5 Safe areas, Dark Mode, Liquid Glass (iOS 26)

**Safe areas:**
- Top — status bar / Dynamic Island / notch
- Bottom — home indicator (iPhone X+) / tab bar
- Sides — landscape с notch
- В SwiftUI автоматически, в UIKit — `safeAreaLayoutGuide`
- Backgrounds (картинки, цвет) — extend под safe area; контент (text, кнопки) — внутри

**Dark Mode (с iOS 13):**
- Semantic colors (`Color.primary`, `.secondaryBackground`) — адаптируются
- Asset Catalog → Any/Dark вариант для каждого цвета и картинки
- Дизайн-проверка: оба режима с первого дня, не «потом адаптируем»
- Контраст в dark mode часто требует увеличения (тёмный фон = меньше воспринимаемого контраста)

**Liquid Glass (iOS 26, осень 2025+):**
- Новый material — «жидкое стекло», прозрачные слои с реактивным размытием
- Tab bar и nav bar становятся floating-glass поверх контента
- Дизайнеры обновляют app design под material — Apple HIG обновлены в сентябре 2025
- Подробнее: [Apple HIG — Materials](https://developer.apple.com/design/human-interface-guidelines/materials)

---

## 3. Material Design 3 (Material You)

Google анонсировал M3 в 2021, к 2023 стал default для Android 13+ и Google apps. На 2026 — стандарт для Android-разработки.

### 3.1 Что нового по сравнению с M2

- **Dynamic color** — palette генерируется из обоев пользователя (Android 12+), приложение подстраивается
- **Tonal palettes** — каждый цвет имеет 13 tones (0–100), используются для surface elevation
- **Surface tinting** — elevation выражается через color tint, не drop shadow (не отказались от теней, но менее)
- **Shape system** — corner radius как design token (none, extra-small … extra-large)
- **Typography scale** — Display, Headline, Title, Body, Label × Large/Medium/Small
- **Components** обновлены: новые Navigation Bar / Rail / Drawer, FAB c позиционированием, Top app bars (small/medium/large/center), Bottom sheets

### 3.2 Tonal palettes и dynamic color

Material color system: 5 ключевых цветов (primary, secondary, tertiary, neutral, neutral variant) → каждый раскладывается на tonal palette из 13 tones.

```
Primary 0   = #000000 (или близко)
Primary 10  = очень тёмный
Primary 40  = main brand (light theme)
Primary 80  = main brand (dark theme)
Primary 100 = #FFFFFF
```

Семантические роли (`md.sys.color.primary`, `onPrimary`, `primaryContainer`, `onPrimaryContainer` …) маппятся на tones автоматически.

Tools:
- **Material Theme Builder** ([m3.material.io/theme-builder](https://m3.material.io/theme-builder)) — ввести seed color → palette
- **Figma Material 3 Design Kit** ([figma.com/community/file/1035203688168086460](https://www.figma.com/community/file/1035203688168086460)) — официальный
- **HCT color space** (Hue-Chroma-Tone) — Google заменили HSL на perceptually uniform

### 3.3 M3 компоненты — что отличается

- **Navigation Bar** (был Bottom Navigation) — 3–5 пунктов, активный с pill background
- **Navigation Rail** — вертикальная для tablet/foldable, заменяет drawer на широких экранах
- **Floating Action Button** — теперь 4 размера (Small / Default / Large / Extended), с container color
- **Top app bar** — Small (default), Center-aligned, Medium (с padding), Large (с большим title, схлопывается при scroll — аналог iOS large title)
- **Cards** — Filled / Elevated / Outlined varianты вместо одного card
- **Buttons** — Filled / Tonal / Outlined / Text / Elevated (5 типов вместо 3 в M2)

Подробно: [m3.material.io/components](https://m3.material.io/components).

### 3.4 Android-specific, что не покрывает M3

- **Adaptive design** — phone / foldable / tablet / Chromebook. WindowSizeClass: Compact / Medium / Expanded. Material Adaptive Library 2024.
- **Predictive back gesture** (Android 14+) — back swipe показывает превью предыдущего экрана. Дизайнер должен учесть в hierarchy.
- **Themed icons** (Android 13+) — иконки app тонируются под обои

---

## 4. Cross-platform: адаптировать или унифицировать?

Вопрос задают в начале каждого Flutter / React Native проекта.

### 4.1 «Адаптировать под платформу» (Cupertino + Material)

Подход: на iOS использовать iOS-паттерны (tab bar снизу, push back-swipe, sheets), на Android — Material (nav bar M3, predictive back, FAB).

**За:**
- Привычный UX для пользователя
- Меньше когнитивной нагрузки
- App «чувствует себя нативной»

**Против:**
- 2x работа в дизайне
- Дублирование компонентов в коде
- Inconsistency бренда между платформами

**Когда:** consumer-app, B2C, где привычка платформы > бренд (банки, читалки, transport).

### 4.2 «Единая identity» (custom design system)

Подход: один дизайн на обеих платформах. Обычно — нейтральный, не имитирующий ни iOS, ни Material.

**За:**
- Единый бренд
- Меньше дизайн-работы
- Easier для дизайн-системы

**Против:**
- На iOS чувствуется «не родным»
- Нужно переизобретать паттерны (как делать back? как modal?)
- Apple Review может прицепиться (если симулируешь системные элементы плохо)

**Когда:** B2B, brand-driven (Linear, Notion, Airbnb), apps где identity > nativeness.

**Гибрид (наиболее часто):** custom UI components + native navigation patterns. Кнопки/карточки кастомные, но tab bar + back gesture как ожидает OS.

### 4.3 Flutter / React Native nuances

- **Flutter** — две библиотеки: `material` и `cupertino`. `Theme.of(context).platform` для условного выбора. Material 3 — `ThemeData.useMaterial3 = true`.
- **React Native** — нет встроенных адаптивных компонентов (только Platform.OS). Использовать React Native Paper (M3) или React Native iOS-themed UI Kitten.
- **Expo Router** — file-based routing, поддерживает iOS / Android navigation paradigms.
- **Kotlin Multiplatform Mobile (KMM)** — UI native (Compose Multiplatform или SwiftUI), shared business logic. Дизайн делается на каждую платформу отдельно.

---

## 5. Thumb zones и держание устройства (Scott Hurff)

В 2015 Scott Hurff (книга «Designing Products People Love») картировал зоны досягаемости большого пальца на смартфоне.

```
┌─────────────┐
│   HARD      │   ← верх экрана, далеко тянуться
│  HARD HARD  │
│             │
│  OK    OK   │
│             │
│  EASY EASY  │   ← thumb zone, основные actions
│  EASY EASY  │
└─────────────┘
```

С ростом экранов (iPhone Pro Max 6.9", Galaxy S24 Ultra 6.8") верхние 25% экрана — недосягаемы для большого пальца при one-handed use.

**Дизайн-правила:**
- Primary actions — снизу (bottom bar, FAB, sticky button)
- Tab bar внизу не зря: Apple это знала с iPhone 1
- Top nav bar — для secondary (search, profile, settings)
- Pull-to-refresh — top — но активируется gesture pull, не tap
- Sheet с detents — детально в `.medium` детент, чтобы primary action не убегал вверх

**Reachability (iOS):**
- Двойное касание (не нажатие) на home indicator — экран съезжает вниз
- Для дизайнера — не оптимизировать под reachability как костыль; всё равно держать primary actions снизу

---

## 6. Mobile-specific patterns (детально)

### 6.1 Bottom sheet

Универсальный mobile pattern — modal снизу.

- iOS: native sheet с detents (см. §2.2)
- Android: ModalBottomSheet в M3
- Cross-platform: `react-native-bottom-sheet`, Flutter `showModalBottomSheet`

UX:
- Detent `.medium` — preview, основные действия видны
- `.large` — полный контент, scrollable
- Drag indicator — для discoverability swipe gesture
- Tap outside — закрыть (consumer apps); или blocking — для critical confirmations

### 6.2 Pull-to-refresh

Изобрёл Loren Brichter (Tweetie, 2008), Twitter купил, теперь стандарт.

- Top of scroll — потянуть вниз → refresh indicator → отпустить → fetch
- iOS: `.refreshable` в SwiftUI
- Android: SwipeRefreshLayout / PullToRefresh M3
- Не использовать на экранах без часто меняющегося контента (settings — не нужен)

### 6.3 Swipe actions

Левый swipe / правый swipe на ячейке списка — раскрывает actions.

- iOS Mail — leading edge: «Read», trailing edge: «Archive», «Trash»
- Discoverable через small hint (на onboarding) или через UI affordance (стрелка)
- Не делать единственным способом действия — обязательно есть menu / long-press alternative

### 6.4 Long press / context menu

- iOS: context menu с preview (3D Touch / Haptic Touch)
- Android: long-press context menu
- Альтернатива hover на десктопе для secondary actions

### 6.5 Onboarding, permissions, paywalls

Mobile-уникальные flows:
- **Permission priming** — объясни ЗАЧЕМ нужно разрешение ДО system prompt. Apple рекомендует. Если отказали — second prompt уже не покажется.
- **Soft paywall** — показать ценность, потом paywall (Duolingo, Headspace)
- **App Tracking Transparency (iOS 14.5+)** — system prompt для ATT, разработчик может показать pre-prompt
- **Push notification opt-in** — никогда на первом экране; после value moment

---

## 7. iOS 17/18/26 features (что важно дизайнеру)

**iOS 17 (2023):**
- Interactive widgets
- StandBy mode (когда заряжается + landscape)
- Contact Posters
- Live Activities на Lock Screen + Dynamic Island

**iOS 18 (2024):**
- Customizable Home Screen (icons любого положения, tinted)
- Control Center редизайн
- Apple Intelligence (AI-фичи, Writing Tools)

**iOS 26 (2025–2026, текущая версия на 2026-04-20):**
- **Liquid Glass** — новый material для bars, sidebars
- Generative AI везде в OS (summaries, smart reply)
- Enhanced Spatial Audio support
- Дизайнеры обновляют apps под Liquid Glass — Apple даёт 1 год adaptation window
- Подробнее в Apple HIG обновлении (сентябрь 2025): [developer.apple.com/design/human-interface-guidelines/](https://developer.apple.com/design/human-interface-guidelines/)

## 8. Android 14/15 features (что важно дизайнеру)

**Android 14:**
- Predictive back gesture (стабильный, можно полагаться)
- Themed icons (адаптивные)
- Per-app language settings

**Android 15 (2024–2025, текущая на 2026-04-20):**
- Edge-to-edge by default (контент под navigation bar)
- Picture-in-picture improvements
- Enhanced foldable support
- Material 3 Expressive (анонс Google I/O 2024) — больше motion, больше color

---

## 9. Инструменты

| Задача | Инструмент |
|--------|-----------|
| **Figma kits** |
| Apple Design Resources iOS | [developer.apple.com/design/resources](https://developer.apple.com/design/resources/) |
| Material 3 Design Kit | Figma Community (Google official) |
| Mobile patterns reference | [Mobbin](https://mobbin.com) ($25/мес) — лучший источник реальных flows |
| **Прототипирование** |
| Figma Prototype + Smart Animate | базовый |
| ProtoPie | сложные жесты, sensors (accelerometer, audio) |
| Origami Studio (Meta) | очень advanced motion, бесплатный |
| **Симуляторы** |
| Xcode Simulator (macOS only) | iOS test |
| Android Studio Emulator | Android test |
| Device farm (BrowserStack App Live) | реальные девайсы remote |
| **Dynamic Type / a11y** |
| Xcode Accessibility Inspector | iOS |
| Android Accessibility Scanner | Android |
| **Иконки** |
| SF Symbols app | iOS, бесплатный от Apple |
| Material Symbols | [fonts.google.com/icons](https://fonts.google.com/icons) |

---

## 10. Red flags

1. **Hamburger menu в нативе** — ушло из mobile с 2017 (тоже самое "kebab" три точки в основной навигации). Tab bar > drawer для primary navigation.
2. **Кастомный back button вместо системного** — ломает swipe-back gesture, пользователь злится.
3. **Маленькие touch targets** (<44pt iOS / 48dp Android) — Apple Review reject, Google Play warning.
4. **Не адаптировано под Dynamic Type** — текст обрезается на AX3+, app выглядит сломанным.
5. **Не оптимизировано под dark mode** — fixed white background везде.
6. **Modal, который должен быть push** — settings → детали настройки = push, не modal.
7. **Bottom sheet вместо alert для критики** — confirm delete должен быть alert.
8. **Splash screen дольше 2 секунд** — тратишь user attention впустую.
9. **Push notifications opt-in на первом экране** — 90% откажутся, дальше не вернёшь.
10. **Web-view вместо native screens для основного flow** — App Store reject (если только web-view ≠ основная функциональность).
11. **Custom navigation, симулирующая system bars** — Apple Review может счесть confusing.
12. **Не отрисованы edge cases** — длинные имена, RTL (арабский, иврит), tablet/foldable, landscape.

---

## 11. Further reading

- [Apple Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/) — каноничный референс iOS, обновлён под iOS 26
- [Material Design 3 Documentation](https://m3.material.io/) — Google official, components + foundations + theming
- [Material Theme Builder](https://m3.material.io/theme-builder) — генератор tonal palette из seed color
- [Mobbin](https://mobbin.com) — библиотека real-world mobile flows (iOS / Android, 1000+ apps)
- [Designing Mobile Apps — Scott Hurff (free chapters)](https://scotthurff.com) — thumb zones origin
- [Smashing Magazine Mobile UX](https://www.smashingmagazine.com/category/mobile/) — статьи и patterns
- [Apple Design Resources (Figma)](https://developer.apple.com/design/resources/) — official iOS/iPadOS/watchOS/macOS UI kits
- [WWDC24/25 Design sessions](https://developer.apple.com/videos/design) — Liquid Glass, SwiftUI design
- [Android UX Playbook (Material)](https://m3.material.io/blog) — обновления Material You / Expressive
- [Refactoring UI mobile chapter](https://www.refactoringui.com/) — book Wathan/Schoger
- [Luke Wroblewski — Mobile First](https://abookapart.com/products/mobile-first) — A Book Apart, classic
- [Scott Hurff — Designing Products People Love](https://www.amazon.com/Designing-Products-People-Love-Designers/dp/1491923679) — thumb zones полная глава

---

## Cross-references

- [`02_responsive_web.md`](02_responsive_web.md) — mobile web vs native, breakpoints
- [`../04_ui_design/01_typography.md`](../04_ui_design/01_typography.md) — Dynamic Type, type scales
- [`../04_ui_design/02_color_theory.md`](../04_ui_design/02_color_theory.md) — tonal palette, semantic colors
- [`../05_design_systems/02_design_tokens.md`](../05_design_systems/02_design_tokens.md) — tokens для multi-platform
- [`../06_accessibility/01_wcag_principles.md`](../06_accessibility/01_wcag_principles.md) — touch targets, contrast
- [`../07_tools_stack/03_prototyping_tools.md`](../07_tools_stack/03_prototyping_tools.md) — ProtoPie, Origami для mobile

---

## Changelog

- **2026-04-20** — создан как часть roadmap/10_specializations. Структура: HIG (nav, modals, SF Symbols, Dynamic Type), Material 3 (tonal palettes, dynamic color), cross-platform decision, thumb zones, mobile patterns, iOS 26 / Android 15.
