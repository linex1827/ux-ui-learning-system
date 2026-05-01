# LEARNING_PATH: Backend Dev → уверенный Middle UX/UI Designer

> **Цель:** из backend-инженера без дизайн-знаний — в middle-дизайнера, способного самостоятельно проектировать продукты с AI-инструментами.
> **Срок:** 10 недель × 10–12 часов = ~100–120 часов.
> **Результат к 10-й неделе:** 3–5 проектов в портфолио, собственная мини design-system, уверенная работа в Figma + Claude Design/Figma Make, понимание UX-принципов и accessibility.

---

## 0. Честная постановка

### Что этот план даст
- Умение **распознавать**, что хороший дизайн vs плохой (taste)
- Умение **объяснять решения** на языке UX-принципов
- Умение собрать **работающий и красивый** продукт middle-уровня с нуля
- Умение **использовать AI-инструменты как ускоритель**, а не подпорку

### Что НЕ даст
- Сениор-уровень (для этого нужны реальные продуктовые проекты с пользователями и 1–2 года итераций)
- Иллюстрацию / моушн / брендинг глубоко (это отдельные специальности)
- Полноценный UX research (интервью, usability-тестирование как ремесло)

### Принципы плана

1. **Фундамент → практика → AI-инструменты.** В таком порядке, не наоборот. AI без фундамента — «AI slop».
2. **Каждая неделя = конкретный deliverable.** Не читаешь в пустоту.
3. **Критика обязательна.** Сам себе не мэтч. Минимум раз в 2 недели — внешняя обратная связь.
4. **Копирование перед творчеством.** Первые 6 недель — повторяешь лучшие практики, не изобретаешь.
5. **Accessibility с 1-го дня**, не в конце. Иначе переделывать всё.

### Time budget — реалистично

| Активность | Часов/неделю |
|---|---|
| Чтение / видео / курсы | 3–4 |
| Практика (проекты, экраны) | 4–5 |
| Daily habits (Mobbin/Dribbble) | 2–3 (по 20–30 мин/день) |
| Критика + правки | 1 |
| **Итого** | **10–12** |

Меньше 8 часов/нед → растянется на 15+ недель, потеряешь momentum. Больше 15 — burnout через месяц.

---

## 1. Стек обязательных ресурсов

### Книги (prioritized)

| # | Книга | Автор | Зачем | Где |
|---|-------|-------|-------|------|
| 1 | **Refactoring UI** | Adam Wathan + Steve Schoger | Самая быстрая конверсия developer → «делаю не страшно» | [refactoringui.com](https://www.refactoringui.com/) (~$129) |
| 2 | **Don't Make Me Think (3rd)** | Steve Krug | UX здравый смысл за 3 часа чтения | Любой книжный |
| 3 | **The Design of Everyday Things** | Don Norman | Ментальные модели, affordances | Любой книжный |
| 4 | **100 Things Every Designer Needs to Know** | Susan Weinschenk | Психология пользователя, цифры и факты | Любой книжный |
| 5 | **Shape Up** (бесплатно) | Ryan Singer (Basecamp) | Продуктовое мышление | [basecamp.com/shapeup](https://basecamp.com/shapeup) |

### Guidelines (читать как референс, не от корки)

- [Apple Human Interface Guidelines (HIG)](https://developer.apple.com/design/human-interface-guidelines) — для iOS/macOS паттернов
- [Material Design 3](https://m3.material.io/) — для Android/веба
- [Shadcn/ui docs](https://ui.shadcn.com/) — практичные компоненты (код + дизайн)

### Онлайн-ресурсы (high-signal)

- [Laws of UX](https://lawsofux.com/) — все психологические законы с примерами
- [Nielsen Norman Group — 10 Usability Heuristics](https://www.nngroup.com/articles/ten-usability-heuristics/)
- [Butterick's Practical Typography](https://practicaltypography.com/) (бесплатно, глубокая типографика)
- [Refactoring UI (YouTube channel)](https://www.youtube.com/@refactoringui) — короткие видео
- [Designcode.io](https://designcode.io/) — Meng To, практические курсы Figma (~$240/год)

### Референсные галереи (daily habit)

- [Mobbin](https://mobbin.com/) — **обязательно**, реальные паттерны iOS/Android/Web ($25/мес)
- [Dribbble](https://dribbble.com/) — визуал (осторожно: многие работы нефункциональны)
- [Collect UI](https://collectui.com/) — ежедневная подборка
- [Page Flows](https://pageflows.com/) — реальные пользовательские flow
- [Footer](https://footer.design/), [Call to Inspiration](https://www.calltoinspiration.com/) — узкие темы

### Communities / обратная связь

- [ADPList](https://adplist.org/) — **бесплатные 1:1 с дизайнерами-менторами** (главное открытие для самоучек)
- [Designer Hangout (Slack)](https://designerhangout.co/) — запросить инвайт
- [Reddit r/UI_Design, r/UXDesign](https://www.reddit.com/r/UI_Design/) — осторожно с качеством фидбека
- Дизайнер-фрилансер на часовой ревью раз в 2 недели ($50–100/час) — окупается × 10

### Инструменты

- **Figma** (Free / Starter) — пока хватит Free
- **Claude Pro $20** — для Claude Design, Skills
- **Figma Make** — с Pro $16/мес (добавить в 5-й неделе)
- **Google Stitch** — бесплатно, эксперименты с ideation

---

## 2. 10-недельный план

Каждая неделя имеет: **Goal** → **Read/Watch** → **Practice** → **Deliverable** → **Self-check**.

---

### WEEK 1–2 — Visual Fundamentals

**Goal:** Перестать делать страшные интерфейсы. Научиться видеть hierarchy, spacing, contrast.

**Read:**
- Refactoring UI — гл. 1–5 (Starting from scratch, Hierarchy, Layout & spacing, Designing text, Working with color)

**Watch:**
- [Refactoring UI YouTube — all design tips playlist](https://www.youtube.com/@refactoringui)
- **Из твоих 16 видео — пока НЕ смотришь.** Это было бы AI-слой без фундамента.

**Practice (обязательно):**
1. Перерисовать 10 кнопок и 10 форм с реальных приложений в Figma — **не придумывая**, просто копируя.
2. Редизайн одного экрана своего backend-проекта (dashboard / settings / auth). Сравнить «до / после».
3. Ежедневно: 20 мин Mobbin — выбирать категорию и изучать 10 паттернов.

**Deliverable:** Figma-файл с 3 экранами «до / после» редизайна.

**Self-check:**
- [ ] Могу объяснить принцип «contrast, repetition, alignment, proximity» (CRAP)
- [ ] Понимаю зачем 8px baseline grid
- [ ] Знаю разницу между primary / secondary / tertiary text
- [ ] Умею выбрать font-pair и размер
- [ ] Получил первую обратную связь (ADPList или фрилансер)

---

### WEEK 3–4 — Typography, Color, Layout

**Goal:** Перестать делать банальный дизайн. Освоить типографику и цвет на уровне осознанности.

**Read:**
- Refactoring UI — гл. 6–9 (Creating depth, Working with images, Finishing touches, Accessibility basics)
- Butterick's Practical Typography — [Summary of key rules](https://practicaltypography.com/summary-of-key-rules.html) + главы Type composition и Text formatting
- [Refactoring UI: Color palette creation](https://www.youtube.com/watch?v=dxh-WGuk-qY)

**Watch:** начинаем с твоих 16 видео:
- Видео 4 (`1ClbYm_mgpk`) — "AI Tools for UX Designers: Complete 2026 Workflow" — **обзорное, для контекста**
- Видео 10 (`IICzWZjEZtQ`) — "2 Biggest Ways my UI/UX Workflow has Changed" — **как изменился подход с AI**

**Practice:**
1. Подобрать 5 color palette под 5 разных бренд-характеров (energetic / trustworthy / premium / playful / minimal). С обоснованием.
2. Собрать 10 вариантов одного и того же hero-сечения (только через типографику и space, без иллюстраций).
3. Ежедневно: 30 мин Mobbin + 10 мин «type pairing» на [fontpair.co](https://fontpair.co/).

**Deliverable:** Моё первое «design explorations» — Figma-файл с 3 вариантами landing page на одну идею, с разной типографикой и цветом.

**Self-check:**
- [ ] Умею собрать осмысленную color palette с 10 оттенками (не просто из генератора)
- [ ] Знаю, что такое optical alignment, leading, tracking, x-height
- [ ] Понимаю, почему ≤3 семейства шрифтов на проект
- [ ] Понимаю контраст по WCAG (4.5:1 для body)
- [ ] Готов показать свои работы на ADPList для ревью

---

### WEEK 5–6 — Design Systems + Components

**Goal:** Научиться масштабировать. Перестать каждый раз изобретать кнопку.

**Read:**
- Refactoring UI — Component design principles
- [Material Design 3 — Foundations](https://m3.material.io/foundations) (design tokens)
- [Shadcn/ui docs](https://ui.shadcn.com/docs/components/accordion) — как построен typical component set
- [Atomic Design by Brad Frost](https://atomicdesign.bradfrost.com/chapter-2/) (гл. 2 — обязательно)

**Watch — из твоих 16:**
- Видео 3 (`GcNwDqqoafo`) — "The Ultimate AI Design Workflow" — фокус: как AI встраивается в workflow
- Видео 7 (`wIAiRK5s1Wk`) — "UX Pilot Demo" — первый AI-инструмент в деле
- Видео 13 (`Dei-1TQJLLo`) — "Ultimate AI UX/UI Tricks"

**Practice:**
1. Собрать свою **mini design system** в Figma:
   - Colors (primitives + semantic tokens: primary / danger / success / info + surface / text / border tiers)
   - Typography scale (H1–H6, body, small, caption)
   - Spacing scale (4, 8, 12, 16, 24, 32, 48, 64)
   - Core components: Button (4 variants × 3 sizes × 5 states), Input, Select, Checkbox, Modal, Card, Navigation
2. Использовать её на новом проекте (landing + 3 экрана dashboard).
3. Начать использовать **Claude Skills** — установи `frontend-design` скилл и прогони 3 экрана через него.

**Deliverable:** Мини-DS в Figma + проект, построенный на её основе.

**Self-check:**
- [ ] У меня есть живой design token layer (colors / typography / spacing)
- [ ] Компоненты имеют auto-layout и variants
- [ ] Я понимаю разницу primitive token vs semantic token
- [ ] Использую Figma Variables
- [ ] Первый раз пропустил работу через AI и остался доволен

---

### WEEK 7–8 — UX Flow + Accessibility + AI Integration

**Goal:** Научиться проектировать **процесс**, не экраны. Полная интеграция AI в daily flow.

**Read:**
- Don't Make Me Think — целиком (3–4 часа)
- [Nielsen 10 Heuristics](https://www.nngroup.com/articles/ten-usability-heuristics/) — разобрать каждую на примерах
- [A11y Project — Checklist](https://www.a11yproject.com/checklist/) — WCAG 2.1 AA
- [Information Architecture Basics (NNG)](https://www.nngroup.com/articles/ia-study-guide/)
- Laws of UX — топ-10 законов подробно

**Watch — из твоих 16:**
- Видео 0 priority (`3mMPtWjlefM`) — "Vibe Design: Figma + OpenAI Codex" — **главное видео, смотреть внимательно**
- Видео 5 (`JMQ0X_si144`) — "Design with Claude Code: Designer's Guide"
- Видео 6 (`xYv4_cTOSNM`) — "INSANE Claude Design Websites"
- Видео 2 (`JkuHKE_jfeI`) — "Expert UX/UI Designer Using AI - FULL WORKFLOW"
- Видео 8 (`Lk0FwLbkw5I`) — "Top 3 AI Models for UI/UX Design"

**Practice:**
1. Выбрать реальный продукт (свой backend или чужое приложение). Составить:
   - User flow diagram (FigJam)
   - Information architecture (sitemap)
   - 3 end-to-end юзер-сценария
2. Спроектировать 5–7 экранов для одного сценария — **с учётом edge cases** (error, empty, loading, success, 0-state).
3. Прогнать через accessibility audit (через Claude Design plugin `claude.com/plugins/design` + вручную по чеклисту).
4. Установить **Figma Make**, попробовать prompt-to-prototype на своём проекте.
5. Попробовать **Google Stitch** для быстрой идеации.

**Deliverable:** Полноценный flow (5–7 экранов) с user journey + a11y-чеклистом + версия сгенерированная через Figma Make для сравнения.

**Self-check:**
- [ ] Могу нарисовать user flow для произвольной задачи
- [ ] Понимаю разницу IA / navigation / user flow
- [ ] Знаю 10 heuristics Nielsen наизусть
- [ ] Прохожу a11y-чеклист для WCAG 2.1 AA на своём проекте
- [ ] Использую Claude Design и Figma Make ежедневно
- [ ] Получил серьёзную критику от middle/senior-designer

---

### WEEK 9–10 — Capstone Project

**Goal:** Сделать реальный продукт-портфолио уровня middle.

**Watch — из твоих 16 (оставшиеся):**
- Видео 11 (`dBFOLQf4JsA`) — "New AI UX/UI Tools"
- Видео 12 (`19bVwESg7TU`) — "Design App UI in 6 Minutes"
- Видео 14 (`wb44fMU6SIM`) — "AI Design Review"
- Видео 15 (`FDPyLP6D-cs`) — "UX Pilot + Figma"
- Видео 16 (`11ixIV656X0`) — "New UX/UI Tools"
- Видео 9 (`aYjKZS9WD7w`) — "Generate UI Designs Faster"

**Practice — the Capstone:**

Выбрать реальную задачу (твой backend-проект, идея MVP, редизайн публичного продукта) и пройти полный цикл:

1. **Discovery** (1 день)
   - Бриф на 1 страницу: audience, problem, success criteria
   - 3–5 компетеров изучить (Mobbin + их сайты)
2. **IA + flow** (1 день)
   - Sitemap + 3 core user flows
3. **Wireframes** (2 дня) — низкой fidelity
   - Generated через Stitch + Claude Design — идеация
   - Доработка вручную в Figma
4. **High-fidelity** (3 дня)
   - На основе собственного DS (week 5–6)
   - Минимум 8 экранов с edge-states
   - Accessibility pass
5. **Prototype** (1 день)
   - Интерактивный прототип в Figma
   - + Figma Make версия (code prototype)
6. **Design review** (1 день)
   - Через Claude Design plugin (critique)
   - + внешний middle/senior ревьюер с ADPList
7. **Case study** (1 день)
   - Напиши разбор решений на 1500 слов: problem → research → exploration → decisions → learnings
   - Это ключевой артефакт портфолио — не файл, а история решений

**Deliverable:** 1 capstone-проект — Figma-файл + код-прототип + case study.

**Self-check:**
- [ ] Могу рассказать о проекте 10 минут без запинки: problem → decision → tradeoff
- [ ] Мой DS переиспользовался без переработки
- [ ] Есть a11y-отчёт
- [ ] Случайный developer может посмотреть и **понять** экраны без объяснений
- [ ] Готов постить в Dribbble/Read.cv без стыда

---

## 3. Daily Habits (параллельно всему плану)

| Habit | Время | Когда |
|-------|-------|-------|
| Mobbin — 20 мин выбранной категории | 20 мин | Утро, 6 дней/нед |
| Dribbble — просмотр 30 shot-ов с разбором (не просто scroll) | 15 мин | Перед сном, ежедневно |
| 1 редизайн кнопки/экрана | 20 мин | Любое время, 3 раза/нед |
| Запись в design journal (чему научился) | 5 мин | Конец дня, ежедневно |

Общий daily overhead: ~45 мин/день × 6 = **~4.5 ч/нед** (входит в 10–12 ч бюджета).

---

## 4. Критика — НЕ пропускать

Критика — главный рычаг обучения. Сам себе не мэтч.

### Каналы (в порядке доступности)

1. **ADPList** — [бесплатные менторы](https://adplist.org/). Бронировать раз в 2 недели. 30 мин на вид — цель: не «научи меня», а «раздолби мой конкретный экран».
2. **Reddit /r/UI_Design** — для критики работ (качество фидбека разное, но стабильно).
3. **Dribbble feedback requests** — некоторые дизайнеры дают разбор за Dribbble invite.
4. **Фрилансер на $50–100/час** — раз в месяц, целенаправленная правка и code review твоих макетов. Окупается быстрее книг.
5. **Design critique Slack-группы** — Designer Hangout, Women Talk Design, UX Mastery.
6. **AI как 2nd pair of eyes** — Claude Design plugin с промптом "Critique this screen on hierarchy, spacing, contrast, a11y" — хорошо для 3rd draft, не для final.

---

## 5. AI-инструменты — когда подключать

| Неделя | Что пробовать | Зачем |
|--------|---------------|-------|
| 1–2 | **Ничего**. Только Figma. | Чистый фундамент |
| 3–4 | ChatGPT для idea generation; Claude для анализа пользовательских отзывов | Начать видеть AI как research-партнёра |
| 5–6 | **Claude Skills** (`frontend-design`, `UI/UX Pro Max`); прогнать экран через Claude Code | Первый раз увидеть разницу с/без Skills |
| 7–8 | **Claude Design** для критики и a11y-аудита; **Figma Make** для prompt-to-prototype; **Google Stitch** для ideation | Интеграция AI в daily flow |
| 9–10 | **Полный стек**: Stitch (ideation) → Figma (polish) → Claude Design (critique) → Figma Make (live prototype) → Claude Code (handoff) | Capstone через продакшн-пайплайн |

Критично: **Не запускай AI-инструменты в неделях 1–4.** Иначе будешь копировать AI-паттерны без понимания.

---

## 6. Self-assessment milestones

### После 2 недель — ты уверен, если:
- Не боишься открыть Figma и начать
- Знаешь CRAP-принципы
- Имеешь 3 редизайна «до / после»

### После 4 недель — ты уверен, если:
- Подбираешь color palette осознанно
- Читаешь dribbble shot и видишь типографические ошибки
- Получил первую внешнюю критику

### После 6 недель — ты уверен, если:
- У тебя работает мини-DS
- Понимаешь Figma Variables и component variants
- Первый раз прогнал работу через Claude Skills и оценил результат

### После 8 недель — ты уверен, если:
- Рисуешь user flow без замечаний
- Проходишь a11y-чеклист без посторонней помощи
- Claude Design и Figma Make — ежедневные инструменты

### После 10 недель — ты middle, если:
- Твой capstone выглядит как работа middle-дизайнера (судит ADPList ментор, не ты)
- У тебя есть case study, которую не стыдно отправить работодателю
- Ты можешь взять произвольный UX-бриф и построить решение за 3–5 дней

---

## 7. Red flags — знаки, что идёшь неправильно

1. **«AI сделает за меня»** — stop. AI даёт slop без фундамента.
2. **«Сначала дизайн, потом accessibility»** — нет. Контраст и focus states закладываются с 1-го дня.
3. **«20 экранов за неделю без критики»** — количество без фидбека не конвертируется в навык.
4. **«Копирую Dribbble без понимания»** — не «что», а «почему» это работает.
5. **«Пропускаю типографику, я же не дизайнер-полиграфист»** — 70% хорошего UI = типографика.
6. **«Собственный стиль сразу»** — первые 6 недель копируешь лучшие практики; свой стиль появляется после.
7. **«Sequencing: сначала книги, потом практика»** — НЕТ, параллельно с первого дня.
8. **«Работа не готова пока не идеальна»** — показывай в состоянии 70%, получай фидбек, улучшай.

---

## 8. Портфолио к концу 10 недель — минимум

1. **Capstone project** с case study на 1500 слов
2. **Мини design system** в Figma (публично доступна как community file)
3. **2–3 редизайна** (до/после) реальных продуктов
4. **1 AI-powered case study** — как ты использовал Claude Design/Figma Make/Stitch и почему
5. Опционально: Read.cv или Notion-сайт-портфолио

Этого достаточно, чтобы:
- Брать freelance-работу
- Претендовать на junior/middle-дизайн позиции
- Получить внутренний tramsfer из backend в product team
- Делать MVP для стартапа самостоятельно

---

## 9. Что дальше после 10 недель

Если цель — сениор:
- **Год 1 (после плана):** 3–5 реальных продуктов с пользователями (стартап / freelance / свой MVP)
- **Год 2:** глубинные специализации — design systems engineering, UX research, interaction design, brand
- **Год 3+:** сениор = не только делать, но и **обучать других** + принимать продуктовые решения

AI-инструменты эволюционируют каждые 3–6 месяцев. Раз в квартал — пересматривать стек (обновлять мой `research/*.md` через агентов).

---

## 10. Связанные документы

- `PLAN.md` — технический пайплайн извлечения знаний из 16 видео (встроен в недели 3–10)
- `research/figma_ai_suite.md` — Figma AI / Make / Design Generator
- `research/claude_ecosystem.md` — Claude Design + Skills
- `research/google_stitch.md` — Google Stitch
- `research/video_understanding.md` — как извлекать знания из видео
- `research/asr_landscape.md` — инструменты транскрибации

---

## Changelog
- **2026-04-20** — создан на базе обсуждения с целью перевести backend-разработчика на уровень middle-дизайнера за 10 недель. Центральная идея: фундамент → практика → AI-инструменты в правильном порядке, не наоборот.
