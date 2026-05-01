# 06 — Design principles: CRAP, Rams, Norman, HIG, Material

## TL;DR

Четыре слоя принципов дизайна — знать все четыре. **CRAP** (Contrast/Repetition/Alignment/Proximity) Robin Williams — минимальный tactical набор для любого макета. **Dieter Rams 10** — philosophical компас «хороший дизайн». **Don Norman 6** (visibility, feedback, constraints, mapping, consistency, affordance) — как объекты коммуницируют с человеком. **Platform HIG** (Apple + Material 3) — конкретные правила для нативных платформ. Плюс Steve Krug «Don't make me think» — пользователь не читает, а сканирует и принимает первое понятное решение. Принципы — не догма: знаешь → умеешь нарушать осознанно. Brutalism/neomorphism/glassmorphism — trend-based нарушения, у каждого свой срок годности и своя правильная ниша.

---

## 1. Зачем принципы — теория

Принцип — **эвристика, проверенная миллионами применений**. Он экономит решение: вместо «в этом случае цвет или размер?» ты знаешь «Contrast доминирует, возьми цвет».

Новичок решает каждый макет с нуля. Senior узнаёт паттерн за 5 секунд и применяет принцип. Lead спорит о нарушении принципа обоснованно.

**Четыре слоя:**

```
L4 Philosophy        ← Dieter Rams 10 «хороший дизайн»
L3 Interaction       ← Don Norman 6 «как объект говорит»
L2 Platform / Brand  ← Apple HIG, Material 3
L1 Tactical / Layout ← CRAP (Contrast, Repetition, Alignment, Proximity)
```

Junior владеет L1. Middle добавляет L3. Senior работает на L2/L4. Lead формулирует новые принципы для своей команды.

Backend-аналогия: принципы ≈ design patterns (Singleton, Factory). Применяешь когда подходит, не догма. Антипаттерн — «knows patterns, applies everywhere».

---

## 2. CRAP — Robin Williams

Robin Williams (не актёр) в **«The Non-Designer's Design Book»** (1994, обновлено 2014) сформулировала 4 принципа как минимум для любого дизайнера.

### 2.1 Contrast (Контраст)

**Если два элемента не одинаковы — они должны быть явно разные.**

Не 14 и 15px — а 14 и 20. Не grey и чуть-другой-grey — а grey и black. Не primary и чуть-другой-primary — а primary и ghost.

**Применяется ко всему:**
- Size (12 vs 24).
- Weight (400 vs 700).
- Color (grey 600 vs black).
- Texture (flat vs elevated shadow).
- Shape (rounded vs sharp).

**Пример нарушения:** h1 32 bold, h2 28 bold, h3 26 semi-bold. Вроде hierarchy, но контраст слабый — читается как «все заголовки примерно одинаковые».

**Правильно:** h1 48 bold, h2 28 semi-bold, h3 18 medium. Чёткий контраст на каждом уровне.

### 2.2 Repetition (Повторение)

**Повторяющиеся элементы создают ощущение системности.**

Одинаковые padding в cards. Одинаковая corner-radius везде (4 или 8, не 3/4/5/8 разбросано). Одинаковые weights у headings. Одинаковые иконки size.

**Зачем:** пользователь learns pattern один раз → применяет ко всему UI. Cognitive load drops.

**Пример нарушения:** на странице 3 кнопки, у каждой разный corner radius (2, 4, 6). Визуально «собрано с разных мест».

**Repetition ≠ boredom.** Можно варьировать content внутри consistent pattern. Карточки блога одинаковой structure, но разный content.

### 2.3 Alignment (Выравнивание)

**Ничего не должно быть «on the page» случайно.** Каждый элемент связан с другим через выравнивание.

**Правила:**
- Left-align текст в UI (reading direction).
- Center-align только для hero / CTAs standalone.
- Right-align для чисел в таблицах.
- Avoid center-align для long paragraphs — eye can't find line start.
- All elements on grid — каждая точка на 4/8/16 pixel boundary.

**Пример нарушения:** «почти выровнено» — label 1 начинается на 24px, label 2 на 26px. Визуально кривое, хотя разница 2px.

**Инструмент:** Figma layout grid + Auto Layout gap + key-lines через rulers.

### 2.4 Proximity (Близость)

**Связанные элементы должны быть физически близко, несвязанные — дальше.**

Gestalt proximity principle: элементы близкие по положению воспринимаются как группа.

**Примеры:**
- Label + input — 4–8px gap (связаны).
- Input + helper text — 4px (связаны).
- Between fields — 24px gap (разные группы).
- Section heading + content — 16px.
- Between sections — 48–64px.

**Правило:** gap между группами **≥ 2×** gap внутри группы. Иначе group boundary размывается.

**Применяется к:**
- Form fields.
- Card content (title → body → footer).
- Navigation items.
- Table row content.
- Footer links grouping.

---

## 3. Dieter Rams 10 — философский компас

Dieter Rams — дизайнер Braun (1955–1995). Сформулировал 10 принципов в 1970-х, под влиянием которых выросли Jonathan Ive (Apple) и whole minimalism school.

### Все 10 принципов:

1. **Good design is innovative.**
   Новые технологии открывают новые возможности — хороший дизайн их использует, не повторяет проверенное слепо.

2. **Good design makes a product useful.**
   Удовлетворяет функциональные и психологические потребности. Исключает ненужное.

3. **Good design is aesthetic.**
   Только well-designed объекты красивы — потому что мы взаимодействуем с ними ежедневно, они влияют на наше самочувствие.

4. **Good design makes a product understandable.**
   Product self-explanatory. Говорит сам о себе структурой.

5. **Good design is unobtrusive.**
   Product — tool, not decoration. Design должен быть нейтральным, чтобы пользователь мог self-express.

6. **Good design is honest.**
   Не делает product приличнее/ценнее, чем он есть. Не манипулирует user ожиданиями.

7. **Good design is long-lasting.**
   Избегает trendy. Даже через годы выглядит актуально — в противовес throwaway design.

8. **Good design is thorough down to the last detail.**
   Nothing must be arbitrary or left to chance. Care and accuracy — уважение к пользователю.

9. **Good design is environmentally friendly.**
   Минимизирует pollution, conserves resources, lasts.

10. **Good design is as little design as possible.**
    «Less, but better» — концентрация на essentials. Purity, simplicity.

### Как применять в цифровом дизайне 2026:

| Rams | Digital UX 2026 |
|------|-----------------|
| Innovative | Use latest (container queries, AI copilot в product, не legacy patterns) |
| Useful | Удалите features с <5% adoption — balast |
| Aesthetic | Visual polish, не «just functional» |
| Understandable | No tooltip-only explanations — affordance visible |
| Unobtrusive | Dashboard сам по себе не кричит; user task — primary |
| Honest | No dark patterns (см. [`../01_foundation/04_user_psychology.md`](../01_foundation/04_user_psychology.md)) |
| Long-lasting | Избегай trend-driven (bento grid — красиво, но через 3 года скука) |
| Thorough | Empty / error / loading states продуманы |
| Environmental | Performance = energy: экономия рендеринга, light-weight assets |
| As little design | Один focal point, minimum chrome, confidence в пустоте |

**Reference:** [Vitsoe — Dieter Rams Principles](https://www.vitsoe.com/eu/about/good-design) (официальная компания Rams).

---

## 4. Don Norman 6 — «The Design of Everyday Things»

Don Norman — cognitive scientist, автор книги (1988), переиздана 2013. Работал в Apple как «User Experience Architect» — впервые ввёл термин UX.

### 6 fundamental principles:

### 4.1 Visibility

**What can be done is visible.** Если функция есть, но скрыта — её нет.

**Digital examples:**
- Hidden menus за hover-only — плохо (mobile не имеет hover).
- Kebab menu (⋯) — часто hiding critical actions.
- Drag-and-drop без visible affordance — discovery fail.

**Правильно:** main actions на viewport, secondary — в expanding menu, rare — в «More».

### 4.2 Feedback

**System tells user what happened.**

- Click → button visibly pressed (pseudo-state).
- Submit → loading spinner → success / error.
- Toggle → immediate visual change.
- Drag → visual cue where drop is accepted.

**Принцип:** feedback в 100ms для interaction, 1s для async operation. Дольше — требуется progress indicator.

**Пример нарушения:** form submit без indicator → user нажимает 3 раза → 3 одинаковых orders.

### 4.3 Constraints

**Limit possible actions to prevent errors.**

- Date picker — нельзя выбрать 31 февраля.
- Button disabled когда form invalid.
- File upload constraint — type + size.
- Max length в text field.

**Constraints** лучше чем **error message after the fact**. Предотвращение > восстановление.

### 4.4 Mapping

**Relationship between control и effect intuitive.**

- Slider volume — right = louder (cultural convention).
- Toggle left = off, right = on.
- Arrow key navigation — направление согласуется с направлением.
- Breadcrumb — hierarchical chain отражает структуру.

**Пример нарушения:** в сложной форме «Save» слева от «Cancel» (инверсия). User кликает не то.

### 4.5 Consistency

**Similar elements act similarly.**

- Все primary buttons look and feel same.
- Delete action — везде red confirm modal.
- Search — всегда иконка magnifying glass + placeholder.
- Navigation patterns — same across pages.

**Consistency across:**
- Own product (internal consistency).
- Platform (iOS-user expects iOS patterns).
- Industry (checkout expectations похожие между сайтами).

### 4.6 Affordance

**Visual cue suggests possible action.**

- Button «looks clickable» (shadow, elevation, color).
- Link «looks clickable» (underline, color).
- Draggable — grabber icon (≡), cursor grab.
- Scrollable — partial content visible below fold.

**Strong affordance** — zero ambiguity. **Weak / false affordance** — user tries, fails, frustrated.

**Пример:** 2013–2018 flat design иногда убил affordance — кнопки выглядели как static text. Современный дизайн (Material 3, HIG 2023+) возвращает subtle elevation, state layers — restored affordance.

См. связь с [`../01_foundation/03_laws_of_ux.md`](../01_foundation/03_laws_of_ux.md).

---

## 5. Apple HIG (Human Interface Guidelines)

Apple HIG — living document, обновляется с каждой iOS/macOS/visionOS версией. В 2026: **iOS 19, macOS 16, visionOS 3**. Core philosophies:

### 5.1 Themes

1. **Clarity** — text легко читаем, icons precise, decorations subtle.
2. **Deference** — UI не конкурирует с content. Fluid motion + crisp interface.
3. **Depth** — distinct visual layers, realistic motion, context.

### 5.2 Design principles (HIG 2024+)

- **Aesthetic integrity** — look соответствует function.
- **Consistency** — implement familiar standards.
- **Direct manipulation** — touch/drag feels physical.
- **Feedback** — acknowledgement + result visible.
- **Metaphors** — real-world analogs (switches, sliders).
- **User control** — user инициирует, не system.

### 5.3 Platform-specific

- **iOS:** edge-to-edge, large titles, bottom sheets, gesture-first.
- **iPadOS:** keyboard shortcuts, multi-tasking, sidebar patterns.
- **macOS:** window chrome, toolbar, menu bar — desktop conventions.
- **visionOS:** spatial, gaze + pinch, no hover.
- **watchOS:** glanceable, minimum taps, Digital Crown.

**Когда следовать HIG:**
- Нативное iOS/macOS приложение — always.
- Сross-platform: знать, адаптировать под iOS patterns если есть native iOS.

**Когда отступить:**
- Cross-platform web app — единый UI, не надо копировать iOS styling.
- Brand-heavy — Spotify, Netflix имеют свои UI, не native.

---

## 6. Material 3 (Material You)

Material Design — Google's system, 3-я версия (2021), расширена Material You (dynamic color, device adaptation).

### 6.1 Principles

1. **Personal** — UI адаптируется к user (dynamic color из wallpaper, accessibility preferences).
2. **Adaptive** — responsive across device types и screen sizes.
3. **Expressive** — brand voice через motion, color, shape.

### 6.2 Key concepts

- **Dynamic Color** — UI palette генерируется из wallpaper / brand color (5 neutral + 5 accent tones).
- **Elevation через surface tones**, не shadows (new в Material 3).
- **Large / expressive typography** — переключение от neutral в M2 к характерному в M3.
- **Shapes как brand expression** — rounded corners в разных values tell different feels.
- **Motion — through transitions**, не effects.

### 6.3 When to use Material

- Android native apps (обязательно).
- Google-ecosystem products (Workspace, Cloud Console).
- Cross-platform где Android — primary.

**НЕ используй Material:**
- Web apps с own brand (Material через-чур Google).
- iOS-first — Material выглядит out of place.
- Premium / editorial — Material слишком utilitarian.

**Reference:** [m3.material.io](https://m3.material.io).

---

## 7. Steve Krug — «Don't Make Me Think»

Книга 2000, обновлена 2014. Суть — web usability для не-тех-пользователя.

### Core principles:

1. **Don't make me think.**
   Пользователь не читает — сканирует. Не думает — кликает первое понятное. Задача дизайнера: сделать интуитивно очевидным.

2. **User does not read, scans.**
   F-pattern, Z-pattern. Keywords first, concise copy, bullets > paragraphs.

3. **User satisfices, не optimizes.**
   Берёт first reasonable option, не ищет лучшую. Навигация должна работать с этим.

4. **It doesn't matter how many clicks — as long as each click is mindless.**
   3 easy clicks > 1 confusing click.

5. **Remove half the text, then half of what's left.**
   Слова — шум. Брутально сокращай.

6. **Consistency is more important than cleverness.**
   Сделай ожидаемо, даже если «оригинально» соблазняет.

7. **Usability testing with 3 users > 0.**
   Любая critique лучше voice-of-designer.

### Krug's 3 laws (2nd edition):

1. **Don't make me think.**
2. **It doesn't matter how many times I click as long as each click is a mindless, unambiguous choice.**
3. **Get rid of half the words on each page, then get rid of half of what's left.**

Эти три строчки — 90% всего UX.

---

## 8. Тренды vs. принципы: brutalism, neomorphism, glassmorphism

Тренды — temporary нарушения принципов ради expression. Знать когда применять, когда нет.

### 8.1 Brutalism (Neo-Brutalism)

**Характеристики:**
- System fonts (Times, Arial, Helvetica).
- High contrast — black on white, пугающие цвета (yellow, magenta).
- Минимальное стилизование — raw HTML feel.
- Bold borders (2–4px solid black).
- No shadows, no rounded corners.

**Примеры 2024–2026:** Are.na, Gumroad redesign, Figma internal tools, personal portfolios.

**Нарушает:**
- Aesthetic integrity (в traditional sense — ugly).
- Long-lasting (будет ощущаться как 2024).

**Когда работает:**
- Anti-SaaS statement — «мы не ещё один slick startup».
- Creator platforms (artists, developers).
- Brand хочет edge.

**Когда НЕ:**
- Enterprise (raise doubts).
- Healthcare / fintech (trust fail).
- Consumer apps (accessibility questions).

### 8.2 Neomorphism (Soft UI)

**Характеристики:**
- Subtle inner/outer shadows для elevated feel.
- Monochromatic palette.
- Rounded corners, soft edges.
- No strong contrast.

**Пик:** 2020 (Figma community обсуждала).

**Нарушает:**
- Contrast — elements почти сливаются с background.
- Accessibility — WCAG contrast проваливает.
- Affordance — «button» и «card» выглядят identical.

**Когда работает:**
- Показательно красивые preview (dribbble).
- Единичные decorative elements.

**Когда НЕ:**
- Реальный product UI.
- Практически никогда в 2026 — проиграла accessibility wars.

### 8.3 Glassmorphism

**Характеристики:**
- Frosted glass effect — blur + transparency + light border.
- Rich background visible through element.
- Пастельные colors.

**Пик:** iOS 7 (2013) → macOS Big Sur (2020) → Windows 11 → apps 2021–2024.

**Нарушает:**
- Clarity (text на blurred background — sometimes hard to read).
- Performance (blur — expensive render).

**Когда работает:**
- Overlay panels над image-rich content (music players, photo apps).
- Hero sections с rich background.
- iOS/macOS native — системный стиль.

**Когда НЕ:**
- Dense UI, tables.
- Enterprise (feels consumer-y).
- Low-power devices (performance hit).

### 8.4 Other notable 2024–2026 trends

| Тренд | Когда | Когда нет |
|-------|-------|-----------|
| **Bento grid** (см. [`03_layout_grids_spacing.md`](03_layout_grids_spacing.md)) | Feature pages | Dashboards |
| **Large expressive type** (80–200px) | Editorial, landing | Product UI |
| **Claymorphism 3D illustrations** | Friendly consumer brand | Enterprise, B2B serious |
| **Variable fonts rich usage** | Marketing with motion | Product UI (overkill) |
| **Scroll-triggered animations** | Agency / portfolio sites | Functional apps (distract) |
| **Dark mode as default** | Developer tools, creative software | Reading-heavy apps |
| **AI-integrated UI** (command palettes, inline AI) | Productivity, creative | Critical-path functional (surgery, aircraft) |
| **Duolingo-style mascot UI** | Edu, kids | Enterprise |
| **Kinetic typography** | Landing hero only | Content-heavy |

---

## 9. Minimalism vs. content-richness

Ложная дихотомия — оба могут быть правильными.

### Minimalism (Apple, Linear, Stripe, Vercel)

- Few elements on screen.
- Whitespace dominant (50%+).
- Single typography family.
- Monochrome + 1 accent.

**Когда подходит:**
- Premium brand.
- Focused single-task UX.
- Confidence в product (не нужно объяснять).

**Ловушка:** minimalism через-чур = confusing. «Where do I click?» на Apple.com не случайно — учатся.

### Content-rich (Bloomberg, Amazon, Airline systems)

- Много information density.
- Multiple type sizes, weights.
- Data tables, multiple levels.
- Fast access, power-user focused.

**Когда подходит:**
- Expert users (daily usage).
- Information-dense tasks (trading, analytics).
- Speed > beauty.

**Ловушка:** rich = overwhelming первый раз. Нужен onboarding / progressive disclosure.

**Правило:** выбор определяется **ролью user** + **frequency of use**. Consumer first-time → minimal. Expert daily → rich.

---

## 10. Когда нарушать принципы

Все принципы можно нарушать — осознанно. Критерий: **знаешь ли ты, какой принцип нарушаешь, и имеешь ли ты на это reason**.

**Плохие reasons:**
- «Stakeholder хочет».
- «Конкурент делает».
- «Оригинально».
- «Нет времени соблюдать».

**Хорошие reasons:**
- Brand statement (brutalism на creator platform).
- Specific user research (у target audience иное expectation).
- Trade-off между принципами (contrast vs. elegance — выбран elegance).
- Platform convention (iOS app следует iOS, не Material).

**Senior различается от middle:** middle «знает CRAP, применяет everywhere». Senior «знает 50 принципов, нарушает 3 осознанно».

---

## 11. Гешальт и UX-psychology

Принципы CRAP — частный случай Gestalt principles.

### Gestalt principles (1920s German psychology):

1. **Proximity** — близкие элементы = группа. → CRAP Proximity.
2. **Similarity** — одинаковые элементы = группа.
3. **Continuity** — линии и curves ведут глаз.
4. **Closure** — mind заполняет gaps в incomplete shape.
5. **Figure/Ground** — разделение на object и background.
6. **Common fate** — одинаково двигающиеся = группа (для animations).
7. **Symmetry** — симметричные элементы легче воспринимаются.
8. **Simplicity (Prägnanz)** — mind выбирает simplest interpretation.

**Применения:**
- Proximity → form grouping.
- Similarity → consistent button styles.
- Continuity → arrow indicating flow.
- Closure → icon design (логотип Apple — надкушенное яблоко).
- Figure/Ground → elevation через shadow.

См. deep dive в [`../01_foundation/05_visual_perception_gestalt.md`](../01_foundation/05_visual_perception_gestalt.md).

---

## 12. Psychology heuristics — дополнительные

### Hick's Law

**Время решения ∝ log(choices).** Больше опций → дольше выбор.

**Применение:**
- Menu 15 items → 30s decision. Group в 3 categories по 5 → 10s.
- Simplify CTAs — one primary.
- Progressive disclosure.

### Fitts's Law

**Время клика ∝ distance / target size.**

**Применение:**
- Primary action — большая + близко.
- Edge of screen — infinitely large target (menu bar on macOS top).
- Mobile — action в thumb zone (bottom).

### Miller's Law

**Working memory holds 7±2 items.**

**Применение:**
- Navigation ≤ 7 items.
- Forms — group в sections по 5–7.
- Lists без pagination — after 20 rows overwhelming.

### Jakob's Law

**Users spend most time on other sites.** → Expectations formed там.

**Применение:**
- Checkout patterns follow Amazon / Stripe conventions.
- Settings — gear icon в top-right.
- Navigation — top horizontal или left sidebar.

### Peak-end rule

**Users remember peak emotion + end, not average.**

**Применение:**
- Great onboarding closing + magical first-action.
- Error recovery — превратить frustration в delight.
- Successful completion — celebration moment.

См. подробнее в [`../01_foundation/03_laws_of_ux.md`](../01_foundation/03_laws_of_ux.md).

---

## 13. Как эволюционировал design thinking

### 1950s–60s — Industrial design era
Dieter Rams, Bauhaus legacy. Function-form. Principles rooted в physical products.

### 1980s–90s — Computing era
Norman, Tog (Tognazzini). Applying industrial to digital. First HIG (Mac, 1984).

### 2000s — Web era
Krug, Nielsen. Scanability, usability testing, flat info arch.

### 2010s — Mobile + flat
iOS 7 (2013) — flat design. Material (2014). Apps > sites.

### 2015–2020 — Systems era
Design tokens, Design systems (Airbnb DLS, Salesforce Lightning). Atomic design (Brad Frost).

### 2020–2024 — Post-pandemic humanization
Dark mode everywhere. Accessibility primary concern. Inclusive design.

### 2024–2026 — AI-integrated era
Generative UI (Claude / Figma Make). Command palettes. Inline AI assistants. **Questioning fundamental pattern — что будет UX если agents делают tasks, не users?**

**2026 open questions:**
- UX для agent-first products (Claude Code, Devin).
- Less UI, more conversation.
- Design для AI output (как показать что модель уверена / нет).
- Ethical frameworks для AI в UI (см. [`../08_ai_era/01_ai_augmented_workflow.md`](../08_ai_era/01_ai_augmented_workflow.md) — раздел red flags).

---

## 14. Tools

**Reference:**
- [Laws of UX](https://lawsofux.com) — card deck всех principles + книга Jon Yablonski.
- [Refactoring UI](https://refactoringui.com) — principles applied, практические примеры.
- [Design Principles.club](https://principles.design) — коллекция design principles от разных companies.
- [A Pattern Language (Alexander)](https://patternlanguage.com) — foundational patterns работы.

**Testing принципов:**
- Heuristic evaluation (Nielsen's 10 heuristics).
- Cognitive walkthrough.
- Usability testing with 5 users (Nielsen).

**Figma plugins:**
- `Stark` — accessibility check (tie to Norman's consistency, visibility).
- `Contrast` — WCAG контраст.
- `Able` — multi-purpose a11y.

---

## 15. Сводная таблица: принципы — применение

| Принцип | Author / Source | L | Применение на макете |
|---------|----------------|---|---------------------|
| Contrast | Robin Williams | L1 | Size/weight/color разница между уровнями |
| Repetition | Robin Williams | L1 | Consistent styles для card/buttons/icons |
| Alignment | Robin Williams | L1 | Всё на grid, edges align |
| Proximity | Robin Williams | L1 | Group related, separate unrelated |
| Visibility | Don Norman | L3 | Main actions visible on screen |
| Feedback | Don Norman | L3 | Loading, success, error states |
| Constraints | Don Norman | L3 | Disabled states, input validation |
| Mapping | Don Norman | L3 | Icons + actions intuitive |
| Consistency | Don Norman / Rams | L3/L4 | DS patterns repeated |
| Affordance | Don Norman / Gibson | L3 | Buttons look clickable |
| Don't make me think | Krug | L3 | Scannable, obvious |
| Innovative | Rams | L4 | Use latest tech meaningfully |
| Useful | Rams | L4 | Feature audit, remove dead weight |
| Aesthetic | Rams | L4 | Visual polish, not just functional |
| Understandable | Rams | L4 | Self-explanatory UI |
| Unobtrusive | Rams | L4 | UI serves content, not shows off |
| Honest | Rams | L4 | No dark patterns |
| Long-lasting | Rams | L4 | Avoid extreme trend |
| Thorough | Rams | L4 | Edge states handled |
| Environmentally friendly | Rams | L4 | Performance, green UX |
| As little as possible | Rams | L4 | Minimalism unless context requires |
| Hick's Law | Psychology | L3 | Reduce choices |
| Fitts's Law | Psychology | L3 | Target size + distance |
| Miller's Law | Psychology | L3 | 7±2 items limit |
| Jakob's Law | Psychology | L3 | Familiar patterns |
| Peak-end rule | Psychology | L3 | Memorable moments |

---

## 16. Red flags / частые ошибки

1. **«Минимализм» как оправдание для empty UI** — функция пропала, не дизайн.
2. **Нарушение CRAP без осознания** — «просто так получилось».
3. **Trend-driven redesign каждые 2 года** — нарушает Rams «long-lasting».
4. **Copy HIG на Android app** — cross-platform confusion.
5. **False affordance** (button look like div) — click fails.
6. **Consistency broken в edge cases** — primary button обычно blue, но на «Delete forever» зачем-то тоже blue (должен быть red).
7. **Too many Gestalt violations** — Proximity есть, Similarity сломана: всё в группе, но визуально разнородно.
8. **Dark pattern «honesty» fail** — auto-renewal subscription скрыт.
9. **Brutalism в healthcare** — trust destroyed.
10. **Neomorphism в production UI** — a11y fails, нечитаемо.
11. **Glassmorphism overused** — текст unreadable на blurred backgrounds.
12. **Don Norman's feedback отсутствует** — user нажал, ничего не ясно.
13. **Miller's law violated: nav с 15 items flat** — сгруппируй.
14. **Fitts's law: mobile CTA в top-right corner** — hard to reach.
15. **Inconsistent icon sizes** — Repetition broken.
16. **«Ultra-clean» + функция скрыта в 3 уровнях меню** — Visibility fail.
17. **Не думал про long-lasting** — через 2 года полный redesign.
18. **Как little design as possible превратился в «nothing left»** — overshoot.
19. **Follow Apple HIG на Windows app** — не уместно.
20. **Не может объяснить свой design choice** — принципы не усвоены.

---

## 17. Как применять: practical workflow

1. **На wireframe** — apply CRAP (alignment, proximity, grouping).
2. **На hi-fi** — check Contrast, Repetition.
3. **На прототипе** — Norman 6 (visibility, feedback, constraints, mapping, consistency, affordance).
4. **Heuristic evaluation** — walk through Nielsen 10.
5. **5-sec test** — Krug «don't make me think» passes?
6. **Rams audit** — можно ли убрать 20% элементов без потери meaning?
7. **Trend check** — если что-то trendy, есть ли reason кроме «модно»?
8. **Platform convention** — если native app, match HIG / Material.
9. **Edge states** — Rams «thorough»: empty/loading/error продуманы.
10. **Accessibility pass** — Norman consistency для screen readers, WCAG.

---

## 18. Cheat sheet: «как сделать хорошо» за 10 шагов

1. Один focal point на экран.
2. 3 размера typography max per screen.
3. Всё на 8px grid.
4. One primary CTA, outlined secondary.
5. Consistent icons (один set, один stroke weight).
6. Label на required fields, helper text для неочевидных.
7. Loading / empty / error states для каждого dynamic area.
8. Keyboard nav работает без mouse.
9. Contrast ratio ≥ 4.5:1 для text, ≥ 3:1 для large.
10. Убери последние 20% элементов — не ухудшилось? Оставь так.

---

## 19. Further reading

- [Vitsoe — Dieter Rams' 10 Principles](https://www.vitsoe.com/eu/about/good-design) — оригинал от компании, где работает Rams.
- [The Design of Everyday Things (Don Norman)](https://mitpress.mit.edu/9780262525671/the-design-of-everyday-things/) — bible interaction design.
- [Don't Make Me Think (Steve Krug)](https://sensible.com/dont-make-me-think/) — web usability.
- [The Non-Designer's Design Book (Robin Williams)](https://www.peachpit.com/store/non-designers-design-book-9780133966152) — CRAP origin.
- [Material 3 Principles](https://m3.material.io/foundations/overview/principles) — Google.
- [Apple HIG](https://developer.apple.com/design/human-interface-guidelines) — Apple.
- [Laws of UX (Jon Yablonski)](https://lawsofux.com/book/) — psychology heuristics applied.
- [Refactoring UI (Adam Wathan, Steve Schoger)](https://refactoringui.com) — practical principles в action.
- [A Pattern Language (Christopher Alexander)](https://www.patternlanguage.com) — foundational patterns work, influenced software patterns too.
- [Universal Principles of Design (Lidwell, Holden, Butler)](https://www.rockpt.com/book/universal-principles-of-design/) — 125 principles encyclopedia.

---

## Cross-references

- [`01_typography.md`](01_typography.md) — Contrast + Repetition в type scale.
- [`02_color_theory.md`](02_color_theory.md) — Contrast через color.
- [`03_layout_grids_spacing.md`](03_layout_grids_spacing.md) — Alignment + Proximity через spacing.
- [`04_visual_hierarchy.md`](04_visual_hierarchy.md) — Contrast применённый к иерархии.
- [`05_iconography_imagery.md`](05_iconography_imagery.md) — Repetition в icon consistency.
- [`../01_foundation/03_laws_of_ux.md`](../01_foundation/03_laws_of_ux.md) — psychology heuristics deep dive.
- [`../01_foundation/05_visual_perception_gestalt.md`](../01_foundation/05_visual_perception_gestalt.md) — Gestalt foundations.
- [`../01_foundation/04_user_psychology.md`](../01_foundation/04_user_psychology.md) — dark patterns как нарушения «honest» принципа.
- [`../06_accessibility/01_wcag_principles.md`](../06_accessibility/01_wcag_principles.md) — a11y как продолжение Norman принципов.

---

## Changelog

- **2026-04-20** — создан как часть roadmap. Покрывает CRAP, Rams 10, Norman 6, HIG, Material 3, Krug, trends (brutalism/neomorphism/glassmorphism), минимализм vs richness, когда нарушать.
