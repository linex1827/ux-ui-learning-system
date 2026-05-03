# Overflow — user flow diagrams для презентаций

## TL;DR

Overflow ([overflow.io](https://overflow.io/)) — **single-purpose desktop app** для построения **user flow diagrams** из готовых Figma/Sketch/XD/Photoshop экранов. Главная фишка — **Stories** (нарративные пошаговые презентации) для шеринга со stakeholder/investor: канвас, прототип-вьюхи, пошаговые сцены с авто-нарративом. Не замена Figma, не whiteboard. **Niche tool** на стыке user flow + presentation. Pricing 2026: Pro $19.95/seat/mo (или $14.95 yearly), Enterprise — custom. macOS + Windows desktop. Used by Amazon, Netflix, Spotify, Microsoft, Facebook (по их данным). Альтернативы: Figma + auto-flow plugin, Whimsical, FlowMapp, Lucidchart.

---

## 1. Что это

Overflow — **first user flow diagramming tool tailored for product design teams** (их позиционирование с 2017). Идея: дизайнеры тратят часы на создание flow diagram для презентаций stakeholder'у — Overflow автоматизирует процесс.

**Core proposition:**
1. **Импортировать готовые design screens** (Figma/Sketch/XD/Photoshop)
2. **Соединить экраны connectors'ами** (как в Figma prototype mode, но с annotations)
3. **Презентовать в 3 modes**: canvas (общий вид), prototype (поэкранно), story (нарратив с автотурами)

**Apr 2026:** Overflow продолжает работать (вопреки слухам о закрытии 2023 — feature freeze был, но development возобновился). Single-purpose tool с нишей: **дизайнер презентует flow CEO/investor/sales** так, чтобы было понятно «что такое user journey» для не-design аудитории.

**Origin:** греческий стартап Proper, позже переименован в Overflow.

URL: [overflow.io](https://overflow.io/)

---

## 2. Ключевые features

### 2.1 Three view modes — главная фича

Overflow строит ровно те же данные в 3 представлениях:

#### Canvas view
**Bird's-eye view** всего user flow на infinite canvas. Все экраны видны, соединены **connectors** (стрелки от конкретного UI элемента screen A → screen B). Можно увеличить/уменьшить масштаб, drag отдельные screens.

Использование: **дизайн-критик** «вот тут пользователь теряется», discovery alignment с PM/eng.

#### Prototype view
Каждый screen — full-screen, кликаешь по hotspot → переходишь на следующий. Похоже на Figma prototype mode, но **с visible connectors** (показывает какой элемент ведёт куда).

Использование: **usability test** или demo функционала «как выглядит экран X в реальности».

#### Story view (Stories)
**Главная differentiating feature.** Нарративная пошаговая презентация:
- Делишь flow на **scenes** (сцены)
- Каждая scene — экран + zoomed-in область + **text prompt** (твой нарратив)
- Кликаешь Next → следующая scene
- Можно настроить **self-guided tour** или **presented mode** (live)

Использование: **investor demo, stakeholder presentation, async design review**. Альтернатива «slides + Figma fullscreens» — Stories выглядит intentional и polished.

### 2.2 Sync с design tools

- **Figma**: через plugin → выбираешь frames → импорт в Overflow с preserved structure (auto-layout, links)
- **Sketch**: native plugin
- **Adobe XD**: plugin (legacy support, XD сам в EOL)
- **Photoshop**: layer export

**Resync:** изменил макет в Figma → одной кнопкой обновляешь все imported screens в Overflow. Connectors не теряются (привязка к layer ID).

### 2.3 Connectors с annotations

Стрелки между screens могут содержать:
- **Label** («On click of CTA button»)
- **Conditional logic** (визуально — branching диаграмма)
- **Style** (color/dashed для разных типов transitions)

Можно соединять не только screen→screen, а **layer→screen** (конкретный button → конкретный экран).

### 2.4 Boards & Layers

- **Boards** — отдельные канвасы для разных flow (onboarding, checkout, settings отдельно)
- **Layers** — z-axis организация: можно разместить flow на разных «слоях» одного board (mobile vs tablet, success vs error path)

### 2.5 Comments & feedback

- Комментарии на любом screen / connector / scene
- @mention members
- Email notifications + Slack integration
- Threaded discussions

### 2.6 Sharing & exports

- **Cloud publish** с passphrase protection
- **Embed** (iframe в Notion, Confluence, blog)
- **Export PDF/PNG** — для статичной документации
- **Slack/Jira** — share preview

### 2.7 Device skins

Один клик → wrap screen в realistic device frame (iPhone 15, MacBook, iPad, Apple Watch). Делает presentation polished без дизайна mockups вручную.

---

## 3. Pricing 2026

| План | Цена | Ключевое |
|---|---|---|
| **Free trial** | 14 дней, no credit card | Полный Pro |
| **Pro** | $19.95/seat/mo (monthly) или $14.95/seat/mo (yearly) | Desktop app + Cloud share + 1 GB/user storage + watermark-free exports + comments |
| **Enterprise** | Custom | Unlimited storage, advanced security (SAML SSO), unlimited users, pre-approved external reviewers |

**Платежи:** credit card (Visa/MC/Amex), PayPal, bank transfer (для Enterprise). Cloud — AWS US.

**Trial activation:** «You can activate your subscription any day during your free trial period, or up to 60 days after your trial ends» — гибкий window.

URL: [overflow.io/pricing](https://overflow.io/pricing/)

**Sticker shock:** $19.95/seat — выше чем Figma seat ($15 Pro). Имеет смысл только если используешь регулярно для presentations.

---

## 4. Сравнение с альтернативами

| Критерий | Overflow | Figma + autoflow plugin | Whimsical | FlowMapp | Lucidchart |
|---|---|---|---|---|---|
| **Импорт screens** | Sync from Figma/Sketch/XD/PS | Native (Figma frames) | Manual paste | Figma export | Manual paste |
| **Auto-routing connectors** | Да | Plugin (autoflow) | Да | Да | Да |
| **Presentation mode** | **Stories (nарратив)** | Slides plugin | Basic | Basic | Slides |
| **Desktop app** | Yes (Mac/Win) | No (browser only) | No | No | No |
| **Multi-device skins** | Built-in | через mockup plugins | Нет | Limited | Limited |
| **Pricing** | $14.95–19.95/mo | $15 Figma Pro (плагин free) | $10/mo | $15/mo | $9–17/mo |
| **Best for** | **Investor/exec presentations** | All-in-Figma teams | Quick flowcharts | Website planning | Technical diagrams |

### 4.1 Когда Overflow > Figma + plugin

- Регулярно делаешь **stakeholder/investor presentations** с flow narratives
- Нужен **polished output** (device skins, story scenes) без manual mockup work
- Команда не вся в Figma seat — есть PM/exec без Figma access
- **Story view** действительно используется (если только flowchart — Whimsical/FigJam дешевле)

### 4.2 Когда Figma + autoflow plugin > Overflow

- Уже в Figma экосистеме — не плодить tools
- Лимитный budget — autoflow plugin free
- Не нужна Stories/narrative — просто visual flow
- Хочешь editing screens **в одном месте** (Figma) без двух mirrored sources

### 4.3 Когда Whimsical > Overflow

- **Без готовых high-fi screens** — Whimsical для wireframe/sketch уровня
- Не нужен import-pipeline — рисуешь boxes сразу
- Один-два человека, нет presentation-need

### 4.4 Когда FlowMapp > Overflow

- **Website-specific** planning (sitemap + flows + content)
- Client deliverable (proposals, estimations)

### 4.5 Когда Lucidchart > Overflow

- **Technical** flow (BPMN, swimlanes, ER diagrams) — не product UX
- Compliance enterprise (HIPAA, SOC2 deep)

---

## 5. Workflow practical: travel app — investor pitch flow за 1 час

**Контекст:** дизайнишь travel/housing app (Airbnb-конкурент). Завтра pitch инвесторам — нужно показать «как выглядит booking flow» на 5-минутном слайде.

**Шаг 1 (10 мин): Готовый Figma file**
В Figma уже есть 8 готовых screens booking flow:
1. Search homepage
2. Search results
3. Listing detail
4. Date picker modal
5. Guest count selector
6. Review booking
7. Payment
8. Confirmation success

**Шаг 2 (5 мин): Sync в Overflow**
- Открываешь Overflow desktop app
- New project → «Import from Figma» plugin
- Выбираешь нужные 8 frames → import
- Все screens появились в Overflow canvas

**Шаг 3 (15 мин): Канвас с connectors**
- Layout 8 screens в логичном flow слева направо
- Drag connector от «Search button» on Search homepage → Search results screen
- Drag от listing card → Listing detail
- От «Reserve» CTA → Date picker modal
- От «Confirm dates» → Guest count selector
- Continue chain до Confirmation
- Annotations на connectors: «On tap», «After validation», «If logged in»

**Шаг 4 (20 мин): Story for investor**
- Switch to Story view
- Scene 1: Search homepage zoomed на search bar. Prompt text: *«Любой гость начинает с поиска по городу и датам — главный entry point. Conversion rate 78% перехода в результаты»*
- Scene 2: Search results, zoomed на filters. Prompt: *«ML-ranking показывает personalized results. Avg time to listing click: 4.2 sec»*
- Scene 3: Listing detail с zoom на CTA. Prompt: *«Single 'Reserve' CTA минимизирует choice paralysis»*
- Continue 5 more scenes до Confirmation
- Каждая scene имеет story-text для нарратива

**Шаг 5 (10 мин): Polish + export**
- Apply iPhone 15 device skin на screens (один клик)
- Export Story → Cloud publish с passphrase
- Также Export PDF (8-page deck с screens) для backup

**Pitch result:** инвестор видит flow в 5 мин, понимает product без дизайн-знания. Альтернатива — Figma fullscreens, которые требуют объяснений. Stories дают **narrative scaffolding** автоматически.

**Сколько займёт без Overflow:**
- В Figma alone: ~3 часа на manual layout + slides + screenshots + animation
- Stories вытаскивают из этого 2 часа

---

## 6. Limitations

### 6.1 Не умеет
- **Создавать дизайн screens** — только импорт готовых
- **Editing imported screens** — нужно вернуться в Figma, изменить, resync
- **Real interactive prototype** — Story scenes не click-through полноценно (Figma Prototype лучше для usability test)
- **Real-time multi-user editing** — collaboration через cloud share, но editor — single
- **Custom code/embed** — не Framer
- **Variables/conditional flow logic** — connectors статичные, не stateful

### 6.2 Risk-факторы
- **Single-purpose** для презентаций — easy to skip if your team не делает stakeholder pitches регулярно
- **Pricing шок:** $19.95/seat — высокая для plugin-replaceable feature (autoflow plugin Figma — free)
- **Niche tool** — если Overflow закроется (был feature freeze 2023), ты застрял. Все exports — PDF/PNG (не editable)
- **Desktop-only** — нужно установить app на Mac/Win. Linux/web — нет
- **Figma Slides** (released 2024) — частично перекрывает narrative-presentation use case

### 6.3 Когда плохо подходит
- **Solo designer** без stakeholder presentations — overhead не стоит
- **Heavy interactive prototype need** — Figma/ProtoPie сильнее
- **Дизайн с нуля** (без готовых screens) — Whimsical/Figma раньше в pipeline

---

## 7. Travel/housing app use cases

### 7.1 Investor pitch deck — booking flow
Главный use case. Готовые Figma screens → Stories → 5-минутный walkthrough. Пример выше (раздел 5).

### 7.2 Sales/marketing demos
Sales team показывает product B2B клиентам (если travel app — host-side, например): Story view с annotations про revenue, conversion, retention. Embed в pitch deck.

### 7.3 Cross-team alignment (eng + PM)
Engineering получает **canvas view** flow перед sprint planning — видит full picture поверх отдельных screens. Connectors с annotations о API calls, conditional logic. Альтернатива — Notion-doc + Figma links.

### 7.4 Onboarding flow — для CS/support docs
Customer support training: «как выглядит journey пользователя если он первый раз бронирует» → embedded Story в Help Center / Notion. Self-guided tour.

### 7.5 A/B test variant comparison
Два booking flow (control vs variant) — отдельные boards в Overflow. Stakeholder сравнивает narratives side-by-side. Альтернатива — Figma frames в slides.

### 7.6 Onboarding host workflow
Если travel app двусторонний (гости + хосты) — отдельный Story «как хост публикует listing». Fundamentally разные journeys, но в одном Overflow workspace.

---

## Further reading

- [Overflow.io official](https://overflow.io/) — главная
- [Overflow Features](https://overflow.io/features/) — full feature list
- [Overflow Stories announcement](https://overflow.io/blog/introducing-overflow-stories-the-ultimate-presentation-tool-for-your-designs/) — context для Stories
- [Overflow Pricing](https://overflow.io/pricing/) — актуальные планы
- [G2 Reviews 2026](https://www.g2.com/products/overflow-io/reviews) — pros/cons из реальной практики
- [Adapting user flows to your audience (Overflow blog)](https://overflow.io/blog/adapting-user-flows-to-your-audience/) — методология
- [Overflow on SaaSworthy 2026](https://www.saasworthy.com/product/overflow-io) — independent review

---

## Cross-references

- [`./figma_mastery.md`](./figma_mastery.md) — Figma как source-of-truth design до Overflow import
- [`./prototyping_tools.md`](./prototyping_tools.md) — Overflow vs Figma Prototype vs ProtoPie
- [`./whimsical_flowcharts_mindmaps.md`](./whimsical_flowcharts_mindmaps.md) — альтернатива для earlier-stage flows
- [`./flowmapp_sitemaps.md`](./flowmapp_sitemaps.md) — для website (vs app) planning
- [`../03_ux_design/wireframing_prototyping.md`](../03_ux_design/wireframing_prototyping.md) — где Overflow в UX-pipeline

---

## Changelog

- 2026-05-03 — создан
