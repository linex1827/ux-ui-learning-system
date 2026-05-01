# 03 — Dashboards и Data Visualization

## TL;DR

Дашборды — UI для quantitative decision-making. Каноны заложил **Edward Tufte**: data-ink ratio (максимум данных, минимум декорации), sparklines, small multiples. Выбор chart type — функция от данных и вопроса (bar для сравнения, line для тренда, scatter для correlation). Pie — только для 2–4 категорий, доли всего. Color encoding: sequential / diverging / qualitative — нельзя путать. Tools: D3 / Observable / Recharts / Visx / Datawrapper. Real-time data UX — отдельная сложность (debounce, animation strategies). Stephen Few — практическая школа дашбордов. Admin UI / internal tools — Retool / Tooljet — низкий ceiling, высокий floor.

---

## 1. Что такое data visualization (и чем отличается от UI)

**Data viz** — визуальное представление количественной/качественной информации для понимания.

**Цель:** уменьшить когнитивную нагрузку на анализ данных, выявить patterns, trends, outliers.

**Дашборд** — UI-композиция из data viz + filters + actions. Разные виды:
- **Operational** — real-time, monitoring (DevOps, customer support, network ops)
- **Strategic** — KPIs, executive view (revenue, growth, retention)
- **Analytical** — exploratory, drill-down (BI tools, Mixpanel, Amplitude)
- **Tactical** — управление процессом (CRM dashboards, project management)

Backend-параллель: data viz как ORM — abstract правильно, query быстрый и читаемый. Wrong abstraction = slow + ambiguous.

---

## 2. Edward Tufte — каноническая школа

Tufte (Yale) — отец modern data visualization. Книги обязательны:

1. **The Visual Display of Quantitative Information** (1983) — bedrock principles
2. **Envisioning Information** (1990) — multidimensional, layered design
3. **Visual Explanations** (1997) — narrative + viz
4. **Beautiful Evidence** (2006) — sparklines, infographics

### 2.1 Data-ink ratio

```
Data-ink ratio = Data ink / Total ink
```

Максимизировать. Каждый pixel должен нести информацию.

**Что убирать:**
- 3D effects на bar charts (искажают восприятие)
- Drop shadows
- Gradient fills без значения
- Background patterns
- Heavy gridlines (light dotted ok, bold solid — нет)
- Border вокруг chart
- Лишние tick marks
- Декоративные elements

**Что оставлять / усиливать:**
- Сами bars / lines / dots
- Axis labels (минималистичные)
- Direct labels на data, если возможно (вместо легенды)
- Reference lines (target, average) если несут смысл

### 2.2 Sparklines

Tufte ввёл термин в Beautiful Evidence (2006).

**Sparkline** — миниатюрный график, inline в тексте или таблице. Без axes, labels, title — только shape.

```
Revenue 2026 ▁▂▃▅▆▇█▇▆ +24%
```

**Use cases:**
- Inline trends в таблицах (last 7 days, last 30 days)
- KPI cards (число + sparkline под ним)
- Compact dashboards

**Tools:** Observable Plot, Recharts (`<Sparkline>`), CSS-only через `linear-gradient`.

### 2.3 Small multiples

Серия одинаковых небольших charts, каждый показывает один срез данных. Заменяет complex multi-line chart с легендой.

```
Region A    Region B    Region C    Region D
 ╱╲╱        ╱╲╱╲         ╱           ╲╲
[chart]    [chart]      [chart]      [chart]
```

**За:**
- Легко сравнивать (mind compares position, not color)
- Нет overlap problem (как в multi-line)
- Scalable до десятков срезов

**Когда:** comparing across categories (regions, products, time periods, cohorts).

### 2.4 Lie factor

```
Lie factor = размер изображения / размер value
```

Идеально = 1.0. Если bar в 2x выше другого — value тоже в 2x.

**Часто нарушается:**
- Y-axis не начинается с 0 (создаёт иллюзию большего contrast)
- 3D bars (perspective искажает)
- Pictograms разного размера (двойной символ выглядит как 4x)

---

## 3. Chart type selection — какой график когда

Основные семьи:

| Семья | Когда |
|-------|------|
| **Bar / Column** | Сравнение категорий (top-10 продуктов, конверсия по каналам) |
| **Line** | Тренд во времени (revenue по месяцам, daily active users) |
| **Area** | Тренд + объём (stacked area для cumulative) |
| **Scatter** | Correlation между двумя переменными (price vs rating) |
| **Bubble** | Scatter + третья размерность (size) |
| **Heatmap** | Matrix данных (corellation matrix, calendar heatmap) |
| **Histogram** | Distribution одной переменной (response time buckets) |
| **Box plot** | Distribution с quartiles, outliers (statistical) |
| **Pie / Donut** | Доли одного целого (market share, budget allocation) — только 2–5 категорий |
| **Treemap** | Hierarchy + размер (file system, portfolio) |
| **Sankey** | Flow between states (user funnel) |
| **Geo / Map** | Geographic data |

### 3.1 Bar vs Line — частая путаница

- **Bar** — discrete categories (страна, продукт, месяц как категория)
- **Line** — continuous переменная (время, частоты, sequential measurements)

«Месяц» может быть и тем и другим:
- «Revenue by month» as comparison across months — bar OK
- «Revenue trend over months» — line предпочтительнее

### 3.2 Когда pie chart OK

Pie chart — самый ругаемый chart в data viz сообществе. Но он работает в узких случаях:

**OK когда:**
- 2 категории (50/50 split)
- 3–5 категорий с явным winner
- Sum = 100% (доли one whole)
- Аудитория не должна precisely сравнивать (просто understanding share)

**НЕ OK:**
- Больше 5 категорий (нечитаемо)
- Категории close in size (eye не различает 23% vs 27%)
- Multiple pie charts для сравнения (используй stacked bar)

**Альтернатива pie:** horizontal bar chart почти всегда лучше для precise comparison.

### 3.3 Stacked vs grouped bars

- **Grouped (clustered)** — сравнение abs values across подгрупп (year-over-year по продуктам)
- **Stacked** — composition + total (revenue по сегментам, total = bar height)
- **100% stacked** — proportion comparison, total всегда 100%

**Watch out:** stacked сложно сравнивать middle segments (только верхний и низ имеют чёткий baseline).

---

## 4. Color encoding

Разные типы данных → разные color schemes. Перепутать = misleading viz.

### 4.1 Sequential

Quantitative ordered data (low → high): population density, severity, age.

**Подход:** single hue, varying lightness. Или smooth gradient между two hues.

```
Light ███▓▒░ Dark
0          100
```

**Готовые palettes:** viridis, magma, inferno, plasma (matplotlib, perceptually uniform). [colorbrewer2.org](https://colorbrewer2.org) — Cynthia Brewer, geo-viz origin.

### 4.2 Diverging

Quantitative с meaningful midpoint: temperature anomalies (above/below normal), profit/loss, sentiment.

**Подход:** two hues, симметричные от центра (обычно white / light grey midpoint).

```
Negative ◀████░░░░████▶ Positive
   -100        0       +100
```

**Часто:** red (negative) — white — blue (positive). Или teal — orange. Не использовать red-green (color blindness).

### 4.3 Qualitative (categorical)

Discrete categories без natural ordering: regions, departments, product types.

**Подход:** distinct hues одинаковой saturation/lightness. Не более 7–8 категорий (eye не различает).

**Готовые:**
- Tableau 10 / 20
- D3 schemeCategory10
- Material 3 categorical palette
- Observable Plot defaults

### 4.4 Color blindness

8% мужчин, 0.5% женщин — color vision deficiency. Самый частый — red-green (deuteranopia, protanopia).

**Правила:**
- Не использовать только color для encoding (добавь shape, label, position)
- Тестировать с симулятором ([colororacle.org](https://colororacle.org), Sim Daltonism, Stark plugin)
- Sequential — viridis-style (избегает red-green continuum)
- Diverging — blue-orange / blue-red вместо red-green

---

## 5. Density vs clarity trade-off

Дашборд для analyst (много данных, density важна) vs executive (1 cup of coffee read, clarity важна).

### 5.1 High-density дашборды

- Bloomberg terminal — extremes
- Tableau workbooks
- Datadog, Grafana monitoring
- Trading platforms

**Принципы:**
- Tufte data-ink ratio
- Sparklines в таблицах
- Small multiples
- Tight typography (12–13px ok если monospace и aligned)
- Multiple КPIs visible одновременно

### 5.2 Low-density (executive) дашборды

- Stripe Atlas dashboard
- Notion home
- Linear insights

**Принципы:**
- 4–6 главных KPIs
- Большие numbers (40–60px)
- Только tendency arrows (▲ +12%)
- Один main chart, остальное — drill-down clicks
- Spacious typography

**Гибрид (нормальный SaaS):** top — KPI cards, ниже — main chart, дальше — table со всеми данными.

---

## 6. Filters, facets, search patterns

Дашборд без filters — broadcast. С filters — exploration.

### 6.1 Типы filters

- **Date range picker** — обязательный (preset: last 7d / 30d / 90d / YTD / custom)
- **Categorical (multi-select)** — segments, regions, products
- **Search-as-you-type** — для длинных списков (countries, users)
- **Range slider** — quantitative (price, age)
- **Toggle** — boolean (active only, premium only)
- **Saved views / segments** — persisted combinations

### 6.2 UX patterns

- **Filters сверху горизонтально** — для 3–5 главных
- **Filters в sidebar слева** — для 10+ filters (Linear, Notion)
- **Active filters chips** — visible какие applied, X для убрать
- **Reset all** — обязательно
- **URL-state** — filters в URL params (shareable, browser back/forward работает)
- **Apply / instant** — instant update лучше для small datasets, Apply button для expensive queries

### 6.3 Facets (Amazon-style)

Filters + counts ("Brand: Apple (124), Samsung (89)") — пользователь видит размер каждой опции до клика. Stripe, Linear, GitHub Issues используют.

### 6.4 Search

- **Global search (cmd+K)** — стандарт для apps с iceberg navigation
- **Inline search в таблицах** — фильтрация rows
- **Faceted search** — search + filters
- **Algolia / Meilisearch / Typesense** — typical infra

---

## 7. Real-time data UX

Дашборды с обновляющимися данными — отдельная сложность.

### 7.1 Update strategies

- **Polling** (every N seconds) — простой, но wasteful
- **Server-Sent Events (SSE)** — server → client push
- **WebSocket** — bi-directional, для interactive
- **Webhook → push to UI** — backend driven

### 7.2 UX challenges

- **Animation overload** — bars прыгают, line дёргается → пользователь не может read
- **Solution:** debounce updates (1–5 seconds aggregate), animate smooth transitions
- **«Last updated» indicator** — пользователь должен знать freshness
- **Pause / live toggle** — для investigation моментов
- **Trail / accumulate** — line chart показывает history, не только current
- **Notifications для anomalies** — не нужно постоянно смотреть, alerted on events

### 7.3 Loading states

- **Skeleton screen** для initial load
- **Spinner** для refetch (subtle, не блокирующий)
- **Stale data marked** (greyed) пока новый грузится
- **Error state** с retry

---

## 8. Tools для реализации

### 8.1 JavaScript libraries

| Tool | Когда |
|------|-------|
| **D3.js** | Maximum flexibility, кастомные viz, сложные interactions. Steep learning curve. |
| **Observable Plot** | Wrapper над D3, declarative API, отлично для quick exploration. |
| **Recharts** | React-friendly, готовые charts, customizable. Defacto choice для React SaaS. |
| **Visx** (Airbnb) | D3 primitives + React composition. Между D3 и Recharts. |
| **ECharts** (Apache) | Powerful, рисует всё включая maps, 3D. Большой bundle. |
| **Chart.js** | Простой, canvas-based, для quick. Менее flexible. |
| **Plotly.js** | Scientific, интерактивные, ML-friendly. |
| **Tremor** | React component library specifically for dashboards (Vercel). |
| **Highcharts** | Enterprise, paid license, шикарный default. |
| **Nivo** | React, beautiful defaults, D3 underneath. |

### 8.2 No-code / low-code

| Tool | Когда |
|------|-------|
| **Datawrapper** | Journalists, embed charts in articles. Бесплатно basic. |
| **Flourish** | Storytelling viz, animations, scrollytelling. |
| **Tableau** | Enterprise BI, drag-drop, expensive. |
| **Power BI** | Microsoft stack, integrations с Excel/Teams. |
| **Looker Studio** (Google) | Free, GA4 / Sheets integration. |
| **Metabase** | Open-source BI, self-host. |
| **Apache Superset** | Open-source enterprise BI. |
| **Observable Notebooks** | Reactive notebooks для viz prototyping. |

### 8.3 Admin UI / Internal tools

Когда нужно build internal tool quickly — не дизайн product UI с нуля.

- **Retool** — drag-drop, queries connectors, hosted. $10/user/мес.
- **Tooljet** — open-source Retool clone.
- **Appsmith** — open-source, low-code app builder.
- **Budibase** — self-hosted internal tools.
- **Airtable Interface Designer** — для simple CRUD.

**За:** скорость (часы вместо недель), no front-end engineering needed.
**Против:** UI capped (не выйдет за рамки tool), vendor lock-in, performance ceiling.

---

## 9. Stephen Few — практическая школа

Stephen Few — после Tufte, более practical. Книги:

- **Information Dashboard Design** (2006, 2nd ed 2013) — дашборды от и до
- **Show Me the Numbers** (2004) — табли + базовая viz
- **Now You See It** (2009) — exploratory analysis

Главные принципы Few специфично для дашбордов:
- Single screen (no scroll) — экран = unit attention
- Glance + drill-down иерархия
- Bullet graph (Few изобрёл) — replacement для gauge / dial: компактнее, точнее
- Anti-patterns: gauges (как в car), traffic lights без context, excessive 3D

---

## 10. Datawrapper и no-developers viz

[Datawrapper](https://www.datawrapper.de/) — German tool, defacto standard у журналистов (NYT, Bloomberg, Spiegel).

**За:**
- Бесплатно (basic), $39/мес (custom)
- Smart defaults (a11y, mobile, color blindness)
- Embed code (iframe) для articles
- Exports: PNG, SVG, PDF
- Localization

**Когда:** marketing pages, blog posts, reports, не embedded в product UI.

Альтернатива в коде: **Observable Plot** даёт ту же simplicity, но programmatic.

---

## 11. Дизайн-процесс для дашборда

### Шаг 1: Define questions

Не «давайте сделаем dashboard для sales». Список конкретных вопросов:
- Каков MRR этой недели vs предыдущей?
- Какие top-5 SKUs по revenue?
- Где в funnel самый большой drop?

Каждый вопрос → один component на дашборде.

### Шаг 2: Identify data

Какие data sources? Granularity? Real-time или batch? Latency? Cardinality?

### Шаг 3: Sketch chart types

Под каждый вопрос — chart выбран по таблице из §3.

### Шаг 4: Layout

- Z-pattern reading: top-left → top-right → bottom-left → bottom-right
- KPIs наверху (executive summary)
- Main chart центр
- Tables / details внизу
- Filters сверху или sidebar

### Шаг 5: Interaction design

- Что можно clicking on bar / line?
- Drill-down или просто tooltip?
- Cross-filtering (click bar → other charts filter to that segment)?
- URL state?

### Шаг 6: Edge cases

- Пустые данные
- Single data point
- Очень много данных (1M rows)
- Slow load
- Offline / error

### Шаг 7: A11y + mobile

- Keyboard navigation across charts
- Screen reader labels (ARIA)
- Color blindness check
- Mobile responsive (часто сложно — таблицы на mobile = scroll horizontal)

---

## 12. Red flags

1. **3D pie chart с 12+ slices** — classic sin
2. **Y-axis не от 0** на bar chart — exaggerates differences (на line chart OK для тренда)
3. **Dual y-axis** на одном графике — почти всегда misleading; используй два separate charts
4. **Random colors** для categorical — без logic, hard to recall
5. **Red = bad, green = good** в business context — проверяй cultural assumptions, тестируй color blindness
6. **Gauges / speedometers** — Few argues против; bullet graph лучше
7. **Tooltip как primary information source** — всё что важно должно быть visible
8. **Too many filters без apply button** — каждый change re-fetches, expensive
9. **Real-time updates каждую секунду на line chart** — line дёргается, нечитабельно
10. **«Vanity metrics» наверху** — total signups вместо активных, total downloads вместо MAU
11. **Нет date range** — всегда «all time» бессмысленно
12. **Нет export (CSV / PNG)** — analyst всегда хочет вытащить данные
13. **Mobile: горизонтальный scroll таблицы без visible indicator** — пользователь не понимает, что есть больше columns

---

## 13. Further reading

- [Edward Tufte — The Visual Display of Quantitative Information](https://www.edwardtufte.com/tufte/books_vdqi) — bedrock book
- [Stephen Few — Information Dashboard Design (2nd ed)](https://www.amazon.com/Information-Dashboard-Design-Effective-Communication/dp/1938377001)
- [Observable Plot Documentation](https://observablehq.com/plot/) — declarative viz, Mike Bostock
- [D3.js Documentation](https://d3js.org/) — Mike Bostock library
- [Recharts](https://recharts.org/) — React charting
- [Visx (Airbnb)](https://airbnb.io/visx/) — D3 + React primitives
- [Datawrapper Academy](https://academy.datawrapper.de/) — chart-by-chart guides
- [ColorBrewer 2.0](https://colorbrewer2.org/) — Cynthia Brewer color schemes
- [Andy Kirk — Visualising Data blog](https://www.visualisingdata.com/) — practical
- [The Pudding](https://pudding.cool/) — best contemporary data journalism
- [FT Visual Vocabulary](https://github.com/Financial-Times/chart-doctor/blob/main/visual-vocabulary/) — chart selection cheat sheet
- [Information is Beautiful](https://informationisbeautiful.net/) — David McCandless inspiration
- [from Data to Viz](https://www.data-to-viz.com/) — chart type decision tree

---

## Cross-references

- [`04_saas_b2b.md`](04_saas_b2b.md) — admin UI, tables, filters в B2B context
- [`02_responsive_web.md`](02_responsive_web.md) — responsive dashboards
- [`../04_ui_design/02_color_theory.md`](../04_ui_design/02_color_theory.md) — color theory underpinnings
- [`../04_ui_design/04_visual_hierarchy.md`](../04_ui_design/04_visual_hierarchy.md) — Z-pattern, focal points
- [`../06_accessibility/01_wcag_principles.md`](../06_accessibility/01_wcag_principles.md) — chart a11y, alt-text
- [`../03_ux_design/06_empty_error_loading_states.md`](../03_ux_design/06_empty_error_loading_states.md) — edge states для charts

---

## Changelog

- **2026-04-20** — создан как часть roadmap/10_specializations. Структура: Tufte (data-ink, sparklines, small multiples), chart selection, color encoding (sequential/diverging/categorical), density, filters, real-time, tools (D3/Observable/Recharts/Visx/Datawrapper), Stephen Few, design process.
