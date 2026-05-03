# 07 — Platform Guidelines: Apple HIG & Material Design 3

## TL;DR

Две главные platform-specific design guidelines в индустрии: **Apple Human Interface Guidelines** ([developer.apple.com/design/human-interface-guidelines](https://developer.apple.com/design/human-interface-guidelines)) и **Material Design 3** ([m3.material.io](https://m3.material.io)). Каждая — 300+ страниц глубоко, обновляются раз в 1-2 года при платформенных релизах. **Apple HIG** строже: правила обязательные при App Store review (icon size, navigation patterns, gestures). **Material 3** мягче: guidelines + open-source kit, но Google enforce'ит на Play Store слабее. Apple обновил HIG для iOS 26 / iPadOS 26 / macOS Tahoe 26 / visionOS 26 / watchOS 26 / tvOS 26 (sept 2025) с **Liquid Glass** material — translucency + depth + dynamic hierarchy. Material 3 Expressive (2025) — новые motion + shape tokens + enhanced theming. Backend-dev'у читать: 60% Foundations, 30% Components, 10% Patterns.

---

## 1. Зачем читать platform guidelines

**Реальность apr 2026.**
- 6.5B smartphone users worldwide. iOS ~28%, Android ~71%
- Apple App Store review rejects ~30% submissions, частые reasons: HIG violations
- Google Play soft-enforces Material guidelines, но top-rated apps (Gmail, Maps, Chrome) — все Material-pure

**Что guidelines дают middle/senior:**
1. **Vocabulary** для discussions — "navigation rail vs bottom navigation", "modal sheet vs full-screen modal"
2. **Default decisions** — не reinvent button shapes, focus state on iOS, ripple на Android
3. **Accessibility built-in** — system components inherit Dynamic Type, VoiceOver/TalkBack, контрасты
4. **Cross-platform consistency** — твой iOS app не должен feel «Android-ported», и vice versa
5. **Performance + battery** — system-rendered components оптимизированы platform-vendors

**Backend-параллель:** platform guidelines ≈ HTTP RFC + framework conventions (Rails «convention over configuration»). Можно нарушать, но дороже maintain'ить.

---

## 2. Apple Human Interface Guidelines — структура

URL: [developer.apple.com/design/human-interface-guidelines](https://developer.apple.com/design/human-interface-guidelines)

### Topology
6 топ-level разделов в navigation:

| Раздел | Что внутри | Pages (approx) |
|--------|-----------|----------------|
| **Foundations** | Color, Typography, Layout, Materials, Motion, Icons, Accessibility | ~25 |
| **Patterns** | Navigation, Onboarding, Data entry, Modal presentation, Settings, Privacy, Search | ~20 |
| **Components** | Buttons, Lists, Modal sheets, Pickers, Sliders, Tab bars, Toolbars, etc. | ~50+ |
| **Inputs** | Touch, Keyboard, Mouse, Pencil, Game controllers, Voice (Siri), Eye tracking (visionOS) | ~10 |
| **Technologies** | iCloud, App Clips, ARKit, CarPlay, HealthKit, HomeKit, Maps, Game Center, etc. | ~30 |
| **Platforms** | iOS / iPadOS / macOS / watchOS / tvOS / visionOS — platform-specific guidance | 6 platforms |

**Total:** ~300 pages (each ~1-3 screens of content). Read time end-to-end: 20-25 hours.

### Что обязательно vs guideline

**Обязательно (App Store rejects without):**
- App icon dimensions, format, no transparency
- Navigation paradigms — UITabBar / UINavigationController на iOS
- System gestures (swipe back, pull-to-refresh) не overriding
- Privacy disclosures (камера/микрофон/контакты)
- Accessibility minimums (Dynamic Type support, VoiceOver labels)

**Guideline (recommended, но не block):**
- Visual style preferences (sharp corners vs rounded)
- Custom colors vs system colors
- Animation timing (есть рекомендации, не enforced)
- Specific font choices (но system font preferred)

### iOS 26 / Liquid Glass (sept 2025+)

Apple's biggest visual redesign with iOS 7 (2013). Key principles:

1. **Hierarchy** — dynamic, не fixed. UI prioritises/hides/simplifies based on context.
2. **Content-Aware Design** — interface adapts к content + user context.
3. **Material и Motion** — Liquid Glass material: translucency, refraction, depth, motion responsiveness. Adapts к light + interaction.

**Practical implications:**
- New `glassMaterial()` + `glassEffect()` SwiftUI APIs
- Sheets и popovers re-designed with floating glass appearance
- App icons теперь 3D-ish (отражения, depth)
- Liquid Glass работает на iOS 26, iPadOS 26, macOS Tahoe 26, visionOS 26, watchOS 26, tvOS 26

**URL:** [developer.apple.com/documentation/TechnologyOverviews/liquid-glass](https://developer.apple.com/documentation/TechnologyOverviews/liquid-glass)

**Adoption gap:** к apr 2026 ~50% top-100 apps adopted, остальные — старый стиль. Не FOMO — adopt при следующем major release.

### Reading order для middle-level (10-12 hours)

1. **Foundations / Designing for iOS** — 1 час, baseline platform principles
2. **Foundations / Layout** — Auto Layout, safe areas, dynamic type — 1 час
3. **Foundations / Typography** — SF Pro, type scale — 30 мин
4. **Foundations / Color** — system colors, accessibility — 30 мин
5. **Foundations / Materials** — vibrancy, blur, glass effects — 1 час (включая Liquid Glass)
6. **Patterns / Navigation** — все 4 patterns (tab, hierarchical, flat, content-driven) — 1 час
7. **Patterns / Modal Presentation** — sheets, popovers, alerts — 30 мин
8. **Components / Buttons** — все типы, contexts — 30 мин
9. **Components / Lists, Tab Bars, Toolbars** — 1 час
10. **Inputs / Touch + Keyboard** — gesture conventions — 30 мин
11. **Platforms / iOS** — platform-specific deep-dive — 1.5 час
12. **What's new** ([developer.apple.com/design/whats-new](https://developer.apple.com/design/whats-new)) — current release — 30 мин

---

## 3. Material Design 3 — структура

URL: [m3.material.io](https://m3.material.io)

### Topology
3 топ-level раздела:

| Раздел | Что внутри | Pages (approx) |
|--------|-----------|----------------|
| **Foundations** | Accessibility, Adaptive design, Color, Customization, Designing, Interaction, Layout, Motion, Shape, Typography, Elevation | ~50 |
| **Components** | 30+ components: Buttons, Cards, Chips, Dialogs, FABs, Navigation (drawer, rail, bar), Bottom sheets, Snackbars, Date/Time pickers, Lists, Menus, Search, Switches, Sliders, Text fields, Tabs, Tooltips, Progress indicators | ~30 |
| **Styles** (Get started) | Color schemes, Typography scale, Shape scale, Motion easings — token-based | ~10 |

**Total:** ~90 pages. Read time end-to-end: 12-15 hours.

### Material 3 Expressive (2025+)

Major update to M3 baseline. Key changes:
- **30+ new components** including enhanced FAB variations, segmented buttons, badge improvements
- **Expanded motion system** — physics-based easings, container transforms
- **New shape scale** — beyond rounded rectangles, organic shapes
- **Dynamic Color v2** — better adaptive theming from wallpapers/content
- **Adaptive layout patterns** — responsive across phone/foldable/tablet

**URL:** [supercharge.design/blog/material-3-expressive](https://supercharge.design/blog/material-3-expressive) — community summary

### Что обязательно vs guideline

**Material — мягче чем HIG.** Google не rejects Play Store apps за non-Material UI. Но:
- **Material You** integration (Android 12+) ожидается top-tier apps
- **Adaptive components** для foldables становятся mandatory для approved apps
- **Accessibility minimums** — TalkBack support обязательно для public release

**Что recommend без enforce:**
- Specific colors / shapes (вы можете полностью custom theme)
- Animation specifics (есть motion principles, но не enforced)
- Component compositions

### Dynamic Color (флагман M3)

Алгоритмическая цветовая система:
- Source color (wallpaper / content / brand) → tonal palette (5 baseline + 6 hues)
- Auto-generates light + dark scheme adhering to WCAG AA contrast
- Supports user-personalized themes (Android 12+ Material You)

**Practical:** в Figma kit color tokens defined as semantic (`primary`, `on-primary`, `surface`) — менять source color меняет всю scheme. Проще maintain'ить multi-brand apps.

### Reading order для middle-level (8-10 hours)

1. **Get started / Modern UI design** — overview — 30 мин
2. **Foundations / Accessibility** — built-in approach — 1 час
3. **Foundations / Color** — dynamic color system, schemes — 1.5 час
4. **Foundations / Typography** — type scale, Roboto Flex — 30 мин
5. **Foundations / Shape** — shape scale + corner radii — 30 мин
6. **Foundations / Layout** — adaptive layouts — 1 час
7. **Foundations / Motion** — easings, durations — 1 час
8. **Components** — browse all 30+, deep-dive into 8-10 you'll use most (Buttons, Cards, Text fields, Navigation, Dialogs, Snackbars, Chips, Lists) — 2-3 часа
9. **Adaptive design** — phone/tablet/foldable patterns — 1 час

---

## 4. Apple HIG vs Material 3 — comparison

| Dimension | Apple HIG | Material Design 3 |
|-----------|-----------|-------------------|
| **Authority** | High — App Store review enforces | Medium — Play Store soft enforce |
| **Strictness** | Conservative, limited deviation | Flexible, customisation encouraged |
| **Visual identity** | Skeuomorphic→Flat→Glass (Liquid Glass 2025) | Expressive, theme-able, Dynamic Color |
| **Density** | Lower density, more whitespace, premium feel | Adaptive density, info-dense possible |
| **Motion** | Subtle, system-driven | Expressive, physics-based |
| **Cross-platform** | iOS/iPadOS/macOS/watchOS/tvOS/visionOS — unified Liquid Glass | Android + Web + Cross-platform (Compose Multiplatform, Flutter) |
| **Components count** | ~100+ across all platforms | ~30 unified, ~50+ with variants |
| **Customisation** | Theme via system colors, limited | Full token system, free to override |
| **Documentation** | Pristine, marketing-flavoured | Detailed, dev+design balanced |
| **Free figma kit** | Apple Design Resources (official) | Material 3 Design Kit (community-led) |

**Key insight:** на одном продукте чаще всего нужны **both** — iOS app uses HIG, Android app uses Material. Web app — choose-your-own-adventure (см. design systems section).

---

## 5. Mobile-first patterns в обоих guidelines

### Universal mobile patterns

| Pattern | Apple HIG term | Material 3 term | Когда использовать |
|---------|---------------|-----------------|---------------------|
| Bottom navigation | Tab Bar | Navigation Bar | 3-5 top-level destinations, mobile-only |
| Side drawer | Sidebar (iPad/Mac) | Navigation Drawer | 5+ destinations, desktop/tablet |
| Vertical nav | Sidebar / Source list | Navigation Rail | Tablet, persistent secondary navigation |
| Pull to refresh | Pull-down (table view) | SwipeRefreshLayout | List screens, real-time content |
| Modal | Sheet (presentation style) | Modal Bottom Sheet / Full-screen Dialog | Form completion, focused task |
| In-context action | Action sheet | Bottom sheet (action) | Multi-option choice |
| Persistent action | Floating Action Button (rare on iOS) | FAB | Primary action, content-related |

**Note:** iOS rarely uses FAB pattern (anti-pattern in HIG context). Android тоже moves away from heavy FAB usage in M3 Expressive — but still ok.

### Density differences

- **iOS:** baseline 44pt tap target, 17pt body text (SF Pro), 20pt spacing comfortable
- **Material 3:** baseline 48dp tap target, 16sp body text (Roboto Flex), 16dp spacing

При cross-platform design — Flutter/RN — не fight platform conventions. Use platform-specific button/spacing где возможно.

---

## 6. Какие правила обязательны (App Store / Play Store)

### Apple App Store Review Guidelines — design-related

Top design rejection reasons (apr 2026):

1. **Crashes** ≠ design but #1 reject
2. **Confusing or inconsistent UI** — App Store guideline 4.0
3. **Custom navigation overriding system gestures** (swipe back, etc.)
4. **Missing privacy permissions** descriptions
5. **App icon issues** — wrong format, transparency, doesn't match HIG
6. **No iPad support** if iPhone-only без обоснования
7. **Custom keyboard / dialog mimicking system** (deceptive)

**URL:** [developer.apple.com/app-store/review/guidelines](https://developer.apple.com/app-store/review/guidelines)

### Google Play — design-related

Looser. Main design checks:
- Target API level (≥34 в 2026)
- Apps for kids — enhanced design checks (no incentivized ads)
- Material 3 adoption — recommended, not enforced
- Foldable / large screen support — required for "Excellent for Tablets" badge

**URL:** [support.google.com/googleplay/android-developer](https://support.google.com/googleplay/android-developer/answer/9888379)

---

## 7. Cross-platform reality

Frameworks реальной apr 2026:

| Framework | Approach | HIG/Material adherence |
|-----------|----------|------------------------|
| **SwiftUI** | iOS-native | Auto-Liquid Glass on iOS 26 |
| **Jetpack Compose** | Android-native | Auto-Material 3 |
| **React Native** | Cross-platform | Manual (use Native modules) или 3rd party libs |
| **Flutter** | Cross-platform | Material widgets + Cupertino widgets |
| **Compose Multiplatform** | Cross-platform | Material 3 by default, custom on iOS |
| **Tauri / Electron** | Desktop web | No platform conventions, custom |

**Recommendation для middle-level:** на cross-platform не trying to perfect-match each. Choose platform-leaning identity (Material для Android-first, custom для брендированного), но respect tap targets + accessibility.

---

## 8. Practical workflow с guidelines

### Перед building

1. **Identify platform target** — iOS-only / Android-only / both
2. **Bookmark relevant sections** — не все 300 pages, а 20-30 для твоего product surface
3. **Skim "What's new"** — current OS release (iOS 26, Android 16)
4. **Choose component library** — Apple Design Resources (Figma) или Material 3 Design Kit
5. **Document deviations** — где ты отклоняешься от guidelines, why

### Во время design

- Reference HIG/Material для каждого component decision
- Не reinvent: button states, modal flows, navigation patterns
- Note deviations в design system documentation
- Test с system accessibility (Dynamic Type / TalkBack) early

### Перед launch

- HIG checklist (есть community ones, e.g., [hig-checklist.com](https://hig-checklist.com))
- Material checklist + Lighthouse mobile audit
- Run Apple's Reality Check ([accessibility audit tool в Xcode](https://developer.apple.com/accessibility/))

---

## 9. Red flags при чтении / применении

- **«Прочитаю всё за weekend»** — 300 pages, не получится. Read targeted: section при необходимости.
- **«Material 3 на iOS app»** — не делай. Каждая платформа — своя identity. Пользователи замечают (отрицательно).
- **«HIG → web app»** — Apple HIG для native apps. Web — другая модель (mouse + keyboard primary, не touch). Ссылайся для inspiration, не дословно.
- **«Liquid Glass всюду»** — Apple sample apps demonstrate, но в production Liquid Glass = subtle accent, не whole-app aesthetic. Overuse = motion sickness + battery drain.
- **«Dynamic Color = use everywhere»** — для brand-heavy apps (banking, gov) Dynamic Color disrupts identity. Used selectively.
- **«Skip accessibility section»** — это самый важный раздел в обоих. WCAG-equivalent baseline там, и legal в EU/UK.
- **«Игнорирую platform-specific guidelines»** — App Store rejection или low-quality perception. 30% rejection rate = 1 из 3 submissions.

---

## 10. Где найти official Figma kits

### Apple
- [Apple Design Resources](https://developer.apple.com/design/resources/) — official, обновляется к каждому iOS release
- Включает: iOS, iPadOS, macOS, watchOS, tvOS, visionOS templates
- Format: Figma + Sketch + Keynote
- License: only for Apple-platform design

### Material
- [Material 3 Design Kit (Figma Community)](https://www.figma.com/community/file/1035203688168086460/material-3-design-kit) — Google official
- Includes: foundations + 30+ components + variants
- License: Apache 2.0
- Updated при M3 releases (M3 Expressive late 2025)

---

## 11. Further reading

- [Apple Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/) — основной ресурс
- [Material Design 3](https://m3.material.io/) — Google design system
- [Apple Liquid Glass docs](https://developer.apple.com/documentation/TechnologyOverviews/liquid-glass) — iOS 26 material
- [What's new — Apple Design](https://developer.apple.com/design/whats-new/) — current release updates
- [Material 3 Expressive blog](https://material.io/blog/) — Google design blog
- [Apple Design Resources (Figma)](https://developer.apple.com/design/resources/) — official kits
- [Material 3 Design Kit (Figma)](https://www.figma.com/community/file/1035203688168086460/material-3-design-kit)
- [Designing for iOS — book by Smashing Magazine](https://smashingmagazine.com/category/ios/) — practical book
- "Designed for Use" — Lukas Mathis, 2nd ed 2016, ISBN 978-1680501605 — UX principles, both platforms
- Apple WWDC sessions — yearly design talks ([developer.apple.com/videos/design/](https://developer.apple.com/videos/design/))

---

## Cross-references
- `../05_design_systems/` — design tokens, theming — applies к Material customisation
- `../04_ui_design/` — visual hierarchy, typography — base concepts перед guidelines
- `../06_accessibility/` — WCAG, что HIG/Material implement
- `./govuk_service_manual_deep.md` — service-level approach vs platform-level

## Changelog
- 2026-05-03 — создан
