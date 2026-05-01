# LEARNING_GOALS — бизнес-цели проекта

**As of:** 2026-04-20 (Session 001)

## 1. Основная цель

Переход: **backend-инженер (10 лет)** → **уверенный middle/senior UX/UI designer**.

**Timeline:** 10 недель × 10–12 часов = 100–120 часов (apr 2026 → late jun 2026).

**Success criteria:**
- 3–5 case studies в портфолио
- Собственная мини design-system
- Уверенная работа: Figma + Claude Design + Figma Make
- WCAG 2.1 AA понимание
- Умение объяснять решения на языке UX-принципов

## 2. Что НЕ цель (explicitly)

- **Senior-уровень дизайнера с нуля.** Для этого нужны 1–2 года реальных продуктовых итераций с пользователями.
- **Иллюстрация / моушн / брендинг глубоко** — это отдельные специальности.
- **Профессиональный UX research** — интервью, usability testing как ремесло.
- **Гейм-дизайн, AR/VR, 3D моделирование.**

## 3. Target role — Design Engineer

Ставка сделана на **Design Engineer** как наиболее короткий путь:
- Backend-dev уже имеет code side (React/Tailwind возможен)
- + Figma + design thinking = полноценная роль
- + Claude Code фокус = модерновый DE workflow

**Evidence из market:** Vercel (Rauno Freiberg), Linear, Stripe, Figma — все платят senior+ за DE. Compensation 2026 часто выше pure designer.

## 4. Обучающая философия

Из LEARNING_PATH.md:

1. **Фундамент → практика → AI.** В таком порядке. AI без фундамента = AI slop.
2. **Каждая неделя = конкретный deliverable.** Не чтение в пустоту.
3. **Критика обязательна.** Min раз в 2 недели — внешняя обратная связь.
4. **Копирование → творчество.** Первые 6 недель повторяешь лучшие практики.
5. **Accessibility с дня 1**, не в конце.

## 5. Roadmap/ роль в обучении

**Не обязательное чтение от корки.** Три сценария использования:

1. **Sequential (2–3 недели)** — первое прохождение, от 01 к 11
2. **Per LEARNING_PATH week** — открываешь по мере надобности (mapped в `00_ROADMAP_OVERVIEW.md` секция 6)
3. **Reference when stuck** — Grep по `02_reference/roadmap/` во время задачи

**Плотность 30k строк = ~70 часов чтения.** Плюс практика параллельно.

## 6. Внешние ресурсы (закупки/подписки)

Подтверждённые apr 2026:

| Item | Cost | When |
|------|------|------|
| Refactoring UI (книга + видео) | ~$129 one-time | week 1 |
| Claude Pro | $20/мес | идёт |
| Figma Pro | $16/мес | с week 5 (для Figma Make) |
| Google Stitch | free | с week 7 |
| ADPList 1:1 menthor | free | с week 1 |
| Freelance designer 1:1 review | $50–100/час | каждые 2 недели |
| Mobbin | $25/мес | с week 1 |
| Designcode.io (optional) | ~$240/год | — |

**Total monthly:** ~$60 steady + ~$130 one-time + $50–100/2 weeks для critique.

## 7. Artefacts после 10 недель

### Portfolio deliverables (per LEARNING_PATH)
- Week 1–2: Figma-файл 3 экрана before/after redesign
- Week 3–4: 3 варианта landing на одну идею
- Week 5–6: Мини design-system + проект на её базе
- Week 7–8: 5–7 экранов с user journey + a11y checklist
- Week 9–10: **Capstone** — полный продукт + code prototype + case study (1500 слов)

### Knowledge base
- Транскрипты 16 видео (`raw/*.txt`)
- Extracted KB (`knowledge_base/{CONCEPTS,OPINIONS,WORKFLOWS,PROMPTS,TOOLS}_ALL.md`)
- Per-video summaries

### Skills на выходе
- Figma Auto Layout + Variables + Components + Dev Mode
- Design tokens (primitive → semantic → component)
- WCAG 2.1 AA audit
- Claude Design + Figma Make + Stitch workflow integration
- Case study writing

## 8. Как проект измеряет прогресс

**Не абстрактная оценка.** Конкретные артефакты:

- Portfolio **доступен публично** (Read.cv / личный сайт) к week 10
- Capstone **case study** прошёл внешнее review (ADPList + freelance designer)
- Self-check из LEARNING_PATH weekly пройден
- Hiring: 1–2 design-команды дали interview к 12-й неделе (optional proof)

## 9. Post-10-weeks direction

Что дальше (обсуждается):

### Variant A: Design Engineer track
- Деплой портфолио как site (Next.js / Astro)
- Контрибуции в OSS design systems (shadcn, Radix)
- Target compensation: $120–180k как Design Engineer в fully-remote

### Variant B: Pure Product Designer
- Более длинный путь, меньше code
- Портфолио на Read.cv / Notion
- 6–12 мес middle → senior loop через реальные продукты

### Variant C: Hybrid (лид гибридной команды)
- 1–2 года maintain обе роли
- Senior DE → Head of Design Systems

Проект сам не решает — даёт инструменты для выбора на основе опыта 10 недель.

## 10. Risk / mitigation

| Risk | Mitigation |
|------|-----------|
| Теория без практики | Deliverable каждую неделю обязателен |
| Self-taught blind spots | ADPList + freelancer review каждые 2 недели |
| AI-зависимость | Weeks 1–4 без AI вообще, foundation first |
| Burnout | 10–12 ч/нед floor, не 20+ |
| Плато после 10 недель | Capstone = portfolio-ready, продолжение через реальные проекты |

## Cross-references
- `../architecture/PROJECT_STRUCTURE.md` — как структура поддерживает эту цель
- `../architecture/ROADMAP_INVENTORY.md` — content matchmaking с планом
- `../../../.claude/rules/04-user-profile.md` — кто пользователь

## Changelog
- 2026-04-20 — создан при онбординге (Session 001) на основе LEARNING_PATH.md
