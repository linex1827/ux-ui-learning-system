# 06 — Empty / Error / Loading States: проектирование edge states

## TL;DR

Edge states — это не «остаток после happy path», а полноправная часть дизайна. Шесть базовых состояний на каждый screen: **empty (first-use)**, **empty (after filter / search)**, **partial**, **loading**, **error**, **error recovery**. Skeleton screens > spinners для perceivable performance. Error messages: plain language + что произошло + что делать дальше + не вини пользователя. 404/500/offline — не «тех. странички», а возможность вернуть пользователя в продукт. Optimistic UI — мощный паттерн (instant feedback + rollback on fail). Progressive disclosure для медленных операций (показывай прогресс по фазам). Антипаттерн: «Loading...» бесконечно крутится, или error «Something went wrong» без пути назад.

---

## 1. Почему edge states — главное отличие middle от junior

Junior рисует happy path: данные есть, всё работает, пользователь идёт по сценарию. Middle рисует то же + 5–10 edge states на каждый экран.

```
┌──────────────────────────────────────────────────────────┐
│ ШЕСТЬ STATES НА КАЖДЫЙ EXCРАН                              │
│                                                            │
│ 1. EMPTY (first use)        Нет данных, новый пользователь │
│ 2. EMPTY (after filter)     Данные есть, фильтр обнулил   │
│ 3. EMPTY (after action)     Удалил всё, очистил           │
│ 4. PARTIAL                   Часть data загрузилась        │
│ 5. LOADING                   Запрос в процессе             │
│ 6. ERROR                     Что-то сломалось              │
│ + ERROR RECOVERY             Как пользователь вернётся    │
└──────────────────────────────────────────────────────────┘
```

В реальной жизни:
- Empty first-use → 100% новых пользователей видят его
- Loading → каждое взаимодействие имеет latency
- Error → 1–10% запросов фейлятся (network + server + validation)
- Filter empty → каждое второе использование filter может дать ноль
- Partial → каждый медленный запрос проходит через partial

Не дизайнить edge states = дизайнить интерфейс «который выглядит хорошо на скриншоте, но ломается в проде».

---

## 2. Состояния через жизненный цикл данных

```
NEW USER                  USER WITH DATA                  USER LOST DATA
─────────                 ─────────────                   ──────────────
                                                          
First-use empty                Loading                          Empty (deleted)
    │                            │                                  │
    │ creates first item       Partial                          Error
    ▼                            │                                  │
[item shown]                   Data ready                      Recovery
                                  │
                              User filters
                                  │
                              ┌───┴───┐
                              │       │
                          Results   Empty (filter)
```

Каждое состояние требует своего UX-решения. Невозможно «универсального loading state» — он зависит от того, что именно загружается и как долго.

---

## 3. Empty states: три вида

### 3.1 Empty first-use

Первый раз заходит, ещё ничего не сделал. **Самый важный empty state** — это onboarding в миниатюре (см. [`07_onboarding_user_success.md`](07_onboarding_user_success.md)).

**Цель:** объяснить что это за раздел + дать первый action.

**Структура:**
- **Illustration / icon** (опционально) — устанавливает tone
- **Heading** — что это («Your projects»)
- **Body** — почему пусто и зачем это нужно («Projects help you organize tasks by goal»)
- **Primary CTA** — первое действие («Create your first project»)
- **Secondary** — link на туториал / документацию

**Best:**
- Не используй generic «No data» — каждый раздел свой empty
- Demo data option («Try with sample project») — снижает барьер
- Если есть templates — показывай их в empty
- Если действие требует setup ранее (API key) — link к setup

**Анти-паттерн:** empty «No data» с большой иконкой и без CTA. Тупик.

### 3.2 Empty after filter / search

Данные есть в системе, но текущий filter/query не дал результатов.

**Структура:**
- **Heading** — «No results for `query`» или «No matches»
- **Body** — что попробовать («Try different keywords or remove filters»)
- **Recovery actions:**
  - Clear all filters
  - Show suggestions (popular searches, recent)
  - Show all results without filter
  - Adjust filters

**Best:**
- Echo пользовательский query («No results for `iPhne`» → подсказать «Did you mean `iPhone`?»)
- Show active filters with X chip (напомнить что включено)
- Suggest related queries / categories
- Никогда не оставляй пустую страницу без actions

**Анти-паттерн:** «No results» + ничего больше. Пользователь не понимает «фильтры включены или система пустая».

### 3.3 Empty after action

Пользователь удалил все items, очистил cart, archived всё.

**Структура:**
- Acknowledge action («All tasks completed!»)
- Маленький celebration (конфетти, эмодзи) — приемлемо для positive empty
- Suggest next action («Create new task», «View archive»)
- Не вини пользователя за empty (это его выбор)

---

## 4. Loading states: spinner, skeleton, progress, optimistic

```
┌──────────────────────────────────────────────────────────┐
│ КАКОЙ INDICATOR ПО ДЛИТЕЛЬНОСТИ                            │
│                                                            │
│ < 100ms   ✓ NOTHING — пользователь не замечает            │
│                                                            │
│ 100-300ms ✓ Subtle visual feedback (button state)         │
│                                                            │
│ 300ms-1s  ✓ Skeleton OR spinner inline                    │
│                                                            │
│ 1-10s     ✓ Skeleton + меняющийся текст / прогресс        │
│                                                            │
│ 10s+      ✓ Progress bar с %, time estimate, cancel       │
│              (оптимально: фоновая операция, не block UI)  │
│                                                            │
│ Unknown   ✓ Spinner с «Working on it...» или skeleton     │
└──────────────────────────────────────────────────────────┘
```

### Spinner

Бесконечная анимация. Используй когда:
- Краткая загрузка (<3s)
- Не знаешь content shape (random size)
- Internal action (button submit)

Не используй для:
- Initial page load (skeleton лучше)
- Long operation (progress bar лучше)
- Когда content имеет predictable layout

### Skeleton screens

Серый «контур» будущего content. Перцептивно быстрее чем spinner на 20–30% (research — Facebook/Apple/Luke Wroblewski).

**Когда:**
- Initial load main content
- Tab switch с известной layout
- List loading
- Card grid loading

**Best practices:**
- Skeleton сравним с актуальным content (не «10 элементов» если данных будет 50)
- Animate (shimmer effect) — показывает что система работает
- Не показывай skeleton дольше 5 sec — пользователь начинает сомневаться
- Match shape: для длинного описания — длинный skeleton, для аватара — круг

### Progress bar (determinate)

Когда знаешь % completion.

**Когда:**
- File upload / download
- Multi-step process с known steps
- Long operations (export, render, compile)

**Best:**
- Show actual %, не fake animation
- Time estimate если возможно («About 2 minutes remaining»)
- Per-step labels («Compressing... → Uploading... → Verifying»)
- Cancel button для cancellable operations
- Не reset to 0% — если 50% и ошибка, retry с 50%

### Optimistic UI

Показываешь пользователю результат ДО того как server подтвердил. На fail — rollback.

**Когда хорошо:**
- High success rate (>95%)
- Low cost of rollback (UI flicker не критичен)
- Need instant feedback (likes, comments, draft text)
- Mobile / slow networks (perceived speed важна)

**Когда плохо:**
- Critical operations (payment, delete account) — оптимизм неуместен
- Server-side validation важна (нельзя угадать результат)
- Side effects (email отправлен → не undo'аешь)

**Pattern:**
1. User action → instant UI change (item added)
2. API call в background
3a. Success → keep state
3b. Failure → rollback + error toast («Couldn't save. Try again»)

**Examples:** Twitter likes, Linear status changes, Notion edits, Gmail send/undo.

### Progressive disclosure во время загрузки

Длинная операция = разбивай на phases с видимым прогрессом по каждой.

**Examples:**
- Sign-up: «Creating account... → Setting up workspace... → Importing data... → Done!»
- Generate AI image: «Understanding prompt → Generating composition → Refining details → Final render»
- Export: «Preparing → Compressing → Uploading → Done»

Перцептивно: 30 sec разбитые на 4 фазы переживаются как короче, чем 30 sec spinner'а.

---

## 5. Error states: типология

```
┌──────────────────────────────────────────────────────────┐
│ КАТЕГОРИИ ОШИБОК                                           │
│                                                            │
│ 1. INPUT ERRORS                                            │
│    • Validation (form fields)                             │
│    • Required missing                                     │
│    • Out-of-range                                         │
│    • Format mismatch                                      │
│    → Inline error, near field                            │
│                                                            │
│ 2. PERMISSION / AUTH ERRORS                                │
│    • Not logged in (401)                                  │
│    • No permission (403)                                  │
│    • Plan limit / paywall                                 │
│    → Explain why + path forward                          │
│                                                            │
│ 3. NOT FOUND (404)                                         │
│    • URL wrong                                            │
│    • Item deleted                                         │
│    • Misclick                                             │
│    → Friendly + nav back                                 │
│                                                            │
│ 4. SERVER ERRORS (5xx)                                     │
│    • 500 internal error                                   │
│    • 502/503 service unavailable                          │
│    • Timeout                                              │
│    → Apology + retry + status link                       │
│                                                            │
│ 5. NETWORK ERRORS                                          │
│    • Offline                                              │
│    • Slow connection                                      │
│    • Timeout client-side                                  │
│    → Detect + offline mode + retry                       │
│                                                            │
│ 6. RATE LIMIT                                              │
│    • Too many requests                                    │
│    • Quota exceeded                                       │
│    → Wait time + upgrade option                          │
│                                                            │
│ 7. CONFLICT (409)                                          │
│    • Concurrent edit                                      │
│    • Stale data                                           │
│    → Merge / overwrite / discard                         │
│                                                            │
│ 8. EXTERNAL DEPENDENCY                                     │
│    • Payment provider down                                │
│    • SMS provider failed                                  │
│    • OAuth provider error                                 │
│    → Try later или alternate path                        │
└──────────────────────────────────────────────────────────┘
```

### Error message anatomy

Лучшая структура error message:

```
┌──────────────────────────────────────┐
│ [icon] Что произошло (одно sentence) │
│                                      │
│ Почему это произошло (если уместно)  │
│                                      │
│ Что пользователь может сделать       │
│ [Primary action] [Secondary action]  │
└──────────────────────────────────────┘
```

**Tone:**
- **Plain language** — без jargon, error codes пользователю не нужны (если не developer-tool)
- **Blame the system, not the user** — «We couldn't load this» не «You did wrong»
- **Don't be cheeky** — «Oops! Something went wonky 🤪» — раздражает в проде
- **Be specific** — «Email invalid» < «Email must include @ (e.g., name@company.com)»
- **Offer next step** — кнопка retry, link на support, alternate action

**Anti-patterns в копирайтинге:**
- «Something went wrong» — generic, бесполезно
- «Error 500» — пользователю не нужен код (показывай в support details)
- «Invalid» — что invalid?
- «Please try again later» — когда «later»?
- «Contact administrator» — кого, как?
- «You don't have permission» — почему, как получить?

---

## 6. 404, 500, offline pages

### 404 (Not Found)

Друг, не враг. 404 — возможность вернуть пользователя в продукт.

**Структура хорошего 404:**
- **Friendly heading** — «We couldn't find that page»
- **Краткое объяснение** — link broken, page moved, deleted
- **Search bar** — пусть найдёт что хотел
- **Popular pages / categories** — alternative entry points
- **Link на homepage**
- **Optional: report broken link** — фидбек для команды

**Tone:** дружелюбный, не пустынный. Маленькая иллюстрация / гумор уместны (notion, github).

**SEO:** правильный HTTP 404 (не 200), `<title>` 404, для удалённых items — 410 Gone.

### 500 (Server Error)

«Мы виноваты». Tone — извиняющийся, без deflection.

**Структура:**
- «Something went wrong on our end»
- «We've been notified and are working on it»
- Status page link (если есть)
- Retry button
- Когда возвращаться (если known)
- Contact support

**Best:**
- **Status page** (StatusPage, Better Uptime, Instatus) для transparency
- **Auto-retry** через 30 sec (с visible countdown)
- **Preserve user input** — не теряй заполненную форму
- **Error reporting** в backend (Sentry) — пользователь не должен «report this»

### Offline state

PWA / mobile / low-connectivity scenarios.

**Detection:**
- `navigator.onLine` (basic)
- Service worker (PWA)
- Server health check

**Поведение:**
- **Banner / toast** — «You're offline. Changes will sync when reconnected.»
- **Queue actions** — буферизация локально
- **Show cached data** — что есть локально
- **Disable actions** требующие network с tooltip explanation
- **Auto-detect reconnect** — sync + remove banner
- **Conflict resolution** при reconnect

**Examples:** Notion offline mode, Google Docs offline, Spotify offline tracks.

---

## 7. Inline errors vs notifications vs page errors

```
┌──────────────────────────────────────────────────────────┐
│ КОГДА КАКОЙ ВИД                                            │
│                                                            │
│ INLINE (рядом с element)                                  │
│   • Form field validation                                 │
│   • Per-row table error                                   │
│   • Component-level failure (image не загрузился)         │
│                                                            │
│ TOAST / SNACKBAR (временное)                              │
│   • Action result (saved, sent, deleted)                  │
│   • Async error (background sync failed)                  │
│   • Non-critical info                                     │
│   Обычно auto-dismiss 4–7 sec                             │
│                                                            │
│ BANNER (top of page, persistent)                          │
│   • Account-level issue (payment failed)                  │
│   • System notification (maintenance scheduled)           │
│   • Important info user must acknowledge                  │
│   Manual dismiss или persistent                          │
│                                                            │
│ MODAL / DIALOG                                             │
│   • Critical error blocking next step                     │
│   • Destructive action confirmation                       │
│   • Recovery flow                                         │
│   User must explicitly handle                            │
│                                                            │
│ FULL-PAGE ERROR                                            │
│   • 404 / 500 / 503                                       │
│   • Unrecoverable error для текущего state                │
│   • Authentication required                               │
└──────────────────────────────────────────────────────────┘
```

**Toast best practices:**
- Position: top-right or bottom-center (consistent в продукте)
- Multiple stack vertically с close button
- Color по severity: success green, info blue, warning amber, error red
- Не auto-dismiss critical toasts (let user read)
- Action button для recovery («Undo», «Retry»)
- A11y: `role="status"` или `role="alert"` для screen readers

**Banner best practices:**
- Top of relevant scope (page vs section)
- Dismissible если non-critical
- Не stack много banners — приоритезируй
- Color по severity
- Action button если applicable

---

## 8. Recovery patterns: как пользователь возвращается

Каждая ошибка — шанс показать пользователю путь обратно.

**Recovery actions по типу error:**

| Error | Recovery |
|-------|----------|
| Network | Auto-retry, manual retry, offline mode, save draft |
| 500 | Retry, status page, contact support, try later |
| 404 | Search, popular pages, homepage |
| Validation | Fix and re-submit (preserve all other input) |
| Permission | Login, request access, upgrade plan |
| Conflict | Merge changes, overwrite, discard changes |
| Rate limit | Wait timer, upgrade plan |
| External | Try alternate (other payment method), retry, manual |

**Universal recovery principles:**
- **Preserve user state** — никогда не теряй введённые данные
- **One-click retry** где возможно
- **Multiple paths forward** — не dead end
- **Graceful degradation** — fallback на менее богатый UX, но работающий
- **Clear escalation** — link на support / community

---

## 9. Optimistic UI deep dive

Optimistic UI — паттерн, который значительно улучшает perceived performance.

**Когда применять:**

| Action | Optimistic? | Почему |
|--------|-------------|--------|
| Like / favorite | ✓ | High success, low cost rollback |
| Add to cart | ✓ | High success, easy rollback |
| Send message (chat) | ✓ | Common pattern, expected by users |
| Update text (Notion / Linear) | ✓ | Real-time editing UX |
| Delete item | ~ | Show «removing», allow undo |
| Submit payment | ✗ | Critical, server validation |
| Sign up | ✗ | Server-side validation важна |
| Send email | ~ | Show «sending», но not «sent» until confirmed |
| Upload file | ✗ | Need progress + actual confirmation |

**Implementation pattern:**

```
1. User action triggered
2. UI updates instantly (item shown as added)
3. Background API call
4. State machine:
   • PENDING — show item, possibly с subtle indicator (loading dot)
   • SUCCESS — full confirmed state
   • FAILED → rollback UI + error toast w/ retry
```

**UI cues for pending state:**
- Subtle opacity / desaturation
- Small spinner inline
- «Sending...» / «Saving...» text
- Disable destructive actions on pending items

**Rollback UX:**
- Smooth removal (animated)
- Clear error toast
- Retry button
- Don't lose other data

---

## 10. Data table edge states

Таблицы — частый случай с кучей edge states.

**States для table:**

| State | UI |
|-------|-----|
| Empty (first use) | Empty state с CTA «Add first row» |
| Empty after filter | Show filters as chips, «No results matching filters», clear all |
| Loading initial | Skeleton rows (5–10) |
| Loading more (pagination) | Loading indicator at bottom |
| Loading row | Shimmer на specific row |
| Error row | Error badge + retry per row |
| Sorting | Show sort indicator on column |
| Filtering | Active filter chips + count |
| No matching cell value | Em-dash («—») или «N/A», не пустота |
| Long cell content | Truncate с tooltip, или expand on hover |
| Action in progress | Disable row + show spinner inline |

**Анти-паттерны таблиц:**
- Полностью пустая таблица без headers
- «No data» без указания почему (filter / system / permission)
- Пустые ячейки без `—` или `N/A` — confusing
- Loading bars на каждой ячейке — overwhelming

См. [`../12_specializations_and_components/dashboards_data_viz.md`](../12_specializations_and_components/dashboards_data_viz.md).

---

## 11. List и feed edge states

```
EMPTY            LOADING                 PARTIAL              ERROR
─────            ─────                   ───────              ─────
                                                              
[Empty state]    [Skeleton list]         [Items + sketelon    [Error message
"No items yet"   • shimmer on 5–10        for next batch]      with retry]
[Add CTA]          rows                  • infinite scroll     [Items above
                                          loading state]        preserved]
```

**Best:**
- Skeleton structure matches actual items (avatar + 2 lines + thumbnail)
- Pull-to-refresh gesture (mobile)
- Infinite scroll loading indicator at bottom
- Pagination loading inline

---

## 12. Forms edge states

Глубже в [`05_forms_inputs.md`](05_forms_inputs.md). Tldr edge states для форм:

- **Empty form** — pre-fill where possible, smart defaults
- **Validation error per field** — inline, after blur
- **Submit pending** — disabled button + spinner + «Saving...»
- **Submit error** — preserve input, error message, retry
- **Submit success** — explicit feedback (toast, redirect, success page)
- **Network error during submit** — save draft, retry button
- **Server validation error** — populate per-field errors from server response

---

## 13. Edge states checklist для каждого экрана

При проектировании любого экрана:

- [ ] Empty state (first-time user, no data)
- [ ] Empty state (after filter / search / action)
- [ ] Loading state (initial)
- [ ] Loading state (refresh / refetch)
- [ ] Partial loading (pagination, infinite scroll)
- [ ] Error state (network failure)
- [ ] Error state (server failure 500)
- [ ] Error state (permission / 403)
- [ ] Error state (not found / 404)
- [ ] Offline state (если applicable)
- [ ] Slow connection (slow loading hint)
- [ ] Retry / recovery action
- [ ] Long-text edge case (truncation)
- [ ] No-image fallback
- [ ] Disabled states для actions (с tooltip почему)
- [ ] Maintenance mode (planned outage)

Если хотя бы один не дизайнен — экран не готов к проду.

---

## 14. Анти-паттерны

1. **«Loading...» спиннер бесконечно** без timeout / error fallback.
2. **Generic «Error»** без specifics и actions.
3. **«Something went wrong»** + ничего больше.
4. **Empty state без CTA** — тупик.
5. **404 page без поиска / навигации**.
6. **Spinner вместо skeleton** на initial load главной страницы.
7. **Toast с error без retry**.
8. **Loading bar fake-progress** (не отражает actual).
9. **Optimistic UI без rollback** при ошибке (UI расходится с реальностью).
10. **Cleared form after error** — никогда не теряй input.
11. **Modal error blocking все** когда можно inline.
12. **«Cute» error copy** в B2B контексте.
13. **Error code без объяснения** для не-developer-tool.
14. **Не разные empty states** для first-use vs after-filter.
15. **Loading > 10 sec без progress** — пользователь сомневается.
16. **404 redirects на homepage** без context — пользователь не понимает что произошло.
17. **Banner не dismissible** для non-critical info.
18. **Multiple competing toasts** одновременно.
19. **Retry button делает то же самое** без exponential backoff.
20. **«Try again later»** без указания когда.
21. **Empty table с заголовком только «Status»** без контекста.
22. **Фоновые operations без visible feedback** (пользователь не знает что это работает).
23. **Synchronous loading блокирует весь UI** для secondary content.

---

## 15. Tooling и компоненты

В DS обязательно реализовать:

**Components:**
- `EmptyState` — variant first-use / filter / error
- `Skeleton` — для list, card, text, avatar, image variants
- `LoadingSpinner` — small / medium / large
- `ProgressBar` — determinate + indeterminate
- `Toast` / `Snackbar` — variant success / info / warning / error
- `Banner` — page-level notification
- `ErrorBoundary` (React) — fallback UI для unhandled errors
- `404Page` / `500Page` / `OfflinePage` — full-page templates
- `RetryButton` — с loading state inline

**Реальные DS-references:**
- Material 3 — empty states, snackbars, banners
- Polaris (Shopify) — empty state guidance
- Carbon (IBM) — empty state, loading, error patterns
- Atlassian Design System — empty / error states
- Mailchimp Design System — empty state copy library

---

## 16. Метрики edge states

Что трекать:

| Метрика | Что говорит |
|---------|-------------|
| Empty state CTR | Конвертит ли empty в action? |
| Filter empty rate | Какой % filter combinations дают пусто? |
| Error frequency per page | Где больше всего fails? |
| Retry success rate | Помогает ли retry? |
| Recovery path conversion | После 404 пользователь возвращается? |
| Loading time perception | Пользователь жалуется на «slow»? |
| Offline usage | % сессий с offline events |
| 404 referrers | Откуда приходят на 404? (broken links audit) |

---

## 17. Workshop: edge state audit

Раз в quarter делаешь edge state audit на key flows:

**Процесс (2 часа):**
1. Список 5–7 critical screens
2. Per-screen mapping всех 6 edge states (есть / нет / нужно?)
3. Demo каждого state в продукте (через DevTools network tab можно simulate)
4. Список missing states + priority
5. Tickets для дизайна / разработки

**Полезный prompt для review:**
- «Что видит пользователь если запрос фейлится?»
- «Что если интернет пропал на середине?»
- «Что если фильтр дал ноль?»
- «Что если нет permission?»
- «Что если данные удалили в другой вкладке?»

---

## 18. Further reading

- **NN/g:** «Empty State Design: Improving Onboarding» — [https://www.nngroup.com/articles/empty-state-interface-design/](https://www.nngroup.com/articles/empty-state-interface-design/)
- **NN/g:** «Skeleton Screens: Animation, Personalization, and Patterns» — [https://www.nngroup.com/articles/skeleton-screens/](https://www.nngroup.com/articles/skeleton-screens/)
- **NN/g:** «Error Messages» — [https://www.nngroup.com/articles/error-message-guidelines/](https://www.nngroup.com/articles/error-message-guidelines/)
- **NN/g:** «Response Times: The 3 Important Limits» (Jakob Nielsen) — [https://www.nngroup.com/articles/response-times-3-important-limits/](https://www.nngroup.com/articles/response-times-3-important-limits/)
- **Smashing:** «Designing Better Empty States in Web Apps» — [https://www.smashingmagazine.com/2025/01/designing-better-empty-states-web-apps/](https://www.smashingmagazine.com/2025/01/designing-better-empty-states-web-apps/)
- **Smashing:** «Skeleton Screens & Perceived Performance» — [https://www.smashingmagazine.com/2020/04/skeleton-screens-react/](https://www.smashingmagazine.com/2020/04/skeleton-screens-react/)
- **Page Empty (gallery)** — [https://emptystat.es](https://emptystat.es)
- **404page.gallery** — collection of great 404 pages
- **Microsoft Fluent — Error patterns** — [https://fluent2.microsoft.design/](https://fluent2.microsoft.design/)
- **Shopify Polaris — Empty states** — [https://polaris.shopify.com/](https://polaris.shopify.com/)
- **Mailchimp Content Style Guide** — copy для error messages — [https://styleguide.mailchimp.com/](https://styleguide.mailchimp.com/)
- **GitHub Octicons + GitHub Empty States** — visual reference

---

## 19. Cross-references

- [`02_user_flows.md`](02_user_flows.md) — flows должны учитывать edge cases
- [`03_wireframing_prototyping.md`](03_wireframing_prototyping.md) — edge states обязательны в hi-fi
- [`04_interaction_patterns.md`](04_interaction_patterns.md) — toast, banner, modal как контейнеры feedback
- [`05_forms_inputs.md`](05_forms_inputs.md) — form-specific edge states
- [`07_onboarding_user_success.md`](07_onboarding_user_success.md) — empty first-use как onboarding
- [`../05_design_systems/component_architecture.md`](../05_design_systems/component_architecture.md) — как edge states встраиваются в компоненты
- [`../06_accessibility/keyboard_screenreader_aria.md`](../06_accessibility/keyboard_screenreader_aria.md) — live regions, role=alert
- [`../11_practice_workflow/dev_handoff_qa.md`](../11_practice_workflow/dev_handoff_qa.md) — edge states в QA checklist
- [`../12_specializations_and_components/dashboards_data_viz.md`](../12_specializations_and_components/dashboards_data_viz.md) — table edge states

---

## Changelog

- **2026-04-20** — создан как часть roadmap. Структура: 6 типов edge states, empty (first-use / filter / action), loading (spinner / skeleton / progress / optimistic), errors (8 категорий + anatomy), 404 / 500 / offline, inline vs toast vs banner vs modal vs full-page, recovery patterns, optimistic UI deep dive, edge states для table / list / form, checklist, антипаттерны, метрики, workshop format.
