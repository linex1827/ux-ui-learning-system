# 03 — Клавиатура, screen readers, ARIA

## TL;DR

После контраста — это второй пласт a11y, на котором ломается большинство интерфейсов. **Клавиатурная навигация**: каждый интерактивный элемент должен достигаться Tab, активироваться Enter/Space, modal — иметь focus trap + Esc. **Visible focus indicator** обязателен (WCAG 2.4.7 AA), с контрастом ≥ 3:1 к фону (2.4.13 AA в WCAG 2.2). **Screen readers**: NVDA (Windows free), JAWS (enterprise), VoiceOver (Apple), TalkBack (Android) — каждый дизайнер обязан хотя бы раз пройти свой продукт через NVDA + VoiceOver. **ARIA**: «no ARIA is better than bad ARIA». Использовать только когда нативного HTML недостаточно. Ключевое: **landmark roles**, **aria-label / aria-labelledby**, **aria-live** регионы, **role + state + property** триада. Источник истины — [W3C ARIA APG](https://www.w3.org/WAI/ARIA/apg/).

---

## 1. Клавиатурная навигация: модель

### 1.1 Базовые клавиши

| Клавиша | Назначение |
|--|--|
| **Tab** | Следующий focusable элемент |
| **Shift+Tab** | Предыдущий focusable |
| **Enter** | Активация link / submit form / activate button |
| **Space** | Активация button / toggle checkbox / scroll page |
| **Esc** | Закрыть modal / popover / cancel |
| **↑ ↓ ← →** | Навигация внутри composite widget (radio group, tabs, menu, listbox, tree, slider) |
| **Home / End** | Первый / последний элемент в группе |
| **Page Up / Down** | Промотать длинный список |
| **F6** | Цикл по landmark-регионам (некоторые AT) |

### 1.2 Что считается focusable

Нативно focusable (без `tabindex`):
- `<a href>` (без href — нет!)
- `<button>`
- `<input>`, `<textarea>`, `<select>`
- `<details>`, `<summary>`
- `<area href>`
- `<audio controls>`, `<video controls>`
- `[contenteditable]`

Управляется `tabindex`:
- `tabindex="0"` — добавить в естественный tab order
- `tabindex="-1"` — focusable программно (не Tab'ом), но receivable focus (например, для скроллинга к ошибке)
- `tabindex="1+"` — **антипаттерн**, ломает естественный порядок. Не использовать никогда.

### 1.3 Tab order — логика

Естественный tab order = **DOM order**. Не визуальный.

**Правило:** визуальный порядок = DOM порядок. Не использовать `flex: row-reverse`, `order:`, `position: absolute` для перестановки visible flow без перестановки DOM.

Если необходимо разойтись — последствие: focus прыгает «случайно». Это провал 2.4.3 (Focus Order, A).

Тест: положи руку с мыши, прожми Tab от первого элемента до последнего. Глаза следят за фокусом. Если прыгает не по логике страницы — порядок сломан.

### 1.4 Skip links

WCAG 2.4.1 (Bypass Blocks, A): нужен механизм пропустить повторяющиеся блоки (header, nav).

Стандартный паттерн:
```html
<a href="#main" class="skip-link">Skip to main content</a>
...
<main id="main" tabindex="-1">
```

CSS: visually hidden, но visible on focus.

Дизайнер: предусмотреть в макете «появляющуюся» кнопку в top-left, которая показывается когда первое нажатие Tab на странице.

### 1.5 Focus trap для modal

Когда открыт modal:
1. Фокус **переезжает в modal** (на первый focusable или на dialog body).
2. Tab **циклически** переходит между focusable внутри modal.
3. Esc закрывает modal.
4. После закрытия фокус **возвращается** на элемент, который открыл modal.

Реализация — focus-trap библиотека (npm) или Headless UI / Radix UI / Reach UI. **Не делать руками** — ошибки в граничных случаях.

Дизайнер обязан в макете проектировать:
- Что вначале фокусится (по умолчанию dialog body или primary action; **не** Cancel — frustrate-эффект).
- Видимый close button (X) с aria-label="Close".
- Поведение по Esc описать в spec.

### 1.6 Focus management — другие случаи

- **Routing (SPA)**: после navigation фокус — на `<main>` или `<h1>`. Иначе AT-юзер «застрял» на старой позиции.
- **Inline edit**: после save фокус возвращается на edit-button. Не «теряется».
- **Form submit**: при ошибке — фокус на первом invalid input + scroll to view.
- **Toast**: если сообщение информационное — НЕ красть фокус (`aria-live="polite"`). Если требует action (undo) — focus туда уместен.
- **Drawer/menu open**: фокус в первый элемент drawer.

### 1.7 Focus indicator

WCAG 2.4.7 (AA): visible focus indicator должен быть.

**Не убирать** `outline:none` без замены. Замена должна быть:
- Видимой (не только курсорный пиксель).
- Контрастной к фону (≥ 3:1, новое 2.4.13 в WCAG 2.2).
- Контрастной к самому элементу (≥ 3:1) — иначе на active state не видно.
- Достаточной площади — обводка ≥ 2px толщиной.

Современный паттерн:
```css
:focus-visible {
  outline: 2px solid var(--color-focus-ring);
  outline-offset: 2px;
  border-radius: inherit;
}
```

`:focus-visible` (вместо `:focus`) — показывает только при keyboard navigation, не при click. Поддержка браузеров с 2022 — везде.

Дизайнер в макете обязан показать **focus state** для каждого интерактива. Если показал только default/hover/active — макет неполный.

---

## 2. Screen readers — что это и как работает

### 2.1 Что такое screen reader

Программа, которая:
1. Читает **accessibility tree** браузера (DOM + ARIA → семантическая структура).
2. Озвучивает текущий элемент: name + role + state + value.
3. Позволяет навигировать по landmark / heading / link / list / table / form через хоткеи.

**Pattern озвучивания**:
> «Кнопка Submit, нажатая» (button submit pressed)
> «Заголовок 1 уровня, Welcome» (heading level 1, Welcome)
> «Поле ввода Email, обязательное, ошибка: введите валидный email» (edit Email required invalid: enter a valid email)

### 2.2 Главные screen readers

| SR | Платформа | Цена | Доля рынка |
|--|--|--|--|
| **NVDA** | Windows | Free, donations ([nvaccess.org](https://www.nvaccess.org/)) | ~40% |
| **JAWS** | Windows | $1095/year, $95 home | ~40% |
| **VoiceOver** | macOS / iOS | Built-in | ~13% (десктоп), ~70%+ (mobile iOS) |
| **TalkBack** | Android | Built-in | основной на Android |
| **Narrator** | Windows | Built-in | ~5% |
| **Orca** | Linux | Open source | малая доля |

Источник: [WebAIM Screen Reader Survey #10 (2023)](https://webaim.org/projects/screenreadersurvey10/).

### 2.3 Минимум для дизайнера

Прогнать свой продукт хотя бы раз через:
1. **NVDA + Firefox** на Windows (или в VM/Parallels).
2. **VoiceOver + Safari** на Mac (`Cmd+F5` включить, `Ctrl+Option+...` команды).

Это покрывает >80% реальных пользователей.

### 2.4 NVDA — базовые команды

- **NVDA modifier key** = Insert или CapsLock (выбирается при установке).
- **NVDA + Space** — toggle browse/focus mode.
- **H / Shift+H** — следующий / предыдущий heading.
- **D** — следующий landmark.
- **K** — следующий link.
- **F** — следующий form field.
- **T** — следующая table.
- **NVDA + N** — главное меню NVDA.
- **NVDA + B** — прочитать всё с текущей позиции.

### 2.5 VoiceOver — базовые команды

- **Cmd+F5** — toggle.
- **VO modifier** = Ctrl+Option (или CapsLock в новых версиях).
- **VO + Right/Left** — следующий/предыдущий элемент.
- **VO + Cmd + H** — heading navigation.
- **VO + U** — Rotor (выбор типа навигации: links, headings, landmarks, form controls).
- **VO + A** — read all.
- **VO + Space** — activate.

iOS VoiceOver: тройной тап Home/Side button (если в Accessibility Shortcut), потом swipe right/left для навигации, double-tap для активации.

### 2.6 Browse mode vs Focus mode (NVDA/JAWS)

- **Browse mode** (по умолчанию на сайтах): курсор виртуальный, можно навигировать по структуре через H/D/K/T. Ввод запрещён.
- **Focus mode**: input principles, нажатия идут в сам input.

NVDA автоматически переключается при попадании в form field. Toggle: NVDA+Space.

VoiceOver не имеет двух режимов так явно — Quick Nav (включается стрелками вместе) даёт похожее.

---

## 3. Семантический HTML — фундамент

**Правило #1 ARIA:** «No ARIA is better than bad ARIA». Сначала использовать семантический HTML; ARIA только когда HTML нечем выразить.

### 3.1 Landmark-элементы (без ARIA)

| HTML | Эквивалент ARIA | Назначение |
|--|--|--|
| `<header>` (top-level) | `role="banner"` | Шапка страницы |
| `<nav>` | `role="navigation"` | Главная или вторичная навигация |
| `<main>` | `role="main"` | Основной контент (только один на странице) |
| `<aside>` | `role="complementary"` | Боковой блок, related |
| `<footer>` (top-level) | `role="contentinfo"` | Подвал |
| `<section>` (с aria-label) | `role="region"` | Тематический регион |
| `<form>` | `role="form"` (с label) | Форма |
| `<search>` (HTML 2024) | `role="search"` | Search-блок |

Screen reader позволяет прыгать между landmark'ами одной клавишей. Без правильной семантики пользователь вынужден слушать всё подряд.

### 3.2 Headings — структура

`<h1>` … `<h6>` создают **outline** документа. Screen reader навигирует по ним (H в NVDA).

- **Один `<h1>`** на страницу (название текущего экрана).
- **Не пропускать уровни** (`<h2>` → сразу `<h4>`).
- **Заголовок ≠ просто крупный текст**. Большой текст без `<h>` для AT не существует.

Тест: переключи в режим heading-навигации, пройди по странице. Получится ли understood outline?

### 3.3 Lists, tables, forms

- **`<ul> <ol> <li>`** — для списков. Screen reader говорит «list of 5 items». Не имитировать списки `<div>`-ами.
- **`<table>` с `<thead>/<th>/<tbody>`** — для табличных данных. `<th scope="col">` или `scope="row"`. Screen reader cвязывает ячейку с заголовком.
- **`<label for="email">`** или `<label><input>...</label>` — обязательно. Placeholder — не label.
- **`<fieldset>` + `<legend>`** — для группы radio / checkbox.
- **`<button type="button">`** для action, `<button type="submit">` для формы. `<a>` — только если href ведёт куда-то (link), иначе — `<button>`.

---

## 4. ARIA: roles, states, properties

ARIA = Accessible Rich Internet Applications, спецификация W3C.

### 4.1 Категории

- **Roles** — что это (`role="dialog"`, `role="tab"`, `role="menuitem"`).
- **States** — текущее состояние (`aria-expanded`, `aria-checked`, `aria-pressed`, `aria-selected`, `aria-busy`, `aria-disabled`).
- **Properties** — характеристики (`aria-label`, `aria-labelledby`, `aria-describedby`, `aria-controls`, `aria-haspopup`, `aria-required`, `aria-invalid`, `aria-live`).

### 4.2 5 правил ARIA (от спецификации)

1. **Don't use ARIA if you can use HTML.** `<button>` лучше `<div role="button" tabindex="0">`.
2. **Don't change native semantics**, кроме как точно необходимо. `<h2 role="button">` — антипаттерн.
3. **Все интерактивные ARIA-элементы должны быть keyboard-accessible.** Если поставил `role="button"` на div — реализуй Enter/Space + tabindex.
4. **Не использовать `role="presentation"` или `aria-hidden="true"`** на focusable элементах. Иначе фокус идёт «в никуда».
5. **Все интерактивные элементы должны иметь accessible name.** Кнопка с иконкой без текста — `aria-label="Close"`.

### 4.3 aria-label vs aria-labelledby vs aria-describedby

```html
<!-- aria-label: ставит invisible текст как имя -->
<button aria-label="Close dialog">×</button>

<!-- aria-labelledby: имя берётся из другого элемента -->
<div role="dialog" aria-labelledby="dlg-title">
  <h2 id="dlg-title">Confirm deletion</h2>
</div>

<!-- aria-describedby: дополнительное описание -->
<input aria-describedby="hint" />
<p id="hint">Must be at least 8 characters</p>
```

Приоритет accessible name:
1. `aria-labelledby` (выше всех)
2. `aria-label`
3. `<label for>` (для form controls)
4. Содержимое (для button, link)
5. `title` (последний шанс)
6. `placeholder` (для input — анти-pattern)

### 4.4 Live regions

Динамика, о которой нужно сообщить AT-юзеру (toast, validation message, search result count).

```html
<div aria-live="polite" aria-atomic="true">
  3 results found
</div>
```

- **`aria-live="polite"`** — объявление в свободный момент (после текущей реплики SR).
- **`aria-live="assertive"`** — прерывает текущее объявление. Использовать только для critical (error during checkout). Иначе раздражает.
- **`aria-atomic="true"`** — читать весь регион целиком, не только diff.
- **`role="status"`** = `aria-live="polite"` + `aria-atomic="true"` (shortcut).
- **`role="alert"`** = `aria-live="assertive"` + `aria-atomic="true"`.

Live region должен **существовать в DOM до момента, когда нужно объявить**. Если ты его создаёшь динамически и сразу пишешь текст — некоторые SR не объявят.

### 4.5 Common ARIA patterns (по [W3C APG](https://www.w3.org/WAI/ARIA/apg/))

#### Dialog (Modal)

```html
<div role="dialog" aria-modal="true" aria-labelledby="t" aria-describedby="d">
  <h2 id="t">Confirm deletion</h2>
  <p id="d">This action cannot be undone.</p>
  <button>Cancel</button>
  <button>Delete</button>
</div>
```

Плюс focus trap + return focus + Esc.

#### Tabs

```html
<div role="tablist" aria-label="Settings sections">
  <button role="tab" aria-selected="true" aria-controls="p1" id="t1">General</button>
  <button role="tab" aria-selected="false" aria-controls="p2" id="t2">Security</button>
</div>
<div role="tabpanel" id="p1" aria-labelledby="t1">…</div>
<div role="tabpanel" id="p2" aria-labelledby="t2" hidden>…</div>
```

Клавиатура: Tab — в активный tab; ←/→ — между табами; Enter/Space — активирует.

#### Combobox / Autocomplete

Один из сложнейших паттернов. Не реализовывать руками — взять Headless UI, Downshift, Radix, Reach.

#### Disclosure (раскрывающийся блок)

```html
<button aria-expanded="false" aria-controls="panel">More info</button>
<div id="panel" hidden>…</div>
```

При клике: `aria-expanded` toggle, `hidden` toggle.

#### Menu (popup)

```html
<button aria-haspopup="menu" aria-expanded="false">Options</button>
<ul role="menu" hidden>
  <li role="menuitem">Edit</li>
  <li role="menuitem">Delete</li>
</ul>
```

Полная реализация: ↑/↓ внутри menu, Esc закрывает, Tab закрывает + переходит дальше.

### 4.6 Antipatterns

- **`role="button"` на div без keyboard handler** — фокус есть, активация нет.
- **`aria-hidden="true"` на focusable элементе** — фокус приземляется на «невидимый» элемент, конфуз.
- **Дублирование label**: `<button aria-label="Submit">Submit</button>` — SR прочитает только aria-label («Submit»), `<button>Submit</button>` достаточно.
- **`aria-label` на нон-интерактивном элементе** (`<div aria-label="Section">`) — игнорируется большинством SR.
- **`title` атрибут как замена label** — title читается, но непредсказуемо, не для всех AT.
- **`role="application"`** на всё подряд — отключает browse mode, ломает навигацию.

---

## 5. Screen reader testing — рабочий процесс дизайнера

### 5.1 Что тестировать

1. Можешь ли пройти основной flow только клавиатурой + SR?
2. Все ли элементы имеют accessible name?
3. Есть ли логичная heading-структура?
4. Landmarks — ориентируешься ли по навигации D-key?
5. Form: каждое поле имеет label, error связан с input через aria-describedby?
6. Modal: focus trap работает, Esc закрывает, return focus возвращает?
7. Live regions: динамические сообщения объявляются?
8. Иконочные кнопки имеют aria-label?

### 5.2 Workflow

1. Включи SR.
2. Закрой глаза (или поверни монитор) — не визуальная проверка.
3. Tab по странице, слушай каждый элемент.
4. Запиши, что непонятно или missing.
5. Fix → re-test.

### 5.3 Реальные пользователи

Лучшее, что можешь сделать — нанять SR-юзера для usability-сессии. Платформы: [AccessWorks](https://www.applausesourcing.com/accessworks), [Fable](https://makeitfable.com/), Knowbility. Цена — $150-300/час, но обнаруживается то, что никакой axe не поймает.

---

## 6. Что должен передать дизайнер dev'у в a11y-spec

В Figma annotation (Dev Mode + A11y Annotation Kit) или в FigJam рядом с экраном:

1. **Heading-структура** (h1, h2 …).
2. **Landmark-разметка** (header / nav / main / aside / footer).
3. **Tab-order** — стрелки на макете в нужном порядке.
4. **Focus state** для каждого интерактива.
5. **Roles + states** для нестандартных компонент (tabs, accordion, dialog, menu).
6. **Labels**: что aria-label, что labelledby, что описано.
7. **Live regions**: какие сообщения и priority (polite/assertive).
8. **Keyboard interactions** для composite widgets (например: «↑/↓ переключают tabs»).
9. **Skip link**: где появляется, куда ведёт.
10. **Modal/Drawer**: focus trap behavior, return focus target.

Не передал — dev напишет «как умеет», обычно без a11y. Это ответственность дизайнера.

---

## 7. Инструменты

### Тестирование
- **NVDA** ([nvaccess.org](https://www.nvaccess.org/)) — Windows free SR.
- **VoiceOver** — встроен в macOS/iOS.
- **TalkBack** — встроен в Android.
- **JAWS** — Windows enterprise.
- **axe DevTools** ([deque.com/axe](https://www.deque.com/axe/)) — auto a11y scan.
- **WAVE** ([wave.webaim.org](https://wave.webaim.org/)) — visual a11y overlay.
- **Accessibility Insights** (Microsoft, [accessibilityinsights.io](https://accessibilityinsights.io/)) — guided manual + auto.
- **Polypane** — встроены focus order, tab order viz.

### Figma
- **Stark** — focus order simulator + a11y checks.
- **A11y - Focus Order** — нумерация tab order на макете.
- **A11y Annotation Kit** (CVS Health) — handoff-аннотации.

### Reference
- **W3C ARIA APG** ([w3.org/WAI/ARIA/apg](https://www.w3.org/WAI/ARIA/apg/)) — паттерны со working examples.
- **HTML5 Accessibility** ([html5accessibility.com](https://www.html5accessibility.com/)) — поддержка элементов в браузерах.
- **a11y-collective** courses ([a11y-collective.com](https://www.a11y-collective.com/)).

---

## 8. Red flags

1. **Outline:none без замены** — мгновенный fail.
2. **`<div onclick>`** — не focusable, не announced.
3. **Tab order не соответствует визуальному** — пользователь дезориентирован.
4. **Modal без focus trap** — фокус «убегает» за модалку.
5. **Modal без return focus** — после закрытия фокус «теряется», часто на body.
6. **Skip link отсутствует или скрыт даже на focus** — на длинном header'е unusable.
7. **Иконочные кнопки без aria-label** — SR читает «button», без контекста.
8. **Placeholder вместо label** — disappears, low-contrast, не announce-ится.
9. **`tabindex="1+"`** в коде — переписать на 0 или -1.
10. **Live region создаётся в момент сообщения** — некоторые SR не объявят, регион должен существовать заранее.
11. **`aria-label` на heading** — переопределяет content, обычно лишнее.
12. **`role="button"` на ссылке `<a href>`** — ломает «открыть в новой вкладке».
13. **Disabled-кнопка как `aria-disabled`** без `disabled` атрибута + handler — нет реальной блокировки.
14. **Toast c assertive** — раздражает, прерывает пользователя.
15. **Auto-focus на page load в неожиданном месте** — особенно в search, скроллит SR-юзера в неожиданное место.

---

## 9. Cheat-sheet

```
KEYBOARD MUSTS
- Tab → следующий focusable
- Shift+Tab → предыдущий
- Enter / Space → activate
- Esc → close modal / cancel
- ↑↓←→ → composite widgets
- visible :focus-visible always
- focus-trap в modal
- return focus после close
- skip link на каждой странице

ARIA — 5 правил
1. HTML > ARIA
2. Не менять нативную семантику
3. Все интерактивы — keyboard accessible
4. Не aria-hidden на focusable
5. Все интерактивы — accessible name

LANDMARKS
header / nav / main / aside / footer
+ <main> только один
+ <h1> только один

LIVE REGIONS
polite — обычные обновления
assertive — критические errors
существует в DOM до сообщения

DIALOG ESSENTIALS
role="dialog" aria-modal="true"
aria-labelledby="title-id"
focus trap + Esc + return focus
```

---

## 10. Further reading

- [WAI-ARIA Authoring Practices Guide (W3C)](https://www.w3.org/WAI/ARIA/apg/) — паттерны с работающими примерами.
- [WAI-ARIA 1.2 spec (W3C)](https://www.w3.org/TR/wai-aria-1.2/) — официальный.
- [Heydon Pickering: Inclusive Components](https://inclusive-components.design/) — глубокие разборы паттернов.
- [WebAIM: Keyboard Accessibility](https://webaim.org/techniques/keyboard/).
- [Smashing: Practical ARIA Examples](https://www.smashingmagazine.com/2014/07/rules-for-using-aria-in-html/).
- [Sara Soueidan: Inclusive Date Picker](https://www.sarasoueidan.com/blog/inclusively-hidden/) — практические разборы.
- [WebAIM Screen Reader Survey #10](https://webaim.org/projects/screenreadersurvey10/) — реальная статистика использования.
- [Deque: Screen reader compatibility](https://www.deque.com/blog/screen-reader-compatibility-table/).
- [a11y-coffee](https://a11y.coffee/) — короткие гайды.
- [GOV.UK Design System: A11y](https://design-system.service.gov.uk/accessibility/) — крутой пример живого DS.

---

## Cross-references

- [`01_wcag_principles.md`](01_wcag_principles.md) — какие SC покрываются keyboard/SR/ARIA
- [`02_contrast_typography_a11y.md`](02_contrast_typography_a11y.md) — focus indicator контраст
- [`04_inclusive_design.md`](04_inclusive_design.md) — за пределами AT
- [`../05_design_systems/component_architecture.md`](../05_design_systems/component_architecture.md) — встроенная a11y в компоненты
- [`../11_practice_workflow/dev_handoff_qa.md`](../11_practice_workflow/dev_handoff_qa.md) — что отдавать dev'у
- [`../07_design_tools/handoff_devmode_storybook.md`](../07_design_tools/handoff_devmode_storybook.md) — axe в pipeline

---

## Changelog

- **2026-04-20** — создан. Keyboard model, focus management, screen readers (NVDA/JAWS/VoiceOver/TalkBack), ARIA roles/states/properties, common patterns, антипаттерны, handoff-spec.
