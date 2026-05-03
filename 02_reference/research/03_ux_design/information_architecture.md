# 01 — Information Architecture: структурирование контента и навигации

## TL;DR

IA — это проектирование смыслового скелета продукта: что и где лежит, как названо, как связано, как ищется. Канонический источник — Rosenfeld/Morville/Arango «Information Architecture for the Web and Beyond» (Polar Bear Book), четыре системы: organization, labeling, navigation, search. Hierarchy — для стабильного дерева, faceted — для каталогов с многомерной фильтрацией. Card sorting (open/closed/hybrid) валидирует группировки, tree testing — findability. Backend-инстинкт «сначала схема БД» помогает: ментальная модель пользователя ≠ ER-диаграмма продукта, и IA про первое.

---

## 1. Что такое IA и почему backend-engineer'у её недооценивает

IA — это **домен-моделирование, но для пользователя, а не для базы**. У backend-разработчика есть привычка нормализовать сущности и проектировать API по ресурсам. IA про другое: какие смысловые группы пользователь ожидает увидеть, какими словами он их называет, как переходит между ними.

Три типичные ошибки переходящего из backend:

1. **«Мы это уже моделировали в БД»** — модель данных и модель навигации совпадают только в CRUD-админках. В B2C/B2B продуктовых интерфейсах пользователь думает task-first, не resource-first.
2. **«Назовём как в коде»** — `entity_user_settings` → «User Settings». Слова из кода = жаргон команды, не пользователя.
3. **«Дерево не нужно, всё через поиск»** — поиск без хорошей IA = пользователи ищут вслепую и фильтруют наугад. Search дополняет browse, не заменяет.

IA закладывается на шаге `Define` в Double Diamond (см. [`../01_foundation/design_thinking_frameworks.md`](../01_foundation/design_thinking_frameworks.md)) и валидируется через usability testing (см. [`../02_ux_research/usability_testing.md`](../02_ux_research/usability_testing.md)).

---

## 2. Polar Bear Book — четыре системы IA

Rosenfeld/Morville/Arango разделили IA на четыре пересекающиеся системы. Это не «фреймворк», а словарь, чтобы говорить про IA точно.

```
┌─────────────────────────────────────────────────────────┐
│ INFORMATION ARCHITECTURE                                 │
│                                                          │
│  ┌──────────────────┐     ┌──────────────────────┐     │
│  │ Organization      │ ←→  │ Labeling             │     │
│  │ (как сгруппировано)│    │ (как названо)        │     │
│  └──────────────────┘     └──────────────────────┘     │
│           ↑                          ↑                  │
│           │                          │                  │
│  ┌──────────────────┐     ┌──────────────────────┐     │
│  │ Navigation        │ ←→  │ Search               │     │
│  │ (как переходить)  │    │ (как находить)       │     │
│  └──────────────────┘     └──────────────────────┘     │
│                                                          │
└─────────────────────────────────────────────────────────┘
```

**1) Organization systems** — схема группировки контента:
- *Exact* (alphabetical, chronological, geographic) — однозначные правила
- *Ambiguous* (topic, task, audience, metaphor) — требуют интерпретации
- *Hybrid* — миксы (топ-меню по аудитории, под-меню по задаче)

**2) Labeling systems** — слова для разделов и действий:
- Headings (`Pricing`, `Features`)
- Navigation labels (`Account`, `Billing`)
- Iconic labels (иконка-молоток для «инструменты»)
- Index terms / metadata
- Контекстные ссылки

**3) Navigation systems** — механизмы перемещения (см. §6).

**4) Search systems** — query interface, фильтры, фасетная навигация, sort, ranking, zero-result UX.

Эти системы проектируются параллельно. Если labels плохие — никакая навигация не спасёт.

---

## 3. Sitemap — дерево как первый артефакт

Sitemap — это иерархическая карта разделов. На ранней фазе не путать с URL-структурой и не путать с навигацией: один раздел может быть в трёх меню или вообще не в меню.

Уровни sitemap'а:

```
Level 0:  Home / Landing
   │
   ├── Level 1:  Top-level sections (5–9 пунктов max — Hick's law)
   │      │
   │      ├── Level 2:  Sub-sections
   │      │      │
   │      │      └── Level 3:  Pages / detail views
   │      │             │
   │      │             └── Level 4:  редко, обычно через filter/search
```

**Правила:**
- **Глубина ≤ 3–4 уровня** для основной навигации. Глубже — переключаться на faceted/search.
- **Ширина 5–9 элементов** на уровне (Miller's law, см. [`../01_foundation/laws_of_ux.md`](../01_foundation/laws_of_ux.md)).
- Один и тот же экран может быть достижим из разных мест — это OK, главное единый primary path.
- Sitemap ≠ URL-структура: `/products/123` может жить в нескольких категориях через cross-linking.

**Инструменты для sitemap'а:**
- FigJam (быстро, командно, шаблоны есть)
- Whimsical (специализирован на flowchart/sitemap)
- Octopus.do (специализированный sitemap-tool)
- Miro (если уже работаете в Miro)

**Антипаттерн:** sitemap из 200 узлов, нарисованный без приоритезации — нечитаем, не используется ни командой, ни клиентом. Лучше два sitemap'а: high-level (top-2 уровня) + детальный по конкретной зоне.

---

## 4. Taxonomy: классификация контента

Taxonomy — это классификация сущностей по атрибутам. Для каталога/маркетплейса/CMS она критична: она и фильтры, и labels, и хлебные крошки, и SEO.

Виды taxonomy:

| Тип | Пример | Когда |
|------|--------|-------|
| **Hierarchical (tree)** | Категория → подкатегория → товар | Чёткая иерархия, mutually exclusive |
| **Faceted (multi-axis)** | Книга = жанр + автор + год + цена + язык | Многомерные атрибуты, фильтрация |
| **Tag / folksonomy** | Пользователь сам ставит теги | UGC, гибкость важнее консистентности |
| **Controlled vocabulary** | Фиксированный список (страны, валюты) | Точность поиска, отчётность |
| **Thesaurus** | Синонимы, related terms | Search expansion, query reformulation |

**Practical:**
- Начни с hierarchy + faceted (классика e-commerce).
- Tags вводи только если есть UGC или нет единой иерархии.
- Не путай **категорию** (mutually exclusive) с **тегом** (multiple).
- Каждый facet = отдельная ось фильтрации в UI. Если в БД одно поле «type», но пользователь думает в трёх осях — три фасета в UI.

**Backend-параллель:** taxonomy = ваша доменная модель + индексы Elasticsearch + facet aggregations. Разница: aggregations меняешь свободно, taxonomy — public API для пользователя, ломать больно.

---

## 5. Labeling systems: язык продукта

Лейблы — это контракт между продуктом и пользователем. Backend-привычка: пишем как в коде. Дизайн-подход: пишем как пользователь говорит.

**Источники правильных лейблов:**

1. **User interviews** — что они называют сами (см. [`../02_ux_research/user_interviews.md`](../02_ux_research/user_interviews.md))
2. **Search logs** — какие термины вводят, какие дают zero results
3. **Support tickets** — как формулируют проблему («не могу найти где скачать счёт»)
4. **Конкуренты** — устоявшиеся отраслевые термины (не скопировать, а калибровать)
5. **Card sorting** (см. §7) — какие группы пользователи делают сами

**Правила лейблов:**
- **Конкретность > общность.** «My Account» ← хуже → «Billing & Payments» если речь именно о биллинге.
- **Глаголы для actions, существительные для разделов.** `Save` (action), `Documents` (раздел).
- **Параллельная конструкция.** Если одно меню в существительных — все. Если в глаголах — все.
- **Длина 1–3 слова** для меню. Иначе экран ломается на mobile.
- **Никакого жаргона** — ни компании, ни индустрии, ни кода. «Workspace» оk; «Tenant» — нет (если это не developer-tool).
- **Sentence case** или Title Case — выбрать одно и держать. Mac/iOS — sentence; classic web — Title.

**Тест лейбла:** покажи рандомному человеку из ЦА слово вне контекста — что он ожидает увидеть кликнув? Если ≥30% сказали то же что задумано — годится.

**Антипаттерн:** «Solutions» как top-nav — пустое слово, ничего не означает. Если внутри 4 раздела — назови их прямо. Если правда «решения для индустрий» — `For Healthcare`, `For Retail`.

---

## 6. Navigation systems: global / local / contextual

Три типа навигации, каждый отвечает на свой вопрос пользователя:

```
┌──────────────────────────────────────────────────┐
│  GLOBAL NAV  «где я в продукте?»                 │
│  Top bar, sidebar, hamburger                     │
│  ─────────────────────────────────────────────── │
│  LOCAL NAV    «куда внутри раздела?»             │
│  Sub-nav, tabs, side rail                        │
│  ─────────────────────────────────────────────── │
│  CONTEXTUAL   «куда из этой штуки?»              │
│  Inline links, related, breadcrumbs              │
│  ─────────────────────────────────────────────── │
│  UTILITY      «account, settings, search, help»  │
│  Top-right, footer                               │
└──────────────────────────────────────────────────┘
```

**Global navigation** — постоянные точки входа в основные разделы. Не больше 5–7 пунктов на desktop, 3–5 на mobile (остальное — `More` или drawer).

**Local navigation** — навигация внутри раздела. Tabs если 2–5 равноправных разделов, side-rail если 5–15 иерархических.

**Contextual navigation** — ссылки прямо в контенте: «See also», «Related products», inline mentions. Самая мощная и самая недоиспользуемая.

**Utility nav** — вспомогательное (поиск, аккаунт, помощь, язык). Обычно top-right + футер дублирует.

**Supplemental nav** — sitemap, footer-меню, A-Z index, tags.

### Mega-menu vs simple drop-down

| | Simple drop | Mega menu |
|---|---|---|
| Когда | ≤5–7 пунктов в группе | 8+ пунктов, нужна категоризация и preview |
| Преимущество | быстрее scan, проще mobile | можно показать структуру 2–3 уровней сразу |
| Когда нет | сайт-визитка, app | content-heavy site, e-commerce, документация |
| Mobile | drop-down ок | сворачивается в accordion / drawer |

**NN/g правило:** mega-menu **выгоден** когда top-level не достаточно описателен («Products» без указания каких) — даёт скан категорий без клика. Невыгоден если top-level и так понятный — лишняя сложность.

**Hover vs click для desktop dropdown:** clicked более accessible (keyboard, touch), hover быстрее для опытных. Apple/Stripe — click; Amazon — hover with delay. Большинство современных DS — click.

### Breadcrumbs

Три типа:
- **Location-based** — `Home > Electronics > Laptops > MacBook` (отражают иерархию sitemap'а)
- **Path-based** — `Home > ... back to actual user path` (редко полезно, ломает back button)
- **Attribute-based** — `Laptops > 13" > Apple > MacBook Air` (фасетные крошки в e-commerce)

**Когда нужны:** глубина ≥3 уровня, иерархическая структура, пользователь часто заходит deep-linkом (search, реклама).

**Когда не нужны:** flat-структура, web-app с tab-навигацией, mobile (мало места).

**Антипаттерн:** breadcrumbs дублируют back-button и не несут информации (`Home > Page` на 2-уровневом сайте).

---

## 7. Search systems: больше чем input

Search не «строчка с лупой», а полноценная подсистема. Backend-engineer часто думает «прикрутим Elasticsearch и всё». UX-сторона:

**Компоненты search-системы:**
1. **Query input** — placeholder, autosuggest, recent searches, voice
2. **Scoping** — где ищем (весь продукт / текущий раздел)
3. **Results page** — ranking, snippets, highlighting, pagination/infinite
4. **Faceted filtering** — sidebar с фасетами, chips, clear all
5. **Sorting** — relevance / date / price / rating
6. **Zero results** — самый недоинвестированный экран. Suggestions, related, popular searches, contact support
7. **Empty state** (до query) — popular, recent, recommended
8. **Refinement** — синонимы, did-you-mean, related queries

**NN/g правила поиска:**
- Лупа без поля — анти-паттерн, требует лишнего клика
- Минимум 27 символов в input на desktop (вмещает большинство поисковых запросов)
- Auto-suggest должен appear в ≤300мс
- Search-as-you-type только если результаты дешёвые и быстрые (<100мс)
- Подсветка matched terms в results — обязательна

**Faceted search vs hierarchical browse:** faceted выигрывает когда пользователь не знает точное имя, но знает атрибуты («ноутбук под $1000 с 16GB RAM»). Hierarchical browse выигрывает когда есть устоявшиеся категории и пользователь хочет «прогуляться» (статьи, рецепты).

В реальности **дать оба и связать** — категория → внутри неё фасеты.

---

## 8. Когда hierarchy, когда faceted, когда graph

Решение архитектуры:

| Подход | Когда | Пример |
|---------|-------|--------|
| **Strict hierarchy** | Контент mutually exclusive, иерархия стабильна, пользователь думает иерархически | OS file system, документация, корпоративный сайт |
| **Faceted** | Многомерные атрибуты, разные пути к одному item, фильтрация важнее browse | E-commerce, marketplace, video catalog |
| **Tag-based / graph** | Контент связан через темы, не категории, UGC | Blog, knowledge base, social network |
| **Hybrid** | Большинство реальных продуктов | Amazon (категории + facets + tags + recommendations) |

**Не путать с БД-моделью.** В БД нормализуете по любым правилам — IA-структура отражает **ментальную модель пользователя**. Один и тот же продукт может иметь разную IA для admin'а и для конечного пользователя — потому что у них разные ментальные модели.

---

## 9. Card sorting: open / closed / hybrid

Card sorting — основной метод валидации organization+labeling. Пользователю дают набор «карточек» (контент-айтемы) и просят сгруппировать.

| Тип | Что делает | Когда |
|------|------------|-------|
| **Open** | Сам группирует и сам называет группы | Раннюю стадия, нет существующей структуры, ищем ментальную модель |
| **Closed** | Раскладывает по заранее заданным категориям | Есть гипотеза структуры, валидируем placement |
| **Hybrid** | Заданы категории + можно добавить свои | Между ними, проверяем достаточность ваших категорий |

**Сколько участников:** 15–20 даёт стат. значимость для group similarity. <10 — directional only.

**Сколько карточек:** 30–60. Меньше — нет интересных кластеров; больше — fatigue, обрывают.

**Tooling:**
- **OptimalSort (Optimal Workshop)** — золотой стандарт, $109/мес, остроумная аналитика (similarity matrix, dendrogram)
- **Maze** — встроенный card sort, дешевле, проще, есть unmoderated tree testing
- **Miro / FigJam** — для очных / синхронных сессий, ручная аналитика
- **UserZoom / UsabilityHub** — варианты с панелью респондентов

**Аналитика open card sort:**
- *Similarity matrix* — какие пары карточек участники чаще кладут вместе (% участников)
- *Dendrogram* — иерархическая кластеризация на основе матрицы
- *Group labels analysis* — какие лейблы участники придумывают чаще всего
- *Standardization grid* — чтобы одинаково назвать «Settings» и «Preferences»

**Антипаттерны card sorting:**
- Карточки = названия из кода/админки, не понятные пользователю
- Слишком много карточек → fatigue → шум в данных
- Один карточка-один сайт-раздел (1:1 mapping) — теряется суть кластеризации
- Делать card sort, не зная ЦА — рандомные люди = рандомные результаты

---

## 10. Tree testing: валидация findability

Card sorting проверяет «как сгруппировать», tree testing — «найдут ли пользователи». Дают текстовое дерево (без UI), задают задачу: «где бы ты искал X?». Пользователь кликает по веткам, не возвращается до выбора.

**Метрики:**
- **Success rate** — % дошедших до правильного ответа
- **Directness** — без backtracking
- **Time to answer**
- **First-click accuracy** — какой % выбрал правильную top-level ветку первым
- **Common paths** — куда часто ходят (в т.ч. неправильные ветки)

**Tooling:** Treejack (Optimal Workshop), Maze tree test.

**Когда делать:** после card sort'а, до wireframes. Дёшево валидирует IA до того как дизайнер потратил неделю на экраны.

**Целевые метрики (NN/g benchmarks):**
- Success rate ≥75% — хорошо, ≥85% — отлично
- First-click accuracy ≥60% — хорошо
- Если <50% — переделать структуру

---

## 11. Практический процесс IA-проектирования

Линейный workflow для нового раздела/продукта:

```
┌─────────────────────────────────────────────────────────────┐
│ 1. CONTENT INVENTORY                                         │
│    Список всего контента (текущий + планируемый)             │
│    Spreadsheet: ID, title, type, owner, status              │
│         ↓                                                    │
│ 2. RESEARCH                                                  │
│    Interviews: как называют, как ищут, как группируют       │
│    Search logs analysis (если есть продукт)                 │
│    Competitor IA audit (3–5 конкурентов)                    │
│         ↓                                                    │
│ 3. DRAFT TAXONOMY                                            │
│    Гипотеза структуры: hierarchy + facets + tags            │
│         ↓                                                    │
│ 4. CARD SORTING (open или hybrid)                            │
│    15–20 участников, 30–50 карточек                         │
│    Анализ: dendrogram, label patterns                       │
│         ↓                                                    │
│ 5. SITEMAP V1                                                │
│    Дерево разделов, лейблы по результатам sort              │
│         ↓                                                    │
│ 6. TREE TESTING                                              │
│    10–15 задач, 30–50 участников                            │
│    Метрики: success rate, directness                        │
│         ↓                                                    │
│ 7. ITERATE                                                   │
│    Если success <75% → пересобрать ветки и retest           │
│         ↓                                                    │
│ 8. NAVIGATION DESIGN                                         │
│    Global + local + contextual + search                     │
│         ↓                                                    │
│ 9. WIREFRAMES & PROTOTYPES                                   │
│    См. 03_wireframing_prototyping.md                        │
│         ↓                                                    │
│ 10. USABILITY TESTING на flow                                │
│    Уже не «найди раздел», а «выполни задачу»                │
└─────────────────────────────────────────────────────────────┘
```

Цикл 4→7 повторяется до приемлемых метрик. На IA не экономьте — переделать sitemap дёшево, переделать продукт после релиза дорого.

---

## 12. IA для разных типов продуктов

### Marketing / brand site

Top-nav 5–7 пунктов, footer для всего остального, CTA выделена. Hierarchy 2–3 уровня. Search опционален (вспомогательный). Главное — clarity и SEO-friendly URL'ы.

### E-commerce

Hierarchy + faceted **обязательны**. Mega-menu для категорий, breadcrumbs, search с auto-suggest и фасетами в результатах. Фильтры sticky на mobile. Compare/wishlist как cross-cutting слой.

### SaaS / web-app

Sidebar для top-level разделов (модули продукта), tabs для секций внутри, breadcrumbs если deep. Search глобальный + scoped per-module. Settings как отдельный раздел с своей IA. См. также [`../12_specializations_and_components/saas_b2b.md`](../12_specializations_and_components/saas_b2b.md).

### Documentation / knowledge base

Sidebar tree (постоянно видимый), search с full-text, tags, version selector. Cross-references inline. Versioning важен (`/v2/api/...`).

### Mobile app

Tab bar 3–5 пунктов max, hierarchy ≤3 уровня (иначе пользователь теряется), search в нужных местах, не глобальный. Hamburger для редко используемых ссылок. См. [`../12_specializations_and_components/mobile_ios_material.md`](../12_specializations_and_components/mobile_ios_material.md).

### Dashboards

Левый sidebar модулей + tabs внутри + filter-rail. Меньше навигации — больше data density. См. [`../12_specializations_and_components/dashboards_data_viz.md`](../12_specializations_and_components/dashboards_data_viz.md).

---

## 13. Инструменты IA-дизайнера

| Задача | Инструмент | Стоимость |
|--------|-----------|-----------|
| Sitemap diagram | FigJam, Whimsical, Octopus.do | $0–15/мес |
| Card sorting | OptimalSort (Optimal Workshop), Maze | $109/мес или free tier |
| Tree testing | Treejack (Optimal Workshop), Maze | то же |
| Search log analysis | внутр. analytics + Google Sheets | бесплатно |
| Content inventory | Airtable, Google Sheets, Notion | $0–20 |
| Competitive audit | screenshots + Notion / Mural | $0 |
| User interviews | Zoom + Dovetail (transcribe + tag) | $0 + $89/мес |
| IA spec | Notion, Confluence, Figma | внутри стека |

Подробнее по research-стеку: [`../07_design_tools/research_tools.md`](../07_design_tools/research_tools.md).

---

## 14. Red flags / частые ошибки

1. **IA копирует org-структуру компании.** Пользователю наплевать на ваши департаменты. Если sidebar = `Marketing / Sales / Engineering` — это для внутр. портала, не для продукта.
2. **«Назовём это My Account».** Слово-обёртка ничего не значит. Конкретизируй.
3. **Sitemap из 200 узлов без приоритетов.** Никто не использует, у каждого свой mental model.
4. **Card sort с 5 участниками.** Не статистика, не доверять.
5. **Tree testing skipped «потому что мы знаем как лучше».** В 60% случаев структура изменится после теста.
6. **Mega-menu на сайте-визитке.** Сложность без причины.
7. **Hover-only mega-menu без keyboard support.** A11y fail.
8. **Глубина навигации 5+ уровней.** Пользователь теряется. Уплощайте через faceted/search.
9. **Один и тот же экран в трёх разделах с разными лейблами.** Confuses both пользователя и SEO.
10. **Search без zero-result handling.** «No results» — потерянный пользователь.
11. **Breadcrumbs на двухуровневом сайте.** Лишний шум.
12. **Faceted nav без `clear all` и без отображения активных фильтров.** Пользователь забывает что включил.
13. **Технический жаргон в лейблах.** «Endpoint», «webhook», «entity» — только для dev-tool, не для всех.
14. **Изменение IA без редиректов.** Внешние ссылки, закладки, SEO — всё ломается.
15. **«У нас всё через AI-search»** — даже с лучшим search'ем пользователю нужна mental model структуры.

---

## 15. Further reading

- **Книга:** Rosenfeld, Morville, Arango — «Information Architecture for the Web and Beyond» (4th ed., 2015) — [https://www.oreilly.com/library/view/information-architecture-4th/9781491913529/](https://www.oreilly.com/library/view/information-architecture-4th/9781491913529/)
- **Книга:** Donna Spencer — «A Practical Guide to Information Architecture» (2014)
- **Книга:** Abby Covert — «How to Make Sense of Any Mess» (2014) — [http://abbycovert.com/book/](http://abbycovert.com/book/)
- **NN/g:** «IA: Study Guide» — [https://www.nngroup.com/articles/ia-study-guide/](https://www.nngroup.com/articles/ia-study-guide/)
- **NN/g:** «Card Sorting: Pushing Users Beyond Terminology Matches» — [https://www.nngroup.com/articles/card-sorting-terminology-matches/](https://www.nngroup.com/articles/card-sorting-terminology-matches/)
- **NN/g:** «Tree Testing: Fast, Iterative Evaluation of Menu Labels and Categories» — [https://www.nngroup.com/articles/tree-testing/](https://www.nngroup.com/articles/tree-testing/)
- **NN/g:** «Mega Menus Work Well for Site Navigation» — [https://www.nngroup.com/articles/mega-menus-work-well/](https://www.nngroup.com/articles/mega-menus-work-well/)
- **Smashing Magazine:** «Designing Better Breadcrumbs» — [https://www.smashingmagazine.com/2022/04/designing-better-breadcrumbs/](https://www.smashingmagazine.com/2022/04/designing-better-breadcrumbs/)
- **Optimal Workshop blog** — практические гайды по card sort/tree test — [https://www.optimalworkshop.com/learn/](https://www.optimalworkshop.com/learn/)
- **Andy Fitzgerald:** «Designing Information Architecture for Conversational Interfaces» — статьи про IA в эпоху voice/AI
- **IA Conference talks (YouTube)** — ежегодная конференция по IA — [https://www.iaconference.org/](https://www.iaconference.org/)

---

## 16. Cross-references

- [`../01_foundation/laws_of_ux.md`](../01_foundation/laws_of_ux.md) — Hick, Miller, Jakob — психологические основы IA
- [`../01_foundation/user_psychology.md`](../01_foundation/user_psychology.md) — mental models, cognitive load
- [`../02_ux_research/user_interviews.md`](../02_ux_research/user_interviews.md) — как добывать материал для labels и taxonomy
- [`../02_ux_research/usability_testing.md`](../02_ux_research/usability_testing.md) — валидация IA на задачах
- [`02_user_flows.md`](02_user_flows.md) — после IA проектируются flows
- [`03_wireframing_prototyping.md`](03_wireframing_prototyping.md) — IA воплощается в wireframes
- [`../07_design_tools/research_tools.md`](../07_design_tools/research_tools.md) — Maze, OptimalSort, Dovetail
- [`../12_specializations_and_components/saas_b2b.md`](../12_specializations_and_components/saas_b2b.md) — IA в B2B SaaS
- [`../12_specializations_and_components/dashboards_data_viz.md`](../12_specializations_and_components/dashboards_data_viz.md) — IA в дашбордах

---

## Changelog

- **2026-04-20** — создан как часть roadmap. Структура: 4 системы IA (Polar Bear), sitemap, taxonomy, labeling, navigation (global/local/contextual), search, card sorting (open/closed/hybrid), tree testing, mega-menu vs simple nav, hierarchy vs faceted, IA по типам продуктов, инструменты, red flags.
