# 04 — SaaS / B2B Design

## TL;DR

B2B SaaS — UX для повторяющегося использования профессионалами. Отличия от B2C: пользователь = не покупатель (buyer ≠ user), high-frequency, deep functionality, keyboard-first ожидается, density>delight. Admin UI почти бесполезен внешне (не sells), но критичен внутри (efficiency × employees × hours = $$$). Settings architecture (user / workspace / org / billing) — частая ошибка confused hierarchy. Tables — основной workhorse: density, sorting, filtering, bulk actions, inline edit. Permissions UX (roles + granular) — сложная задача. Empty states для power users показывают shortcuts, не tutorials. Linear, Superhuman, Raycast, Notion — современные референсы. Onboarding часто с CS человеком (не self-serve). Billing/pricing pages — отдельная category UX.

---

## 1. B2B vs B2C — фундаментальные отличия

| | B2C | B2B SaaS |
|---|------|----------|
| **Buyer = user?** | Да | Часто нет (purchaser ≠ user) |
| **Use frequency** | Episodic (раз в неделю/месяц) | Daily, hours/day |
| **Onboarding** | Self-serve, mass | Часто с CS человеком (Customer Success), demo |
| **Pricing** | Цена видна, transparent | Часто «contact us» / contract |
| **Decision time** | Минуты/часы | Недели/месяцы (procurement, legal, security review) |
| **Stakeholders** | Один | 5–15 человек на покупке (decision committee) |
| **Customization** | Минимальная | Каждый customer хочет своё |
| **Integrations** | Few | Many (Salesforce, Slack, Jira, SSO, SCIM) |
| **Support expectation** | FAQ + чат | SLA, dedicated CSM, training |
| **UI density** | Spacious, friendly | Dense, efficient (для repeat users) |
| **Delight vs efficiency** | Delight matters | Efficiency dominates |
| **Mobile?** | Often primary | Often secondary, desktop-first |
| **Brand voice** | Personable, casual | Professional, sometimes friendly |

Backend-параллель: B2C — public API с rate limits для miljon users; B2B — internal API с deep functionality для horizontal product team.

**Implication для дизайна:** для B2C — оптимизируешь first-time experience (хочешь conversion). Для B2B — оптимизируешь power-user experience (retention, expansion).

---

## 2. Admin UI

Admin / internal UI — отдельная категория. Часто недооценена дизайном.

### 2.1 Why it matters

- Админ-UI используют CS, ops, support, finance teams — internal employees
- Времязатраты × employees × hourly cost = real money
- 10s saved on common task × 100 ops × 250 days = 70 hours/year per person
- Никто не «продаёт» admin UI извне, но плохой = много support tickets

### 2.2 Дизайн-приоритеты для admin UI

- **Density**: показывай больше данных, меньше padding
- **Keyboard-first**: ops users живут в кейборде
- **Bulk actions**: 90% admin work — bulk operations
- **Search global**: не должно требоваться помнить «где это в menu»
- **Audit trail**: кто что изменил и когда (compliance + debugging)
- **Impersonation**: «view as user» для troubleshooting
- **Read-mostly + careful writes**: confirmations для destructive actions

### 2.3 Не путать admin UI с marketing

Marketing-сайт — promote, conversion, brand visibility.
Admin UI — efficiency, power, не нужен beauty contest.

Часто видишь, как стартап applies marketing aesthetics (huge whitespace, hero images) к admin UI — выглядит «современно», но slow для daily use.

---

## 3. Settings architecture

Самая запутанная часть B2B SaaS — где какие settings.

### 3.1 Стандартная иерархия

```
User settings           ← profile, preferences, notifications, sessions
   │
Workspace settings      ← (опционально) team-level customization
   │
Organization settings   ← billing, members, SSO, security, integrations
   │
Resource-level settings ← project-specific, board-specific
```

### 3.2 Частые ошибки

- **Confused hierarchy**: notification settings в User settings vs в Workspace settings — пользователь не находит
- **Single flat settings**: всё в одном месте, 50 toggles на странице — paralysis
- **Permissions смешаны с settings**: roles management должен быть отдельно
- **Billing скрыт глубоко**: должен быть top-level в org settings
- **Нет search в settings**: 100+ настроек — нужен ⌘K в settings
- **No reset to default**: пользователь экспериментирует, потом не может вернуть

### 3.3 Канонические patterns

- **Settings sidebar**: левая колонка с категориями (User → Account, Notifications, Sessions; Org → Members, Billing, Integrations…)
- **Breadcrumb / context indicator**: «Editing: Acme Corp » Members»
- **Two-column layout**: left = nav, right = content
- **Save vs auto-save**: explicit Save button для дестurктивных, auto-save для preferences
- **Dirty state warnings**: если уходишь со страницы с unsaved → confirm

### 3.4 Примеры референсов

- **Linear** — settings clean, keyboard-first, instant
- **Notion** — workspace settings well-architected
- **Stripe Dashboard** — best-in-class settings + permissions
- **Slack** — workspace + org settings разделены
- **GitHub** — repo / org / user settings hierarchy

---

## 4. Tables — workhorse B2B

Большинство B2B UI — tables. Дизайн tables хорошо = дизайн B2B хорошо.

### 4.1 Anatomy

- **Header row**: column names, sort arrows, filter icons
- **Body rows**: data
- **Row actions**: hover-reveal или persistent (3-dot menu, inline buttons)
- **Bulk action bar**: появляется при selection
- **Footer / pagination**: page nav, total count, page size selector
- **Empty state**: zero data
- **Loading state**: skeleton rows

### 4.2 Density

| Density | Row height | Use case |
|---------|------------|----------|
| Compact | 32px | Power users, dashboards (Linear, Airtable compact mode) |
| Comfortable | 48px | Default |
| Spacious | 64px | Lists с богатым контентом (Notion table view) |

User toggle (compact / comfortable / spacious) — стандарт в современных SaaS.

### 4.3 Sorting

- Click header → sort asc → click → sort desc → click → unsort (или back to default)
- Multi-column sort (shift-click) — power user feature
- Visual indicator: arrow, highlighted header
- Sticky sort: persists через filters / pagination

### 4.4 Filtering

- **Quick filters**: chips сверху (Status, Owner, Priority…)
- **Column filters**: per-column dropdown
- **Advanced filters builder**: AND/OR conditions, custom fields
- **Saved views**: «My open issues», «High priority», бренд-feature Linear

### 4.5 Bulk actions

Critical для admin:
- Checkbox column (left)
- Select all (header checkbox), select page vs all matching
- Action bar появляется sticky (top или bottom) при selection: «3 selected | Archive | Delete | Move to…»
- Confirmation для destructive
- Progress indicator для slow operations

### 4.6 Inline edit

Click cell → edit без modal.

- Best для simple fields (text, number, date, select)
- Не для complex (rich text, nested data) — там opens modal/drawer
- Save on blur / Enter / explicit save
- Cancel on Esc
- Visual indicator dirty state
- Keyboard navigation: Tab next cell, Enter save+next row

### 4.7 Row selection

- Single click: select row (highlight) — в desktop apps
- Hover: subtle highlight (для discoverability of clickable rows)
- Click row → open detail (drawer, modal, or new page)
- Чекбоксы — для bulk
- Не путать row click (open detail) с checkbox click (select)

### 4.8 Tables на mobile

Реальная проблема. Подходы:
- **Horizontal scroll** с sticky первая колонка (наименее ужасно)
- **Card view**: каждая row → card
- **Master-detail**: list (compact) → detail (full)
- **Адаптивный hide columns**: показываем только critical

Tools: TanStack Table (React), AG Grid (enterprise), Linear DataTable, Material React Table.

---

## 5. Permissions UX

Сложнейшая часть B2B. Каждая ошибка = security incident или productivity blocker.

### 5.1 Models

- **Role-based (RBAC)**: предопределённые roles (Admin / Editor / Viewer) → permissions
- **Granular (ACL)**: per-resource permissions (User X can edit Project Y)
- **Attribute-based (ABAC)**: rules based on attributes (department, location, time)
- **Гибрид**: roles + per-resource overrides (большинство modern B2B)

### 5.2 Дизайн-задачи

- **Roles management**: какие roles есть, что каждая может, как создать custom
- **Member management**: список members, их roles, invite UI
- **Resource sharing**: «share this with…» с role select
- **Inheritance**: project → board → task — права наследуются вниз; UI показывает откуда взято
- **Override**: «John has Editor on this project, но Viewer на этой board» — кто overrideит
- **«Who can see what»**: visibility tooltip на UI elements
- **Permission errors**: friendly «You don't have permission to do this» с кнопкой Request access
- **Audit log**: кто что изменил с timestamps

### 5.3 Pattern: «Effective permissions»

Когда permissions сложно собираются (group + role + inherit + override) — UI должен показывать **effective**: что user *реально* может, а не teoretically.

«Why can John edit this?» → expand → «Member of Engineering group → Editor role on parent project → inherits Edit».

### 5.4 Inviting members

- Email invite (single или bulk paste)
- Default role при invite (с возможностью change)
- Pending vs accepted state
- Resend / revoke
- SCIM provisioning (для enterprise — auto-sync from Okta/Azure AD)

### 5.5 SSO / SAML

Enterprise обязательно. Дизайн affects:
- Login screen: «Continue with SSO» вместо password
- Domain capture: «@acme.com → SSO required»
- Just-in-time provisioning: account создаётся при first SSO login
- Forced SSO: admin может disable password login

---

## 6. Audit log

Кто, что, когда, откуда. Compliance (SOC 2, GDPR), debugging.

### 6.1 Что логировать

- Auth events (login, logout, failed login, password change)
- Permission changes (role assigned, member added/removed)
- Data changes (create, update, delete) — с before/after values
- Settings changes
- Billing events
- Admin impersonation events

### 6.2 UI patterns

- Timestamp + actor + action + resource + diff
- Filterable: by user, by action type, by date range
- Searchable
- Export (CSV) для compliance audits
- Retention period (30d / 90d / 1y / forever — depending on plan)
- API access (для SIEM integration в enterprise)

---

## 7. Empty states для power users

Empty states в B2C — обычно tutorial: «Welcome! Click here to start».

Для B2B power user — это noise. После 100-го раза «Click + to add task» раздражает.

### 7.1 Хорошие empty states

- **Show shortcut keys**: «Press N to create new issue»
- **Show last action available**: «You have no issues. Create one or browse all.»
- **Contextual help link**: «Learn about views» (не autoplay tutorial)
- **Quick templates / examples**: «Start from template: Bug, Feature, Task»

### 7.2 Anti-patterns

- Огромная иллюстрация (не нужна на 100-м viewing)
- Mandatory video tutorial
- «Welcome» с именем (раздражает на 50-й workspace)
- Empty CTA, который user не может выполнить (no permission)

---

## 8. Keyboard-first UX

Современный B2B SaaS — keyboard-first. Linear, Superhuman, Raycast, Notion, Figma — все ввели shortcuts как primary mode.

### 8.1 Universal shortcuts (де-факто стандарт)

| Shortcut | Action |
|----------|--------|
| `⌘K` / `Ctrl+K` | Command palette / global search |
| `⌘/` | Show shortcuts (или toggle help) |
| `?` | Help / shortcut reference |
| `J / K` | Next / previous item (vim-style) |
| `Esc` | Close modal / cancel |
| `Enter` | Confirm / submit |
| `Cmd+Enter` | Submit form (без mouse) |
| `Cmd+S` | Save (даже если auto-save — мышечная память) |
| `/` | Search / quick action |
| `G then X` | Go to X (Linear, Slack) — two-key sequences |

### 8.2 Command palette (⌘K)

Стандарт с Sublime Text → VSCode → Linear → Raycast → Slack → GitHub → даже non-tech apps.

- Open with ⌘K
- Fuzzy search
- Recent / pinned actions сверху
- Categories: Navigation, Actions, Settings, Help
- Sub-commands (`>` prefix в VSCode для commands vs files)
- Keyboard navigation (arrows, Enter)

### 8.3 Discoverability

Shortcuts useless если не discovered:
- **Tooltips** with shortcut next to button: `Save ⌘S`
- **? key** opens shortcut overlay
- **Onboarding teaches** key shortcuts (но не overwhelms)
- **Empty states show** shortcuts (см. §7)

### 8.4 Vim mode opt-in

Power users hardcore — Vim keybindings (Linear, Notion, GitHub есть). Не enable by default, но make available.

---

## 9. Onboarding B2B

### 9.1 Self-serve PLG (product-led growth)

Notion, Linear, Figma — sign up free, instant access.

- Sign up email (без credit card часто)
- First-run experience: workspace setup, invite team
- Empty state с templates / sample data
- Progressive disclosure: basic functionality first, advanced unlocks по мере использования
- In-app guides (Pendo, Appcues, или custom)

### 9.2 Sales-led onboarding

Salesforce, big enterprise SaaS:

- Demo с sales engineer
- POC (proof of concept) — sandbox environment, обычно 30 days
- Implementation engineer — настраивает integration, data import
- Training sessions for end users
- CSM (Customer Success Manager) post-launch

**Дизайн implication:** UI должен быть демонстрабельным (skip steps в demo), data-importable (CSV upload, API), brandable (white-label для enterprise).

### 9.3 Hybrid

Большинство modern B2B — обоих:
- Self-serve sign up для starter / team
- Sales contact для enterprise / SSO / SCIM
- CS check-in после X days активного use

### 9.4 Activation metrics

Дизайнер должен знать activation criteria:
- Slack: 2000 messages sent within team
- Figma: 3+ files created в первую неделю
- Linear: 5+ issues created, 1+ workflow customized

UX optimizes for activation — onboarding leads к first-value moment.

---

## 10. Billing / pricing pages

Отдельная категория UX. Влияет на conversion напрямую.

### 10.1 Pricing page anatomy

- **Hero**: tagline ценности
- **Pricing tiers**: 3–4 plans (Free / Pro / Team / Enterprise)
- **Comparison table**: features × tiers
- **FAQ**: «Can I cancel?», «Annual discount?», «Volume discount?»
- **Customer logos**: social proof
- **CTA**: Start free trial / Contact sales (последнее для Enterprise)

### 10.2 Pricing patterns

- **Per-seat / per-user** — most common B2B
- **Per-usage** — Stripe, AWS, Twilio
- **Tiered features** — Free / Pro / Enterprise unlocks
- **Hybrid**: base price + per-seat + usage overages
- **Annual discount** (10–20%) — pre-checked toggle

### 10.3 Billing UI (in-app)

- **Current plan** card: tier, billing cycle, next invoice
- **Usage**: progress bars (seats, API calls, storage)
- **Payment method**: card, ACH, invoice
- **Invoices**: list, download PDF
- **Plan change**: upgrade UI (instant) vs downgrade (effective end of period)
- **Cancel**: friendly retention flow («Tell us why», offer discount), but not dark patterns

### 10.4 Dark patterns to avoid

- Hide cancel button
- Force phone call to cancel
- «Are you sure? You'll lose…» multi-step interception
- Auto-renew без notification

Стандарт modern SaaS — transparent cancel, in-app, single-click. (US laws — FTC Click-to-Cancel rule 2024.)

---

## 11. Современные референсы B2B (2026)

| Product | Что best-in-class |
|---------|-------------------|
| **Linear** | Speed, keyboard-first, cmd-K, polished interactions |
| **Notion** | Flexibility, blocks, database views |
| **Stripe Dashboard** | Best in finance UX, density, tables |
| **Figma** | Multi-player, performance |
| **Superhuman** | Email keyboard-first, speed-focused |
| **Raycast** | Mac launcher, command palette pattern |
| **Vercel** | Deployment UX, dashboard density |
| **Pipedrive** | CRM done right — pipeline visualization |
| **Airtable** | Tables + relations + automations |
| **Retool** | Internal tool builder — meta-B2B |

Mobbin / refero / Page Flows — найдёшь real screenshots каждого.

---

## 12. Red flags в B2B дизайне

1. **Marketing aesthetics на admin UI** — huge whitespace, hero images, sequential walkthrough на 5 экранов
2. **Tables без bulk actions** — basic admin task требует 100 кликов
3. **Settings без search** — 50+ toggles, пользователь теряется
4. **No keyboard shortcuts** — power users уйдут в конкурента
5. **Mobile-first для desktop-heavy app** — Linear на mobile меньшее priority
6. **Fancy animations на каждом hover** — ms задержки умножаются на 1000 actions
7. **Confirmation modals для каждого save** — паттерн для destructive only
8. **No empty states / generic empty** — миллион «No data» без direction
9. **Permission errors без resolution** — «No permission» без «Request access» button
10. **Audit log как afterthought** — компании покупают enterprise plan для compliance
11. **Pricing «contact us» для всех tiers** — disrespects users wanting to self-evaluate
12. **No SSO для enterprise** — дисквалификация для большинства enterprise sales
13. **Не локализовано** — global B2B обычно multi-lang day 1
14. **Ignored screen reader for tables** — accessibility crucial для enterprise compliance

---

## 13. Further reading

- [Lenny's Newsletter — B2B SaaS](https://www.lennysnewsletter.com/) — Lenny Rachitsky, product/growth deep dives
- [First Round Review](https://review.firstround.com/) — playbooks от founders / heads
- [Linear's blog](https://linear.app/blog) — engineering + design behind Linear
- [Stripe Press](https://press.stripe.com/) — books, including dev-focused on UX
- [Intercom on design (Inside Intercom)](https://www.intercom.com/blog/category/design/) — B2B SaaS perspective
- [Refactoring UI (book)](https://www.refactoringui.com/) — Wathan & Schoger, applicable to dense B2B
- [Don't Make Me Think — Steve Krug](https://www.sensible.com/dmmt.html) — usability classic
- [Designing for the Digital Age — Kim Goodwin](https://www.designingforthedigitalage.com/) — B2B dense UX
- [The Pragmatic Engineer](https://newsletter.pragmaticengineer.com/) — Gergely Orosz, engineering culture в B2B
- [Mobbin B2B section](https://mobbin.com) — реальные UI flows
- [Reforge programs](https://www.reforge.com/) — paid courses on B2B growth/retention/UX
- [Userpilot, Pendo blogs](https://userpilot.com/blog/) — onboarding patterns

---

## Cross-references

- [`03_dashboards_data_viz.md`](03_dashboards_data_viz.md) — admin / dashboard UX, tables, charts
- [`02_responsive_web.md`](02_responsive_web.md) — desktop-first responsive
- [`../03_ux_design/05_forms_inputs.md`](../03_ux_design/05_forms_inputs.md) — form-heavy B2B
- [`../03_ux_design/06_empty_error_loading_states.md`](../03_ux_design/06_empty_error_loading_states.md) — edge states
- [`../03_ux_design/07_onboarding_user_success.md`](../03_ux_design/07_onboarding_user_success.md) — B2B onboarding deep dive
- [`../09_workflow/04_stakeholder_communication.md`](../09_workflow/04_stakeholder_communication.md) — работа с PM/CSM/sales

---

## Changelog

- **2026-04-20** — создан как часть roadmap/10_specializations. Структура: B2B vs B2C, admin UI, settings architecture, tables (density, sort, filter, bulk, inline), permissions, audit log, empty states, keyboard-first, onboarding, billing/pricing, modern references.
