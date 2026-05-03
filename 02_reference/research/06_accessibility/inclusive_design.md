# 04 — Inclusive design: за пределами WCAG

## TL;DR

WCAG — про техническое соответствие. **Inclusive design** — про методологию: проектировать для **разнообразия людей и контекстов**, не для «среднего пользователя». Базовая модель — **Microsoft Inclusive Design Toolkit**: permanent / temporary / situational disabilities (одна рука / сломана рука / держишь ребёнка). **Persona spectrum** — расширенная карта потребностей. **Solve for one, extend to many** (curb cut effect): subtitles придумали для глухих, ими пользуются 80% Netflix-юзеров. **Kat Holmes "Mismatch"** — exclusion как design choice. За пределами disability: **low-literacy, non-native speakers, low-bandwidth, старые девайсы, situational impairments, cognitive load, internationalization (RTL, expansion)**. Inclusive ≠ accessibility — это надмножество.

---

## 1. Что такое inclusive design

**Accessibility** — узкая цель: сделать продукт юзабельным для людей с инвалидностью, по технической метрике (WCAG).

**Inclusive design** — методология: целенаправленно вовлекать в design process людей с разнообразным опытом, способностями, культурой, контекстами. Цель — продукт, который **не исключает**.

**Universal design** (родственная концепция) — проектировать «один продукт для всех». Ron Mace, NC State, 1997. 7 принципов (equitable, flexible, simple, perceptible, tolerance for error, low effort, size for approach). Часто критикуется как утопия (нельзя угодить всем одним решением); inclusive design признаёт **множество решений** для разных контекстов.

**Equity-centered design** — следующий шаг: не только включить, но и **исправить исторический дисбаланс**. Учитывает race, class, gender, geography. Sasha Costanza-Chock «Design Justice» (MIT, 2020).

```
Universal Design       → один дизайн для максимума людей
Inclusive Design       → много дизайнов под разные контексты
Equity-Centered Design → исправляет системные перекосы власти
Accessibility (WCAG)   → технический минимум (AA = baseline)
```

Дизайнер на middle+ обязан понимать: WCAG — это пол, не потолок.

---

## 2. Microsoft Inclusive Design Toolkit

Опубликован 2016 ([inclusive.microsoft.design](https://inclusive.microsoft.design/)). Авторы: Kat Holmes, August de los Reyes и др. Сейчас — основа индустриальной practice.

### 2.1 Три принципа

1. **Recognize exclusion.** Exclusion — design choice, осознанная или нет. Каждое решение кого-то исключает. Цель — увидеть это.
2. **Solve for one, extend to many.** Решая для крайнего случая, выигрываешь широкую аудиторию (curb cut effect, см. ниже).
3. **Learn from diversity.** Эксперты по barrier-experience — лучшие учителя. Включай людей с разным опытом в команду и в research.

### 2.2 Persona spectrum

Каждое ограничение — спектр, не бинарность.

| Permanent | Temporary | Situational |
|--|--|--|
| Одна рука (after amputation) | Сломанная рука (cast 6 weeks) | Держит ребёнка / несёт сумки |
| Глухота | Ушная инфекция | В шумном баре / опен-офисе |
| Слепота | Катаракта (до операции) | За рулём / на ярком солнце |
| Когнитивные нарушения | Сотрясение мозга | Усталость, недосып, стресс |
| Speech impairment | Ларингит | На совещании, не можешь говорить |

**Вывод.** Если посчитать: «как часто я в одной из этих ситуаций?» — ответ «всегда». Inclusive design = design for normal life.

### 2.3 Toolkit практики

- **Activity cards** — короткие упражнения для команд: «как воспримет этот flow человек, проходящий через grief?»
- **Inclusive personas** — расширение классических personas с учётом mismatch.
- **Co-creation sessions** — research с участниками, имеющими разнообразный опыт, не только interview.

---

## 3. Curb cut effect

Curb cut — опущенный край тротуара на пешеходном переходе. Изначально для wheelchair users (1970-е, Berkeley, Ed Roberts). Сегодня используют:
- Родители с колясками
- Люди с тяжёлыми чемоданами
- Курьеры с тележками
- Скейтбордисты, велосипедисты
- Люди с травмой колена

**Идея.** Решая для крайнего случая, ты часто решаешь для огромной общей аудитории.

### Цифровые curb cuts

| Решение для | Использует широкая аудитория |
|--|--|
| Closed captions для глухих | 80% Netflix juzerov смотрит with subtitles ([Stagetext 2021](https://www.stagetext.org/news-and-blog/blog/it-s-not-just-deaf-people-who-use-subtitles/)) |
| Voice control для motor impairment | Hands-free на кухне, в машине |
| High-contrast mode для low vision | На ярком солнце экран |
| Speech-to-text для deaf/HoH | Транскрипция совещаний для всех |
| Auto-fill для motor impairment | Все, кто ненавидит формы |
| Dark mode для photophobia | Все, кто работает ночью |
| Screen reader-friendly markup | Лучше SEO, лучше парсится Claude/GPT |
| Simple language для low-literacy | Все, особенно в стрессовой ситуации (банки, медицина, гос-услуги) |
| Larger touch targets для motor | Mobile-юзеры в трясущемся транспорте |

**Maxim:** «Accessibility is the gateway to good design.» — почти каждое a11y-улучшение улучшает UX для всех.

---

## 4. «Mismatch» (Kat Holmes, 2018)

Книга — манифест inclusive design. Ключевые идеи:

1. **Disability is mismatch.** Inability — характеристика взаимодействия environment ↔ человек, не самого человека. Не «человек слепой», а «среда не работает в отсутствии зрения».
2. **Designers create exclusion**, осознанно или нет. Каждый «default user» — это выбор, кого включить и кого нет.
3. **Excluded experts.** Люди, которые годами обходят твои barriers — лучшие источники инсайтов. Не «помоги им», а «учись у них».
4. **From bias toward designers like ourselves.** Команды строят для людей, похожих на себя. Diverse teams → inclusive products.
5. **Inclusive is not edge case. It's the use case.**

Practical: cycling каждые 6 месяцев — recruit research participants, которые НЕ похожи на текущую userbase. Раскопки exclusion обычно дают неожиданные usage patterns.

---

## 5. За пределами disability — другие оси exclusion

WCAG в основном про disability. Inclusive design расширяется:

### 5.1 Low-literacy и cognitive accessibility

- ~14% adult US населения имеет below-basic literacy (NAAL).
- В мире 750+ млн взрослых неграмотны (UNESCO).
- Cognitive disabilities (dyslexia, ADHD, autism, intellectual disability) — ~10% населения.

Принципы:
- **Plain language.** Reading age 12-14 (US 6th-8th grade). Tools: Hemingway, [hemingwayapp.com](https://hemingwayapp.com/).
- **Short sentences.** ≤ 20 words.
- **Active voice.** «Click Submit» лучше «Submit can be clicked».
- **Bullet lists** вместо paragraph dumps.
- **Predictable patterns.** То же действие — тот же UI, везде. Cognitive overload минимизируется.
- **Progressive disclosure.** Не показывать всё сразу.
- **Avoid idioms / metaphors.** «Throw the baby out with the bathwater» — barrier для non-native + cognitive.
- **Concrete examples** вместо abstractions.
- **Visuals дублируют текст** для тех, кто легче воспринимает картинки.
- **Reading level indicators** в content production — Flesch-Kincaid, SMOG.
- **Avoid time pressure.** Timeouts с warning + extension option (WCAG 2.2.1).

См. [Cognitive Accessibility Guidance (W3C)](https://www.w3.org/TR/coga-usable/).

### 5.2 Non-native speakers (i18n)

Доля английского как L2 — миллиарды.

Принципы:
- **Plain English** = легче переводится и легче понимается L2.
- **Avoid colloquialisms / regional idioms.**
- **Allow text expansion.** Немецкий +35%, русский +30%, finnish +60% относительно английского. UI должен это переживать без overflow.
- **Не использовать flag для language picker** (флаг = страна, не язык: испанский в Spain или Mexico?).
- **Date/time/number/currency formats** — locale-specific. `en-US: 04/20/2026`, `de-DE: 20.04.2026`, `ja-JP: 2026年4月20日`.
- **Currency** — символ или ISO code? Право-/лево-сторонне? `$1,000.50` vs `1.000,50 €` vs `1 000,50 ₽`.
- **Pluralization rules** разные. Русский: 1, 2-4, 5+ (3 формы). Arabic: 6 forms. ICU MessageFormat.

### 5.3 Internationalization — RTL и beyond

**RTL (Right-to-Left)** языки: arabic, hebrew, persian, urdu — 700+ млн носителей.

Что меняется в дизайне:
- **Layout mirroring**: navigation справа налево, иконки направления (back, forward, next, prev) — зеркалятся.
- **НЕ зеркалятся**: цифры, время, иконки часов, логотипы (контекст-зависимо), картинки людей/природы/еды.
- **Text alignment**: right (default for RTL).
- **Bi-directional** в одной строке: arabic + english в одном предложении — браузер обрабатывает via `dir="auto"`, но дизайнер должен тестировать.
- **Logical CSS properties**: `margin-inline-start` вместо `margin-left` — автоматически адаптируется. С 2023+ поддержка везде.
- **Иконки**: «Reply» (стрелка влево) → mirror; «Settings» (gear) → не mirror. Гайд: [Material RTL guide](https://m2.material.io/design/usability/bidirectionality.html).

**CJK** (Chinese, Japanese, Korean):
- Vertical writing — редко, но в книгах/рекламе бывает.
- Шрифт: huge file size, нужно subsetting / CDN с regional Web Fonts.
- Text density выше (один character = слово или slog).

### 5.4 Low-bandwidth / старые устройства

- Africa, India, rural — 2G/3G ещё реальность.
- Older Android (5-7), низкий RAM (1-2GB), маленький экран.

Принципы:
- **Performance budget**: HTML+CSS+critical JS < 100KB, total < 500KB на initial load.
- **Image optimization**: WebP/AVIF, responsive `srcset`, lazy loading.
- **Font subsetting**: только использованные glyph'ы.
- **Server-side rendering** где возможно (не SPA-only).
- **Progressive enhancement**: базовый experience работает без JS. Advanced — добавляется при наличии.
- **Network-aware loading**: `navigator.connection` — на slow-2G не загружай тяжёлые видео.
- **Offline support** через Service Worker.

Inspiration: [Bruce Lawson: progressive enhancement](https://brucelawson.co.uk/), [Jeremy Keith «Resilient Web Design»](https://resilientwebdesign.com/).

### 5.5 Situational impairments — full list

- **Bright sunlight** — экран не виден; нужны high-contrast, large fonts.
- **Loud environment** — auto-play sound бесполезен, captions критичны.
- **Holding child / груз** — одна рука, нужен thumb-zone дизайн.
- **Driving** — voice + минимум визуальной нагрузки.
- **Distracted (notifications, multitask)** — критическое action не должно быть в потоке других.
- **Tired / sleepy** — увеличенный cognitive load — ошибки. Дизайн error recovery (undo, confirmations).
- **Stressed** (banking emergency, medical app) — plain language, обходить jargon.
- **Slow internet** (поезд, самолёт, basement) — graceful degradation.

### 5.6 Mental health / wellbeing

- **Dark patterns** — намеренное затруднение отписки, fake urgency, confirmshaming. Inclusive design против них. UK Online Safety Act, EU DMA — регулируют.
- **Anxiety-aware design**: предсказуемое поведение, отсутствие сюрпризов, undo, low time pressure.
- **Doom-scroll prevention**: лимиты, batching уведомлений, end-of-feed cards.
- **Body-positive imagery** в health/fitness apps (vs. shame patterns).

См. [Calm Tech — Amber Case](https://calmtech.com/).

### 5.7 Age (старшие пользователи)

- 60+ — растущая doля юзеров.
- Vision: пресбиопия (фокус-near), low contrast sensitivity.
- Motor: tremor, joint stiffness.
- Cognitive: memory decline, learning new patterns тяжелее.

Принципы:
- **Larger fonts по умолчанию** + easy zoom.
- **High-contrast.**
- **Larger targets** (48×48+).
- **Predictable, не «innovative»** UI.
- **Low jargon, plain language.**
- **Onboarding с repetition.**
- **Avoid hidden gestures** (long-press, swipe-actions без visible cue).

Эталоны: [GOV.UK design](https://design-system.service.gov.uk/), [AARP age-inclusive design guide](https://www.aarp.org/research/topics/technology/info-2020/older-adults-technology-trends.html).

---

## 6. Inclusive research practice

### 6.1 Recruit diverse participants

Большинство usability-исследований идёт с «techy young urban participants». Inclusive research:
- Geographic diversity (rural, не только Москва/SF).
- Age range (включай 60+, не только 18-45).
- Disabilities (через специализированные платформы: Fable, AccessWorks, Knowbility).
- Language (test на L2-юзерах, не только native).
- Income / class (предположения о платных подписках, наличии devices).
- Cultural background.

Платформы: [Fable Engage](https://makeitfable.com/), [User Interviews](https://www.userinterviews.com/), [Respondent.io](https://www.respondent.io/), [Prolific](https://www.prolific.co/) (international panel).

### 6.2 Co-design

Не «design for», а «design with». Включать participants в проектирование, не только в тестирование.

Sasha Costanza-Chock «Design Justice» — методология. [designjustice.org](https://designjustice.org/).

### 6.3 Equitable compensation

Pay participants fairly. $50/hour для 1-hour usability — минимум; для disability community — premium ($100+) учитывая extra effort.

---

## 7. Practical: inclusive design в спринте

### 7.1 Inclusive design checklist (пройти перед каждым ship)

- [ ] **Ось vision**: low vision, blindness, color blindness — что меняется?
- [ ] **Ось hearing**: deaf, hard-of-hearing — captions, transcripts?
- [ ] **Ось motor**: one-handed, tremor, no mouse — keyboard-only?
- [ ] **Ось cognitive**: dyslexia, ADHD, autism, low literacy — plain language, predictability?
- [ ] **Ось speech**: no voice option — есть ли альтернативы голосовому input?
- [ ] **Ось language**: non-native speakers — есть ли plain version?
- [ ] **Ось network**: slow connection — graceful degradation?
- [ ] **Ось device**: old phone, small screen — адаптивно?
- [ ] **Ось age**: 60+ — readable, learnable?
- [ ] **Ось situation**: in dark / bright / loud / driving — useful?
- [ ] **Ось culture / RTL**: переводимо, mirrored?

### 7.2 Принципы для product-decisions

1. **Default — самый inclusive вариант.** Высокий контраст, большие targets — opt-out, не opt-in.
2. **Configurable** — пользователь может adjust под свои потребности (text size, motion, theme).
3. **Predictable** — повторяющиеся паттерны для ключевых действий.
4. **Forgiving** — undo везде, confirmation для destructive.
5. **Transparent** — система объясняет, что делает (особенно для cognitive accessibility).

### 7.3 Inclusive design в DS

Дизайн-система должна **enforcement по умолчанию**:
- Token contrast уже валидирован.
- Components уже keyboard accessible.
- Touch targets минимум 44×44 в variants.
- Text expansion протестирован на всех components.
- Motion с `prefers-reduced-motion` уважением.

См. [`../05_design_systems/`](../05_design_systems/).

---

## 8. Internationalization — углубление

### 8.1 Text expansion table

| Язык | Expansion vs English |
|--|--|
| Arabic | 25% |
| French | 15-20% |
| German | 20-35% |
| Italian | 15% |
| Japanese | -50% (короче) |
| Korean | -10% |
| Portuguese | 20% |
| Russian | 20-30% |
| Spanish | 15-25% |
| Chinese | -30 to -40% |
| Finnish | 30-60% |
| Swedish | 25% |

UI-следствия:
- Buttons — `min-width`, не `width: fixed`.
- Cards — flexible высота.
- Tabs / nav-items — overflow с scroll или dropdown.
- Не truncate critical info без tooltip.

### 8.2 Date/time/number

`Intl.DateTimeFormat`, `Intl.NumberFormat`, `Intl.RelativeTimeFormat` — браузерные API. Дизайнер: использовать локаль-агностичные форматы или явно показывать timezone/locale.

### 8.3 Pluralization

ICU MessageFormat:
```
{count, plural,
  one {# item}
  few {# items}
  many {# items}
  other {# items}
}
```

Russian: 1, 2-4 (few), 5-20 (many), 21 (one), 22-24 (few), 25-30 (many) … — нельзя сделать «1 message / X messages».

### 8.4 RTL практики

- В Figma — Mirror plugin или manual flipping.
- В коде — CSS logical properties: `padding-inline-start`, `margin-block-end`.
- Иконки направления — `transform: scaleX(-1)` в RTL контексте.
- Тестировать с реальным RTL-юзером, не только переключив `dir="rtl"`.

### 8.5 Imagery

- Cultural sensitivity: цвета (white = свадьба в West / траур в China), жесты (thumbs up — OK в US, оскорбление в Middle East), modesty norms.
- Diverse representation: не только white/young.
- Avoid stock cliches.

---

## 9. Cognitive accessibility — отдельный слой

W3C COGA Task Force ([w3.org/WAI/cognitive](https://www.w3.org/WAI/cognitive/)) — отдельная working group.

Ключевые рекомендации (Cognitive Accessibility Guidance):

1. **Help users understand what content/features are.**
2. **Help users find what they need.**
3. **Use clear and understandable content.**
4. **Help users avoid mistakes and know how to correct them.**
5. **Help users focus.**
6. **Ensure processes don't rely on memory.**
7. **Provide help and support.**
8. **Support adaptation and personalization.**

Examples в практике:
- **Symbols + text** в navigation, не only text.
- **Step indicators** в multi-step flow.
- **Save state** — не теряется при перезагрузке.
- **Undo** для destructive.
- **Confirmation** для critical (но не «confirmshaming»).
- **Time without pressure** — extension on timeout.
- **Avoid distractions** — modal blocks one task at a time.

---

## 10. Inclusive design organizations и ресурсы

- **Microsoft Inclusive Design** ([inclusive.microsoft.design](https://inclusive.microsoft.design/)) — free toolkit.
- **IBM Equal Access Toolkit** ([ibm.com/able](https://www.ibm.com/able/)).
- **Google Material Design — Accessibility** ([m3.material.io/foundations/accessible-design](https://m3.material.io/foundations/accessible-design/overview)).
- **Apple Human Interface Guidelines — Accessibility** ([developer.apple.com/design/human-interface-guidelines/accessibility](https://developer.apple.com/design/human-interface-guidelines/accessibility)).
- **GOV.UK Service Manual** ([gov.uk/service-manual](https://www.gov.uk/service-manual)) — эталон inclusive в гос-услугах.
- **18F Accessibility Guide** ([accessibility.18f.gov](https://accessibility.18f.gov/)) — US gov.
- **Knowbility** ([knowbility.org](https://knowbility.org/)) — training, audits.

---

## 11. Red flags

1. **«Edge case»** — слово, которое выдаёт exclusion. То, что edge для тебя, может быть everyday для миллионов.
2. **Personas только из marketing** — без реальной diverse research. «Молодая мама Лена» = bias.
3. **Шрифт по умолчанию маленький, есть accessibility settings** — большинство не знает о них. Default должен быть inclusive.
4. **Высокий контраст / large text как «accessibility mode»** — обещания «available in settings» = unused в реальности. Лучше — inclusive default + customization.
5. **«Сделаем i18n потом»** — потом не будет. Если изначально hardcoded английский, retrofit очень дорого.
6. **Текст в картинке** — не переводится, не зумится, не читается screen reader.
7. **Plurals хардкодом** — `${count} item${count > 1 ? "s" : ""}` — не работает для русского, не работает для arabic.
8. **Иконка без подписи** — barrier для cognitive, для non-native, для новых юзеров.
9. **Auto-play, animation без off-toggle** — barrier для motion sensitivity.
10. **Skip / cancel button маленький, primary action большой** — dark pattern, не inclusive.
11. **Колориковая палитра без проверки на dichromatic vision** — 8% мужчин colorblind. Использовать [coblis](https://www.color-blindness.com/coblis-color-blindness-simulator/) или Stark.
12. **Timeout без warning** — barrier для cognitive, slow readers, motor impairment.
13. **Voice-only input без альтернативы** — barrier для speech impairment, для контекста (open office, public).
14. **CAPTCHA как single barrier** — visual CAPTCHA = barrier для vision, audio CAPTCHA — для hearing. Use modern (privacy-preserving) или Cloudflare Turnstile с fallback.

---

## 12. Cheat-sheet

```
INCLUSIVE DESIGN MAXIMS
1. Recognize exclusion (it's a choice)
2. Solve for one, extend to many
3. Learn from diversity

PERSONA SPECTRUM
permanent + temporary + situational
для каждой sensory/motor/cognitive ability

КУРБ-CUT EXAMPLES
captions → all
voice → all
high-contrast → all
auto-fill → all
plain language → all

ЗА ПРЕДЕЛАМИ DISABILITY
- low literacy / cognitive
- non-native language
- low bandwidth / old device
- age (60+)
- situational (sun, noise, child)
- mental health
- culture (RTL, imagery)

DEFAULT INCLUSIVE
- 16px+ body
- WCAG AA contrast baseline
- 44×44 touch targets
- predictable patterns
- plain language
- prefers-reduced-motion respect
- text expansion ready
- locale-agnostic dates/numbers
```

---

## 13. Further reading

- [Microsoft Inclusive Design Toolkit](https://inclusive.microsoft.design/) — free PDF + activities.
- [Kat Holmes — «Mismatch» (MIT Press, 2018)](https://mitpress.mit.edu/9780262539487/mismatch/).
- [Sasha Costanza-Chock — «Design Justice» (MIT Press, 2020)](https://designjustice.mitpress.mit.edu/) — free online.
- [GOV.UK Service Standard](https://www.gov.uk/service-manual/service-standard) — пример inclusive в практике.
- [W3C Cognitive Accessibility Guidance](https://www.w3.org/TR/coga-usable/).
- [Material RTL Guide](https://m2.material.io/design/usability/bidirectionality.html).
- [Smashing Magazine: Inclusive Design Principles](https://www.smashingmagazine.com/2018/04/inclusive-design-principles/) — Heydon Pickering и др.
- [Eric Bailey — «Considerations»](https://increment.com/design/inclusive-considerations/) — короткий essay.
- [Inclusive Design 24 (#id24)](https://inclusivedesign24.org/) — annual conference, free recordings.
- [The A11Y Project — beyond WCAG](https://www.a11yproject.com/posts/) — articles на тему.
- [BBC Mobile Accessibility Guidelines](https://www.bbc.co.uk/accessibility/forproducts/guides/mobile/).

---

## Cross-references

- [`01_wcag_principles.md`](01_wcag_principles.md) — технический baseline (AA)
- [`02_contrast_typography_a11y.md`](02_contrast_typography_a11y.md) — типографика и dyslexia
- [`03_keyboard_screenreader_aria.md`](03_keyboard_screenreader_aria.md) — assistive tech
- [`../01_foundation/user_psychology.md`](../01_foundation/user_psychology.md) — cognitive load
- [`../02_ux_research/personas_jtbd.md`](../02_ux_research/personas_jtbd.md) — расширение personas
- [`../12_specializations_and_components/mobile_ios_material.md`](../12_specializations_and_components/mobile_ios_material.md) — situational impairments на mobile
- [`../05_design_systems/theming_versioning.md`](../05_design_systems/theming_versioning.md) — theming для personalization

---

## Changelog

- **2026-04-20** — создан. Microsoft Inclusive Design Toolkit, persona spectrum, curb cut effect, Mismatch (Holmes), за пределами disability (cognitive, i18n, situational, age), inclusive research, чек-лист.
