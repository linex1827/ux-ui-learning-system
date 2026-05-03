# 05 — Forms & Inputs: проектирование форм и полей ввода

## TL;DR

Форма — самый частый touchpoint между пользователем и продуктом, и самый недоинвестированный. Базовые правила (Luke Wroblewski, «Web Form Design», 2008): single column, top-aligned labels, required по умолчанию (отмечай optional), minimal fields, inline validation после blur, error messages у поля. Multi-step для длинных форм, autosave для критичных данных. Password UX: show toggle, не блокировать paste, минимум правил (NIST 2017+). Accessibility — обязательна, не опциональна. Антипаттерн: «полицейская» валидация на каждый keystroke с красным выделением до того как пользователь закончил.

---

## 1. Почему формы критичны и почему backend-инстинкт ломает их

Backend-инстинкт: «у меня в БД 15 обязательных полей, формa должна их собрать». UX-подход: **что минимально нужно для создания записи прямо сейчас?** Остальное — позже, инкрементально.

Формы — место максимального дропоффа в любом продукте:
- Signup: 30–60% дроп на форме
- Checkout: **70.22% cart abandonment** (Baymard, агрегат 50 исследований), mobile **80.02%**, desktop **66.41%**. Большая часть — формы.
- KYC / verification: до 80% дроп если плохо спроектировано
- Long forms (insurance, taxes): >50% не закончили

Каждое поле = трение. Каждое лишнее поле = % потерянных пользователей.

**Конкретный масштаб:** Baymard оценивает потенциал улучшения checkout-форм в **35.26% conversion lift** для среднего large-size e-commerce сайта; recoverable revenue в US+EU — **$260 миллиардов/год**. Это самый дорогой UX-долг в индустрии. Топ-причины abandonment по Baymard 2025:

| % abandoners | Причина | Управляемо? |
|---|---|---|
| 48% | Unexpected extra costs (shipping, taxes) at checkout | Да — показать upfront |
| 43% | «Just browsing / not ready» | Нет — baseline |
| 19% | Forced account creation | Да — guest checkout |
| 18% | Long / complicated checkout | Да — short forms, multi-step |
| 17% | Don't trust site with credit card | Да — trust signals |
| 16% | Couldn't see / calculate total cost | Да — running total |

См. [`../02_ux_research/baymard_institute_2026.md`](../02_ux_research/baymard_institute_2026.md) §4.1–4.2 для полной таблицы и benchmark по checkout UX (64%/63%/46% сайтов desktop/mobile/app — mediocre or worse).

```
┌──────────────────────────────────────────────────────────┐
│ ПРИНЦИПЫ ФОРМ В ОДНОЙ КАРТИНКЕ                            │
│                                                            │
│   Спроси МЕНЬШЕ ──→  Спроси ПОНЯТНО ──→  Помоги ИСПРАВИТЬ │
│                                                            │
│   • Optional                  • Clear labels   • Inline    │
│   • Defaults                  • Examples       • Specific  │
│   • Smart fields              • Format hints   • Forgiving │
│   • Progressive               • Logical groups • Recover   │
└──────────────────────────────────────────────────────────┘
```

---

## 2. Канон: правила Luke Wroblewski («Web Form Design»)

Luke Wroblewski — авторитет №1 по формам. Книга 2008 года всё ещё актуальна (и есть новые публикации). Базовые принципы:

1. **Minimize cognitive load** — каждый вопрос требует усилий, минимизируй
2. **Single-column layout** для primary forms (исключения: short related fields в строке)
3. **Top-aligned labels** для большинства случаев (быстрее scan)
4. **Required по умолчанию, отмечай optional** — если 80% required, отмечать «*» — шум
5. **Group related fields** с visual separation
6. **Primary action visually distinct** (одна кнопка submit, secondary — link/text button)
7. **Inline validation** правильно (после blur, не на keystroke)
8. **Error messages constructive** (что не так + как исправить)
9. **Mobile considerations** — input types, keyboards, touch targets
10. **Long forms = multi-step или autosave**

---

## 3. Layout: single column, alignment, spacing

### Single column

**Best practice:** одна колонка для primary form. Глаз пользователя движется сверху вниз без скачков, time-to-completion ниже на 10–15% (CXL, Baymard).

**Исключения для two-column (related fields):**
- First name + Last name
- City + State + Zip (логически связаны)
- CC number + Exp + CVV (visually связан с card)

Эти исключения — короткие fields, логически связаны. Но даже им многие современные DS делают single column.

### Label alignment

| | Top | Left | Right |
|---|---|---|---|
| Speed | Fastest | Slowest | Medium |
| Mobile | ✓ | ✗ (wrap) | ✗ |
| Desktop scan | ✓ | ~ | ✓ |
| Localization (long lang) | ✓ | ✗ | ✗ |
| When | Default | Compact desktop | Form with many short fields, value-aligned |

**Default = top-aligned.** Используй другие только если есть весомая причина.

### Spacing rules

- Между fields: 16–24px (в зависимости от DS)
- Label → input: 4–8px
- Input → helper text: 4px
- Input → error message: 4px (replaces helper при error)
- Group → group separation: 32–48px (visual break)
- Submit button: ниже всех fields с 24+ px gap

---

## 4. Required vs optional

**Правило:** делай **меньше required**. Каждое required = % потерянных пользователей.

Два паттерна маркировки:
- **Mark required (`*`)** — стандарт, если меньшинство fields required
- **Mark optional («Optional»)** — если большинство required

Default for most forms: «*» для required (потому что обычно required = большинство, но это всё ещё дешевле для глаз чем «(optional)» текст).

**Исключения когда «(optional)» лучше:**
- Settings forms (большинство pre-filled, optional)
- Profile completion (поощряем заполнить)
- Payment forms (где «*» создаёт визуальный шум)

**Не используй «обе» отметки** (некоторые помечают required, другие optional). Выбери одну стратегию.

**A11y:** required должен быть и в `<label>`-тексте/aria-required, и визуально, и через aria-required="true" на input.

---

## 5. Logical grouping

Длинные формы группируй по смыслу.

**Группировка типы:**
- **Visual** — whitespace + section heading
- **Fieldset / legend** (HTML semantic, A11y)
- **Multi-step** — каждая группа = отдельный шаг (см. §11)
- **Accordion** — collapsible sections (для admin / settings forms)

**Headings групп:**
- Описывает содержимое (`Personal information`, `Shipping address`, `Payment`)
- Не «Section 1»
- Sentence case или Title case consistent

**Антипаттерн:** monolithic форма из 30 полей без группировки — пользователь сдаётся.

---

## 6. Field types и когда какой

```
┌──────────────────────────────────────────────────────────┐
│ TEXT-BASED                                                 │
│   Single-line text     • Имена, заголовки, короткие данные│
│   Multi-line textarea  • Описания, заметки, отзывы        │
│   Email                • <input type="email">            │
│   Tel                  • <input type="tel">              │
│   Number               • <input type="number"> с шагом   │
│   URL                  • <input type="url">              │
│   Search               • <input type="search">           │
│   Password             • <input type="password">         │
│                                                            │
│ DATE & TIME                                                │
│   Date                 • <input type="date"> + custom    │
│   Time                 • <input type="time">             │
│   Datetime-local       • Combined                        │
│   Month / Week         • Special cases                   │
│                                                            │
│ CHOICE                                                     │
│   Radio (single)       • 2–7 mutually exclusive options  │
│   Checkbox (multiple)  • 0+ опции                        │
│   Toggle / Switch      • Binary on/off с side effect     │
│   Select / Dropdown    • 7+ options, single              │
│   Multi-select         • 7+ options, multiple            │
│   Combobox / autocomp. │ • Search + select               │
│   Segmented control    │ • 2–4 mutually exclusive (mobile)│
│                                                            │
│ NUMERIC SPECIAL                                            │
│   Slider               • Range, approximate              │
│   Stepper (+/-)        • Discrete small numbers          │
│   Rating               • Stars / hearts                  │
│                                                            │
│ FILE                                                       │
│   File upload          • <input type="file"> + DnD       │
│   Multi-file           • multiple attribute              │
│   Image / camera       • <input type="file" capture>     │
│                                                            │
│ COMPOSITE                                                  │
│   Address (multi-field)│ • Street, city, state, zip      │
│   Credit card           • Number, exp, cvv                │
│   Phone with country    • Country picker + number         │
│   Color picker          • <input type="color"> или custom │
└──────────────────────────────────────────────────────────┘
```

### Radio vs Checkbox vs Toggle vs Select

Решение по числу опций и типу выбора:

| Опции | Single | Multiple |
|-------|--------|----------|
| 2 (binary) | Toggle | (use 2 checkboxes только если value независимы) |
| 2–4 | Radio или Segmented | Checkboxes |
| 5–7 | Radio | Checkboxes |
| 8+ | Dropdown / Combobox | Multi-select / Tag input |

**Toggle vs Checkbox:**
- Toggle = applies immediately (settings)
- Checkbox = applies on submit (form)

**Toggle requires explicit visual states** (вкл/выкл четко). Чёрные toggle где «вкл» неясно — антипаттерн.

### Select / Dropdown best practices

- Default option должен быть значимым (не «-- Select --» если можно дефолт)
- For 8+ options — searchable combobox
- Group options (`<optgroup>`) если есть категории
- Никогда select для country/timezone без search — list 200+ items
- Mobile — native select (system picker лучше custom)

---

## 7. Date & time inputs

Самый недоdesигнный input. Native `<input type="date">` сильно вырос с 2020+, на современных браузерах often достаточно.

**Когда native date input:**
- Single date, future or past
- Простой use case
- Mobile (системный picker отличный)

**Когда custom (React Date Picker, react-day-picker):**
- Range (`from – to`)
- Disabled dates (busy days)
- Multi-month view
- Time included
- Timezone control
- Localization control

**UX best practices:**
- Show formatting hint (`YYYY-MM-DD` или `MM/DD/YYYY`)
- Allow type-in (не только picker)
- Default к sensible date (today, tomorrow, last viewed)
- Range: prevent end < start
- Holidays / weekends visually marked если relevant
- Mobile: native picker (better UX чем custom)

**Locale:** `MM/DD/YYYY` (US) vs `DD/MM/YYYY` (EU) vs `YYYY-MM-DD` (ISO) — фундаментальная путаница. Всегда явно показывай формат.

---

## 8. File upload

**Native `<input type="file">`** работает, но visually ugly. Чаще оборачивают в кастомную кнопку.

**Best practices:**
- **Drag-and-drop zone** + click to browse (оба триггера)
- **Visible file list** после upload с remove
- **Progress indicator** для каждого файла
- **Size limits** в helper text заранее
- **Allowed formats** в helper text (`JPG, PNG, PDF, max 10MB`)
- **Preview** для images (thumbnail)
- **Cancel upload** в процессе
- **Error states** — too large / wrong format / network fail
- **Multiple files** — `<input multiple>` или array logic

**A11y:**
- Кнопка с `<input type="file">` доступна с keyboard
- Drag-and-drop fallback для keyboard users
- Announce upload status (live region)
- File list as `<ul>` с remove buttons

**Антипаттерн:** drag-and-drop без альтернативы — keyboard users / a11y fail.

---

## 9. Validation: inline, on-blur, on-submit

```
┌──────────────────────────────────────────────────────────┐
│ КОГДА ВАЛИДИРОВАТЬ                                         │
│                                                            │
│ ON KEYSTROKE  ✗ Раздражает (красным до того как закончил) │
│   Исключение: positive validation (зелёная галочка как     │
│   only-positive feedback) — для password strength, email   │
│   format когда уже валидно                                 │
│                                                            │
│ ON BLUR  ✓ DEFAULT для most fields                        │
│   Пользователь закончил, валидация на этом поле           │
│                                                            │
│ ON SUBMIT  ✓ Final check + cross-field validation         │
│   Server-side errors (email already taken)                │
│                                                            │
│ ON DEPENDENCY  ✓ Когда поле зависит от другого           │
│   (Confirm password при изменении password)                │
└──────────────────────────────────────────────────────────┘
```

**Хорошая validation strategy:**
1. **Не показывай ошибки до взаимодействия** — пустое поле НЕ ошибка пока пользователь не нажал submit
2. **On-blur validate** для каждого field после первого touch
3. **Re-validate on type** только если user уже видит error (исправление)
4. **Positive validation** (зелёная галочка) только когда добавляет ценность (password strength, real-time username availability)
5. **On-submit** — финальная проверка + server-side errors
6. **Focus first error** при submit — пользователь не должен искать
7. **Error message at the field**, не сверху страницы (хотя сверху summary тоже OK)
8. **Не сбрасывай введённые данные** при error — никогда

---

## 10. Error messages

Плохой error: `Invalid input.`
Хороший error: `Email must include @ (e.g., name@company.com).`

**Правила error messages:**
1. **Specific** — что именно не так
2. **Actionable** — как исправить
3. **Plain language** — без jargon
4. **Polite tone** — не «You entered wrong format»
5. **Не «punishment»** — error это нормальная часть UX
6. **Position** — рядом с поле, под input
7. **Color + icon** (не только цвет — color-blind users)
8. **A11y** — `aria-describedby` указывает на error message; `aria-invalid="true"` на input; live region для announcements

**Шаблоны error messages:**

| Тип ошибки | Bad | Good |
|------------|-----|------|
| Required | `Required.` | `Please enter your email address.` |
| Format | `Invalid email.` | `Email must look like name@example.com` |
| Length | `Too short.` | `Password must be at least 8 characters` |
| Server | `Error.` | `Email already in use. Try logging in instead.` |
| Network | `Failed.` | `Couldn't save. Check your connection and try again.` |
| Generic | `Something went wrong.` | `We couldn't process your request. Try again or contact support.` |

См. также «error messages» в [`06_empty_error_loading_states.md`](06_empty_error_loading_states.md).

---

## 11. Multi-step forms / wizards

Когда форма >7–10 fields или logical groups, разбей на steps.

**Зачем:**
- Reduce perceived complexity
- Validate per step (immediate feedback)
- Allow save & resume
- Better mobile UX (один step на экран)
- Track drop-off per step (analytics)

**Когда НЕ multi-step:**
- ≤5 fields — single page лучше
- Когда пользователю нужно видеть всё для context
- Когда steps на самом деле independent (используй tabs)

**Best practices:**
- **Stepper visible** — индикатор прогресса (step 2 of 5)
- **Forward + Back navigation** — back не теряет данные
- **Validate per step** ИЛИ at end (consistent — не оба)
- **Save partial state** — refresh не сбрасывает
- **Save & continue later** для long forms (account creation, KYC)
- **Summary step** в конце для review перед submit
- **Skip optional steps** (с пометкой)
- **Clear path forward** — пользователь видит сколько осталось

См. stepper в [`04_interaction_patterns.md`](04_interaction_patterns.md).

---

## 12. Save / autosave

```
┌──────────────────────────────────────────────────────────┐
│ КОГДА ЧТО                                                  │
│                                                            │
│ EXPLICIT SAVE  (button)                                   │
│   • Forms с валидацией перед submit                        │
│   • Когда result irreversible                             │
│   • Когда «сохранить» = «отправить» (purchase, signup)    │
│                                                            │
│ AUTOSAVE                                                   │
│   • Drafts (long content, blog posts, notes)              │
│   • Settings (apply on toggle)                            │
│   • Continuous edits (Notion, Figma, Google Docs)         │
│   • Form-as-document (long applications)                   │
│                                                            │
│ HYBRID                                                     │
│   • Autosave + explicit publish                           │
│   • Drafts saved automatically, publish — manual           │
└──────────────────────────────────────────────────────────┘
```

**Autosave best practices:**
- **Status indicator** — `Saving... / Saved / Saved 2m ago`
- **Conflict resolution** — что делать если кто-то/что-то ещё изменило
- **Debounce** (typically 1–2 sec после паузы)
- **Network failure** — буферизация локально, retry, не терять
- **Undo** — autosave без undo пугает; добавляй history

**Анти-паттерн:** autosave без visible feedback. Пользователь не уверен сохранилось ли.

---

## 13. Password UX

Пароли — separately from других inputs из-за security UX.

**Современные best practices (NIST SP 800-63B 2017+):**
- **Min 8 characters** (это новый минимум)
- **Не требуй complexity rules** (заглавные/символы) — приводит к weaker паролям
- **Allow ALL characters** (включая spaces)
- **Не требуй frequent change** — только при подозрении breach
- **Show password toggle** (eye icon) — обязательно
- **Allow paste** — никогда не блокируй (пользователи используют password managers)
- **Check against breach databases** (HIBP API)
- **Strength meter** — показывай но не блокируй
- **No security questions** — устарели

**Show/hide toggle:**
- Eye icon переключает masked/visible
- Default — masked
- Не остаётся visible после focus loss (для shared screens)

**Confirm password:**
- Раньше стандарт; сейчас часто опускают (вместе с email verification ловит typo)
- Если есть — match validation on blur второго поля

**Password manager friendly:**
- `<input type="password" autocomplete="new-password">` для signup
- `<input type="password" autocomplete="current-password">` для login
- Username `<input autocomplete="username">` рядом с password

**Антипаттерны:**
- Блокировка paste («security through inconvenience»)
- Требование 16+ символов с символами/цифрами/заглавными
- Истечение через 30 дней
- Hidden password без toggle
- «Type password» twice без show toggle на обоих

---

## 14. Mobile-specific: input types и keyboards

HTML5 input types меняют клавиатуру на mobile — **используй обязательно**.

| `type` | Mobile keyboard |
|--------|-----------------|
| `text` | Default QWERTY |
| `email` | QWERTY + `@` и `.` |
| `tel` | Numpad с символами |
| `number` | Numpad без символов |
| `url` | QWERTY + `/` и `.com` |
| `search` | QWERTY + `Search` action |
| `password` | QWERTY с marked digits |

**Дополнительные attributes:**
- `inputmode="numeric"` — numpad без `<input type=number>`-побочек
- `inputmode="decimal"` — numpad с точкой
- `pattern="[0-9]{4}"` — validation hint
- `autocomplete="..."` — autofill hints
- `autocorrect="off"` для passwords / usernames
- `autocapitalize="none"` для emails
- `spellcheck="false"` для passwords / codes

**Touch targets:**
- Min 44×44pt (HIG) или 48×48dp (Material)
- Spacing между fields: 16+px на mobile
- Submit button — full-width часто, легче tap

**Предотвращение zoom on focus** (iOS):
- Input font-size ≥16px (меньше — iOS zooms)

---

## 15. Smart defaults и autocomplete

**Pre-fill когда возможно:**
- Geolocation → country, city
- Timezone → timezone select
- IP → language preference
- OAuth → name, email, avatar
- Address autocomplete (Google Places)
- Card scanner (camera input для CC)

**HTML autocomplete attribute:**
- `autocomplete="name"`, `email`, `tel`, `street-address`, `postal-code`, `cc-number`, `cc-exp`, `cc-csc`
- Полный список: WHATWG spec
- Браузер заполняет из saved profile / password manager

**Не блокируй autocomplete** «для security» — наоборот: password managers + autofill make passwords stronger.

---

## 16. Inline help: helper text, hints, examples

**Helper text** — короткое objesnяющее под input.

**Когда:**
- Format не очевиден (`+1 (555) 123-4567`)
- Constraints (`8+ characters, 1 number`)
- Why we ask (`Used for delivery confirmation`)
- Privacy (`Never shared with third parties`)

**Где:**
- Под input (most common)
- В placeholder (если совсем коротко) — но не дублирует label!
- Tooltip (`?` icon) для optional explanation

**Не дублируй label в placeholder.** `Email` в label + `Email` в placeholder = шум. Placeholder для example (`name@company.com`).

**Length:** ≤80 chars, single line ideally.

---

## 17. Accessibility forms

Формы — основная territory a11y. Чек-лист:

- **Каждый input имеет `<label for="">`** или wrapped `<label>`
- **Required:** `aria-required="true"` + visible `*`
- **Error:** `aria-invalid="true"` + `aria-describedby="error-id"`
- **Helper:** `aria-describedby` указывает на helper text
- **Fieldset + legend** для radio groups + checkbox groups
- **Tab order** logical (top→bottom, left→right)
- **Focus visible** (2px outline или underline)
- **Color is not only signal** (error = red + icon + text)
- **Live region** для async errors (`aria-live="polite"`)
- **Submit button** has clear text (не «Click here»)
- **Loading state** announced (live region)
- **Контраст** WCAG 2.1 AA: text 4.5:1, large text 3:1, UI elements 3:1
- **Touch target** 44×44 min
- **Zoom 200%** работает (no horizontal scroll, нет cut-off)

См. [`../06_accessibility/`](../06_accessibility/) deep dive.

---

## 18. Form analytics: что трекать

Без данных не оптимизируешь.

**Трекай для каждой формы:**
- View → start (started filling)
- Per-field interactions (focus, blur, error, fix)
- Step transitions (для multi-step)
- Submit attempts (success / error)
- Submit success
- Time per field, total time
- Drop-off step / field
- Error frequency per field
- Re-tries после error

**Tools:**
- Mixpanel / Amplitude — events
- Hotjar / FullStory — session replay (видно как человек заполняет)
- PostHog — combo
- Form analytics tools (Zuko Analytics, Hotjar Forms)

**Insight examples:**
- Field X имеет 30% error rate → переформулировать label / helper
- Step 3 теряет 50% — слишком сложный, разбить
- 80% не start форму → CTA/landing проблема, не форма
- Field rarely filled (если optional) → возможно убрать

---

## 19. Checkout-specific findings (Baymard 2025 benchmark)

Checkout — самый исследованный UX-vertical. Baymard опубликовали non-compliance rates по конкретным антипаттернам — **процент leading сайтов, у которых проблема есть**:

| Антипаттерн | % сайтов с проблемой |
|---|---|
| Generic validation error messages («Invalid input») | **94%** |
| Poor quantity selector design (small targets, no clear +/-) | **97%** |
| Missing cutoff time countdowns («order in 2h to ship today») | 83% |
| Complex password requirements (forced complexity) | 65% |
| Guest checkout not prominent | 62% |
| Unmarked required/optional fields | 61% |
| Limited fulfillment options shown | 52% |
| No explanation для phone number requirement | 49% |
| Delivery speed vs date confusion | 48% |
| Wrong interface types для optional inputs | 32% |

**Критичные insights для форм:**

- **70% пользователей reluctant to provide phone number** без explanation. Добавь «Used for delivery confirmation only» helper text — privacy concerns у «vast majority» снимаются.
- **32% пользователей** не заполняют required fields, если **только optional помечены**. → если меньшинство required, всё равно помечай required (паттерн «mark optional» опасен в transactional flows).
- **19% abandon из-за forced account creation.** Guest checkout сверху + «Create account later» — winning pattern.
- **97% сайтов** провалили quantity selector: <44px targets, кнопки `+`/`-` слишком близко, scroll-wheel меняет value случайно. Default — `<input type=number>` достаточен на mobile (system stepper); на desktop — explicit `+`/`-` с минимум 32×32px и step debounce.

**Standards для checkout-form в travel/housing app:**
1. Single-column layout (Baymard + Luke W consensus)
2. Top-aligned labels (15% быстрее completion vs left-aligned)
3. Inline validation после blur (не on keystroke)
4. Specific error messages с recovery («Email must look like name@example.com», не «Invalid»)
5. Total cost upfront (NOT за «Continue» кнопкой) — **64% пользователей ищут shipping cost на product page**, **24% abandon если не видят total**.
6. Guest checkout prominent (Baymard: 62% сайтов прячут)
7. Phone number с explanation (snimaет 70% privacy concerns)

См. [`../02_ux_research/baymard_institute_2026.md`](../02_ux_research/baymard_institute_2026.md) для полного benchmark и travel-specific guidelines.

---

## 20. Анти-паттерны форм

1. **Неoptional поля по умолчанию optional не отмечены** — пользователь вводит лишнее
2. **Validation на каждый keystroke** до того как пользователь закончил
3. **Generic error messages** («Invalid input»)
4. **Сброс формы после ошибки** — никогда
5. **Capcha на каждом form** — попадает в a11y fail
6. **Полный CC number в URL** при error — security fail
7. **Confirm email + confirm password** оба — overkill
8. **Запрет paste в password** — anti-pattern, ломает password managers
9. **15-step signup** для free trial
10. **«Next» disabled без объяснения** почему disabled
11. **Long select без search** для country / timezone
12. **Custom checkbox/radio** теряющий keyboard support
13. **Mobile форма с `<input type="text">` для phone** — wrong keyboard
14. **Date в free-text вместо picker**
15. **Address как single textarea** — нечем validate, нечем доставлять
16. **Required CAPTCHA после каждого failed attempt** — пользователь не виноват
17. **Auto-advance** между fields (CC number в 4-х inputs) — сбой при backspace
18. **Inline form в modal без unsaved changes warning** — закрыл = потерял
19. **Submit button далеко от последнего поля** на mobile — fingerstretch
20. **Required photo upload** для onboarding — большой барьер

---

## 21. Practical checklist перед релизом формы

- [ ] Single column layout (или есть весомая причина)
- [ ] Top-aligned labels
- [ ] Required fields отмечены consistently
- [ ] Optional fields минимизированы
- [ ] Logical grouping с visual separation
- [ ] Каждое поле имеет правильный HTML5 type + autocomplete
- [ ] Mobile keyboard correct для каждого input
- [ ] Inline validation on blur
- [ ] Error messages specific + actionable
- [ ] Error position у поля + summary опционально
- [ ] Required fields проверены on submit
- [ ] Submit button visually primary
- [ ] Submit disabled во время обработки (с loading state)
- [ ] Success state explicit (toast, redirect, message)
- [ ] Server errors handled gracefully
- [ ] Network errors handled (offline, timeout)
- [ ] Autosave / save partial state для long forms
- [ ] Password fields имеют show toggle
- [ ] Password не блокирует paste
- [ ] Tab order logical
- [ ] Focus visible везде
- [ ] Контраст WCAG AA
- [ ] Screen reader проходит форму end-to-end
- [ ] Touch targets ≥44×44
- [ ] Не zoom on focus mobile (font ≥16px)
- [ ] Analytics events настроены (start/per-field/submit)

---

## 22. Further reading

- **Книга (canon):** Luke Wroblewski — «Web Form Design: Filling in the Blanks» (Rosenfeld Media, 2008) — [https://rosenfeldmedia.com/books/web-form-design/](https://rosenfeldmedia.com/books/web-form-design/)
- **Luke W blog** (формы в Web 2.0+) — [https://www.lukew.com/](https://www.lukew.com/)
- **NN/g:** «Website Forms Usability: Top 10 Recommendations» — [https://www.nngroup.com/articles/web-form-design/](https://www.nngroup.com/articles/web-form-design/)
- **NN/g:** «Form Design Patterns» — [https://www.nngroup.com/articles/form-design-patterns/](https://www.nngroup.com/articles/form-design-patterns/)
- **NN/g:** «Inline Validation in Web Forms» — [https://www.nngroup.com/articles/errors-forms-design-guidelines/](https://www.nngroup.com/articles/errors-forms-design-guidelines/)
- **Smashing:** «Designing Better Form Experiences» — [https://www.smashingmagazine.com/2022/02/designing-better-form-experiences/](https://www.smashingmagazine.com/2022/02/designing-better-form-experiences/)
- **Книга:** Adam Silver — «Form Design Patterns» (Smashing, 2018) — [https://www.smashingmagazine.com/printed-books/form-design-patterns/](https://www.smashingmagazine.com/printed-books/form-design-patterns/)
- **Baymard Institute — Checkout UX (2025 state):** [https://baymard.com/blog/current-state-of-checkout-ux](https://baymard.com/blog/current-state-of-checkout-ux) — full benchmark + non-compliance rates
- **Baymard — 50 Cart Abandonment Statistics:** [https://baymard.com/lists/cart-abandonment-rate](https://baymard.com/lists/cart-abandonment-rate)
- **Baymard — Checkout: Minimize Form Fields:** [https://baymard.com/blog/checkout-flow-average-form-fields](https://baymard.com/blog/checkout-flow-average-form-fields)
- **Baymard Institute (general blog)** — [https://baymard.com/blog](https://baymard.com/blog) — 200+ articles, all free
- **NIST SP 800-63B** (password guidelines) — [https://pages.nist.gov/800-63-3/sp800-63b.html](https://pages.nist.gov/800-63-3/sp800-63b.html)
- **Have I Been Pwned API** — [https://haveibeenpwned.com/API](https://haveibeenpwned.com/API)
- **GOV.UK Design System forms** — государственный canon — [https://design-system.service.gov.uk/patterns/](https://design-system.service.gov.uk/patterns/)
- **MDN: HTML form elements** — [https://developer.mozilla.org/en-US/docs/Learn/Forms](https://developer.mozilla.org/en-US/docs/Learn/Forms)

---

## 23. Cross-references

- [`01_information_architecture.md`](01_information_architecture.md) — где формы живут в IA
- [`02_user_flows.md`](02_user_flows.md) — формы в multi-step flows
- [`03_wireframing_prototyping.md`](03_wireframing_prototyping.md) — prototype форм с validation
- [`04_interaction_patterns.md`](04_interaction_patterns.md) — stepper, modal, popovers как обёртки форм
- [`06_empty_error_loading_states.md`](06_empty_error_loading_states.md) — error states deeper
- [`07_onboarding_user_success.md`](07_onboarding_user_success.md) — signup form — частный случай
- [`../06_accessibility/`](../06_accessibility/) — WCAG, ARIA для форм
- [`../06_accessibility/keyboard_screenreader_aria.md`](../06_accessibility/keyboard_screenreader_aria.md) — keyboard + ARIA глубже
- [`../12_specializations_and_components/saas_b2b.md`](../12_specializations_and_components/saas_b2b.md) — длинные admin forms
- [`../02_ux_research/baymard_institute_2026.md`](../02_ux_research/baymard_institute_2026.md) — Baymard checkout/form benchmark deep-dive (788 guidelines, 64%/63%/46% mediocre)

---

## Changelog

- **2026-04-20** — создан как часть roadmap. Структура: канон Luke W, single column + label alignment, required vs optional, grouping, типы полей (text/date/choice/file/composite), validation strategy (keystroke/blur/submit), error messages, multi-step, autosave, password UX (NIST 2017+), mobile input types + keyboards, smart defaults + autocomplete, helper text, a11y, form analytics, антипаттерны, release checklist.
- **2026-05-03** — усилен Baymard-частью: §1 пополнен данными (70.22% cart abandonment, 35.26% conversion lift potential, $260B revenue recoverable), добавлена новая §19 «Checkout-specific findings» с non-compliance rates (94% generic errors, 97% poor quantity selectors, 62% guest checkout not prominent, 70% phone-privacy concerns, 32% missing-required-mark проблема), §22 Further reading дополнен 4 Baymard URL, §23 cross-ref на новый baymard_institute_2026.md research-snapshot.
