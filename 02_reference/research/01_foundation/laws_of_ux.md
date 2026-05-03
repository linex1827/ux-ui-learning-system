# 03 — Laws of UX: топ-15 законов, где применять и где нарушать

## TL;DR

«Laws of UX» — собранный Jon Yablonski набор когнитивных и психо-перцептивных принципов, которые объясняют почему интерфейс работает или не работает. Это **не** законы физики — это эвристики, проверенные исследованиями. Знать обязательно: даёт vocabulary в критике, защищает решения данными, экономит время на «изобретении велосипеда». Применять контекстно: каждый закон имеет границы и контр-примеры. Senior отличается от junior именно тем, что **знает когда нарушить закон осознанно**.

---

## 1. Зачем эти законы

Тип законов:
- **Когнитивные** (Hick, Miller, cognitive load) — про обработку информации мозгом
- **Перцептивные** (Aesthetic-Usability, Von Restorff) — про восприятие
- **Моторные** (Fitts) — про физическое взаимодействие
- **Социальные/поведенческие** (Jakob, Postel) — про привычки и ожидания
- **Памяти** (Zeigarnik, Peak-End, Serial Position) — про запоминание опыта
- **Операционные** (Doherty threshold, Tesler, Parkinson) — про проектирование систем

Зачем знать:
1. **Vocabulary** — на крите говоришь «здесь нарушен Hick’s Law» вместо «как-то непонятно»
2. **Защита решений** — стейкхолдер хочет 12 кнопок в hero — у тебя есть аргумент
3. **Diagnose** — пользователи не находят кнопку → проверь Fitts + visual hierarchy
4. **Speed** — переиспользуешь проверенные паттерны, не изобретаешь

Не цель: цитировать законы дословно. Цель: интегрировать их в мышление.

---

## 2. Сводная таблица топ-15

| # | Закон | Суть в 1 строке | Где применять | Где нарушать |
|---|-------|------------------|---------------|--------------|
| 1 | Fitts | Время до цели ∝ дистанция / размер | большие тач-зоны, угловые позиции | детальные precision tools (CAD, Figma) |
| 2 | Hick | Время решения ∝ log(вариантов) | простые меню, onboarding | power-user панели |
| 3 | Jakob | Юзеры ожидают как «у других» | стандартные паттерны (cart, search) | brand differentiation, art direction |
| 4 | Miller 7±2 | Working memory ~4–7 chunks | navigation items, форма-шаги | data-dense dashboards (chunks ≠ items) |
| 5 | Aesthetic-Usability | Красивое кажется юзабельнее | первое впечатление, marketing | продакшн-аудит usability |
| 6 | Doherty | Реакция системы <400 ms = engagement | loading, AI-инструменты | долгие batch операции (нужны другие паттерны) |
| 7 | Zeigarnik | Незавершённое запоминается | progress bars, draft saved | переборщить = anxiety |
| 8 | Peak-End | Запоминается пик и конец | onboarding, error recovery | равномерно «нормальный» опыт UX |
| 9 | Serial Position | Помнятся первый/последний | menus, onboarding steps | в середине не критичные элементы |
| 10 | Von Restorff | Отличающееся запоминается | CTA, наgrupp | если выделяешь всё — не выделяешь ничего |
| 11 | Parkinson | Работа занимает всё время на неё | sprints, deadlines | не для UX напрямую — для process |
| 12 | Tesler | Сложность нельзя удалить, только перенести | дефолты, smart presets | hide = не значит solve |
| 13 | Postel | Liberal в input, conservative в output | формы (даты, телефон), API | security (нельзя быть liberal в auth) |
| 14 | Pareto | 80% эффекта от 20% причин | feature prioritization | edge cases = 20% юзеров критичны |
| 15 | Goal-Gradient | Ускорение к финишу | progress, gamification | не должно ощущаться манипулятивно |

---

## 3. Подробно по каждому

### 3.1 Fitts's Law (1954)

`T = a + b · log₂(D/W + 1)`, где T — время, D — расстояние, W — размер цели.

**Практика:**
- Минимальный hit-target: 44×44 pt (Apple HIG), 48×48 dp (Material), 24×24 px (WCAG 2.5.8 minimum)
- **Углы и края экрана** — бесконечно большая «эффективная» цель (курсор останавливается)
- macOS меню сверху vs Windows под окном — Apple использует Fitts (бесконечный край)
- Кнопка submit рядом с фокусом последнего поля — короткая дистанция
- Не ставь destructive (Delete) рядом с обычной (Save) — accidental click

**Не применять буквально:**
- В CAD/Figma/IDE — там нужны мелкие precision controls для опытных юзеров
- В data tables — клик по строке не должен требовать pixel-perfect

**Источник:** Paul Fitts, *The Information Capacity of the Human Motor System* (1954).

### 3.2 Hick's Law (Hick-Hyman, 1952)

`RT = b · log₂(n + 1)`. Время решения растёт логарифмически от количества опций.

**Практика:**
- Меню > 7 пунктов — категоризируй
- Onboarding: 1 действие на экран
- Кассы supermarkets имеют 1 lane = быстрый decision (Aldi)
- Stripe checkout: одно поле в фокусе за раз
- Pricing pages с 4+ tiers — добавляй «recommended» badge (срезает выбор)

**Нарушать:**
- Power-user панели (Figma right sidebar) — 30+ контролов ок, потому что юзер expert
- Excel ribbon — категоризация даёт «доступ ко всему» с приемлемым cost
- Dashboards: фильтры визуально много, но используются по 1–2

**Source:** Hick (1952), Hyman (1953).

### 3.3 Jakob's Law (Nielsen, 2000)

«Users spend most of their time on **other** sites. They prefer your site to work the same way as all the other sites they already know.»

**Практика:**
- Логотип слева сверху → click → home
- Cart — иконка корзины top-right в e-commerce
- Hamburger ≡ для mobile menu
- Login top-right в SaaS
- ≡ ≣ ≣ паттерны в формах: email → password → submit

**Нарушать:**
- Когда **дифференциация — ценность** (art direction sites: Bruno Simon, Apple specials)
- Когда стандарт **устарел** (paginate vs infinite scroll, hamburger vs tabs)
- Brand-driven products (Notion sidebar — кастомный, но обучаемый)

**Source:** [Nielsen Norman — Jakob's Law](https://www.nngroup.com/videos/jakobs-law-internet-ux/).

### 3.4 Miller's 7±2 (1956)

Working memory держит ~7 (4–9) элементов одновременно. Часто цитируют **неправильно** — Miller писал про **chunks**, не items.

**Практика:**
- Phone numbers: 555-1234 (chunks) vs 5551234
- Navigation primary: 5–7 пунктов
- Form steps: разбивай на блоки по 3–5 полей
- Password requirements: 4–6 строк, не 12

**Корректировка:** Cowan (2001) — реалистично 4±1 chunks, не 7±2. Используй 4 как target, 7 как absolute max.

**Не путай chunks с items:** dashboard с 50 KPI — ок, если они **сгруппированы** (chunks).

### 3.5 Aesthetic-Usability Effect (Kurosu, Kashimura, 1995)

Юзеры **воспринимают** красивые интерфейсы как более usable, даже если они не usable.

**Практика:**
- First impression в первые 50 ms (Lindgaard 2006) — visual определяет attitude
- Marketing/landing pages — invest в visual heavily
- Onboarding — красиво = forgiving к bugs
- Demo для stakeholders — hi-fi mock получит больше поддержки

**Внимание:**
- В usability test красивый prototype может **скрыть** реальные проблемы — юзеры хвалят aesthetics, не отмечают usability bugs
- Pre-launch audits делать на скучном hi-fi с реальными данными
- Не используй aesthetic как оправдание плохого UX

**Source:** Kurosu, Kashimura (1995); Lindgaard (2006).

### 3.6 Doherty Threshold (IBM, 1982)

Productivity и engagement резко растут когда система отвечает **<400 ms**.

**Практика:**
- Search-as-you-type: debounce <300 ms
- Page transition: целиться <400 ms total perceived
- Skeleton screens вместо spinner — perceived faster
- Optimistic UI: показываешь результат до server confirm
- AI streaming: токены идут по 1 — юзер видит progress, не ждёт «всё»

**Если нельзя <400 ms:**
- Loading >1s → дай feedback (skeleton, progress)
- Loading >10s → дай возможность отменить + estimate
- Background job → email/notification when done

**Source:** Doherty, Thadhani — *The Economic Value of Rapid Response Time* (IBM, 1982).

### 3.7 Zeigarnik Effect (1927)

Незавершённые задачи запоминаются лучше завершённых.

**Практика:**
- Progress indicators («3 of 5 steps») создают completion drive
- Onboarding checklists (Slack, Asana) — incompleteness pulls user back
- Draft auto-save с visible «Draft saved» — даёт permission уйти
- Cart abandonment emails — пользователь помнит unfinished cart
- LinkedIn «profile 75% complete» — классический пример

**Анти-паттерн:**
- Перебор: 12 onboarding шагов = anxiety, dropoff
- Manipulative dark pattern: Duolingo streaks, FOMO

### 3.8 Peak-End Rule (Kahneman, 1993)

Люди оценивают опыт по **пику** (positive или negative) и **концу**, не по среднему.

**Практика:**
- Onboarding: финальный экран — celebration (Duolingo «You're done!», Notion confetti)
- Error recovery: после неудачи дать особенно гладкий следующий шаг
- Checkout: последний экран order confirmation — premium momentum
- Cancellation flow: даже если уходит юзер — не злись, оставь good last impression
- Support chat: end на «is there anything else?» — не abrupt

**Внимание:**
- Не подменяй consistent good UX красивым финалом
- Пик может быть негативным — diagnose worst moment, fix first

**Source:** Kahneman & Tversky.

### 3.9 Serial Position Effect

Первый и последний элемент в списке запоминаются лучше середины (primacy + recency).

**Практика:**
- Navigation: важные пункты — слева/справа, не в середине
- Onboarding: 1-й шаг = «hook», последний = «commit»
- Pricing tiers: 3 plans, ставь «recommended» вторым (anchor) или третьим (recency)
- Search results: первые 3 + последний на странице — запоминаемые позиции
- Settings: важные категории — top + bottom

**Сочетается с:** Von Restorff (выделить middle если нужно)

### 3.10 Von Restorff (Isolation) Effect

Выделяющийся элемент запоминается лучше похожих.

**Практика:**
- Primary CTA — единственный coloured кнопка на экране
- «New» badge на нав-пункте
- Featured product в гриде (border, badge, badge)
- Pricing: «recommended» tier с особым treatment

**Анти-паттерн:**
- 5 «special offers» = ни один не special
- 3 разных CTA — confused юзер
- Если всё выделено = ничего не выделено

### 3.11 Parkinson's Law

«Work expands to fill the time available.»

**Практика для UX:**
- Sprints с tight deadline → выше throughput, фокус на essentials
- Не ставь open-ended deadlines на дизайн-задачи
- Time-box discovery: «2 недели исследования», не «пока не разберёмся»
- Default form expiration / session timeout — юзер заполняет быстрее

Менее прямо UX-закон, больше про process. Но критичный для дизайн-leadership.

### 3.12 Tesler's Law (Law of Conservation of Complexity)

Каждое приложение имеет **минимум inherent complexity**, которую нельзя убрать — только переместить (на dev, на user, на default).

**Практика:**
- Smart defaults — переносишь сложность с user на дизайнера/разработчика
- Date picker — backend парсит «next monday», user не выбирает в календаре
- Stripe Checkout — Stripe берёт complexity, ты sends просто amount + customer
- AI auto-categorize — модель решает, user корректирует
- Progressive disclosure — advanced settings скрыты, не удалены

**Анти-паттерн:**
- «Hide and pray» — спрятал сложность, не обработал → крашит на edge case
- Default plays well для 80%, но 20% не могут override → frustrated power users

**Source:** Larry Tesler (PARC, Apple).

### 3.13 Postel's Law (Robustness Principle)

«Be conservative in what you do, be liberal in what you accept from others.» (RFC 793, 1981)

**Практика для UX:**
- Phone input: принимай `+1 (555) 123-4567`, `5551234567`, `+15551234567` — нормализуй на backend
- Date input: принимай 12/03/2025, 2025-12-03, «tomorrow», «next friday»
- Email: trim spaces, lowercase domain
- Search query: принимай typos, plurals, synonyms (fuzzy match)
- Address: принимай «NYC», «New York City», «New York, NY»

**Где НЕ Postel:**
- **Authentication** — никаких liberal interpretations паролей
- **Money input** — strict format, no ambiguity
- **Security tokens / API keys** — exact match
- В output: всегда canonical format (e.g., E.164 для phone)

### 3.14 Pareto Principle (80/20)

80% эффекта от 20% причин.

**Практика:**
- Feature prioritization — 20% features = 80% usage
- Bug fixing — 20% багов = 80% reports
- Top 20% использования: invest в polish
- Bottom 80%: simplification / removal candidates

**Внимание:**
- 20% **edge cases** могут быть critical 20% юзеров (accessibility — never «80/20»)
- Long tail в B2B SaaS — 20% features удерживают enterprise customers

### 3.15 Goal-Gradient Effect (Hull, 1932)

Чем ближе цель, тем быстрее ускорение к ней.

**Практика:**
- Loyalty cards «buy 10 get 1 free» — выдай pre-stamped 2 «бонусом» (юзер ощущает 8/10 ближе чем 0/10)
- Progress bar: первые шаги длинные, ближе к концу — быстрые
- Onboarding: «You're 80% done!»
- LinkedIn profile completeness — agressive в 70-90% диапазоне

**Манипулятивно если:**
- Fake progress (80% сразу, потом stuck)
- Goal неясный или меняется
- Progress на cancellation flow удерживает против воли

---

## 4. Связанные законы (для дополнительного чтения)

| Закон | Кратко |
|-------|--------|
| **Law of Common Region** | Элементы внутри границы воспринимаются как группа |
| **Law of Proximity (Gestalt)** | Близкие элементы = группа (см. `05_visual_perception_gestalt.md`) |
| **Law of Similarity (Gestalt)** | Похожие = группа |
| **Working Memory Limits (Cowan)** | 4±1 chunks, не 7±2 |
| **Information Foraging (Pirolli)** | Юзер как зверь — ищет info как food, минимизирует cost |
| **Curse of Knowledge** | Эксперт не может думать как новичок — сложно для UX |
| **IKEA Effect** | Юзер ценит то, во что вложил усилие (configurators, custom) |
| **Banner Blindness** | Юзеры игнорируют визуально похожее на ad |
| **Choice Overload (Iyengar, Lepper)** | >24 jam variants → меньше purchases |
| **Cognitive Load (Sweller)** | См. `04_user_psychology.md` |

---

## 5. Как применять на ревью / крите

Чек-лист на любую страницу:

```
☐ Fitts: основные actions ≥44px? Углы экрана использованы?
☐ Hick: количество options на экран ≤ 7? Сгруппированы?
☐ Jakob: стандартные паттерны? Если deviated — оправдано?
☐ Miller: формы по 3–5 полей в чанках? Navigation ≤7?
☐ Aesthetic: визуальное качество соответствует ожиданию бренда?
☐ Doherty: <400 ms feedback на любой interaction?
☐ Zeigarnik: progress visible в long flows?
☐ Peak-End: финальный экран момент celebration?
☐ Serial Position: важные actions — первые/последние?
☐ Von Restorff: один primary CTA, не три?
☐ Tesler: complexity на пользователе или на системе? Обосновано?
☐ Postel: input formats liberal?
```

---

## 6. Где законы конфликтуют (важное senior-знание)

Законы **не** аксиоматическая система — они conflictют. Senior умеет балансировать.

| Конфликт | Контекст |
|----------|----------|
| Hick vs Jakob | Стандарт = 10 пунктов меню, Hick говорит 5–7. Решение: respect стандарт, но добавь search/filter |
| Fitts vs Density | Большие targets vs много info на экран. Решение: дефолтная density + zoom для precision |
| Aesthetic vs Tesler | Красивый минимализм vs скрытая сложность. Решение: progressive disclosure |
| Postel vs Security | Liberal input vs strict auth. Решение: liberal в content, strict в credentials |
| Peak-End vs Honesty | Celebrate finale vs прозрачно показать остатки задач. Решение: celebrate, но без обмана |
| Zeigarnik vs Cognitive Load | Незавершённость удерживает, но создаёт стресс. Решение: дай completion option |

---

## 7. Red flags и частые ошибки

1. **Цитировать Miller 7±2 буквально для items** — он про chunks. Cowan (4±1) ближе к реальности.
2. **«Жёсткое правило» в защиту слабого решения** — «по Hick должно быть 5» при power-user use case.
3. **Игнорировать law когда нужен brand differentiation** — Jakob иногда нарушают сознательно (Apple, Linear).
4. **Aesthetic-Usability как оправдание скрытых проблем** — красивый prototype не панацея.
5. **Все законы сразу = paralysis** — выбирай 3–5 ключевых для конкретной задачи.
6. **Не учитывать пользовательский контекст** — power-user vs novice разные правила.
7. **«Best practice» подход бездумно** — лучшая practice конкретного домена, не универсальная.
8. **Nuance lost** — Postel это RFC, нюансов больше чем «принимай всё».
9. **Confirmation bias использования** — закон применяется чтобы поддержать твоё решение, не проверить его.
10. **Не измерять impact** — применил Doherty, не замерил latency improvement.

---

## 8. Further reading

### Основной ресурс
- **[Laws of UX (lawsofux.com) — Jon Yablonski](https://lawsofux.com)** — каноничный сайт всех законов с примерами. Bookmark обязательно.
- **Jon Yablonski — *Laws of UX* book** (O'Reilly, 2nd ed, 2024, ISBN 978-1098146962) — расширенная версия сайта.

### Книги
- **Daniel Kahneman — *Thinking, Fast and Slow*** (2011, ISBN 978-0374533557) — System 1/2, основа Peak-End и многих cognitive biases.
- **Jeff Johnson — *Designing with the Mind in Mind*** (3rd ed, 2020, ISBN 978-0128182024) — psychology законов в дизайн-контексте.
- **Susan Weinschenk — *100 Things Every Designer Needs to Know About People*** (2nd ed, 2020, ISBN 978-0136746911) — поведение + дизайн.
- **Don Norman — *The Design of Everyday Things*** (2013, ISBN 978-0465050659) — affordances, signifiers, mental models.

### Статьи
- [Nielsen Norman — Jakob's Law](https://www.nngroup.com/articles/jakobs-law-internet-ux/) — про когнитивные ожидания.
- [Nielsen Norman — Doherty Threshold](https://www.nngroup.com/articles/response-times-3-important-limits/) — расширенная версия (0.1s, 1s, 10s).
- [Smashing Magazine — *Designing With Cognitive Load In Mind*](https://www.smashingmagazine.com/2022/03/designing-cognitive-load/) — практически.
- [A List Apart — *Postel's Law in UI Design*](https://alistapart.com/article/postels-law/) — практическое применение.
- [Doherty & Thadhani (IBM, 1982) — *The Economic Value of Rapid Response Time*](https://jlelliotton.blogspot.com/p/the-economic-value-of-rapid-response.html) — оригинал.

### Курсы
- [Interaction Design Foundation — Cognitive Psychology](https://www.interaction-design.org/literature/topics/cognitive-psychology) — академический угол.
- [Coursera — Introduction to Psychology (Yale)](https://www.coursera.org/learn/introduction-psychology) — основа для cognitive bias секции.

---

## Cross-references

- [`04_user_psychology.md`](04_user_psychology.md) — cognitive load, biases, System 1/2, Nielsen heuristics
- [`05_visual_perception_gestalt.md`](05_visual_perception_gestalt.md) — Gestalt-законы (proximity, similarity, и т.д.)
- [`02_design_thinking_frameworks.md`](02_design_thinking_frameworks.md) — где в процессе применять эти законы
- [`../03_ux_design/interaction_patterns.md`](../03_ux_design/interaction_patterns.md) — Jakob's Law materialized в patterns
- [`../03_ux_design/forms_inputs.md`](../03_ux_design/forms_inputs.md) — Postel + Hick + Miller для форм
- [`../11_practice_workflow/design_critique.md`](../11_practice_workflow/design_critique.md) — как использовать законы в крите

---

## Changelog

- **2026-04-20** — initial. 15 законов в депте, conflict-матрица, чек-лист для крита, source-references.
