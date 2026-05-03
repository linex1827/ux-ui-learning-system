# Google Stitch — глубокое исследование (апрель 2026)

> Источник: research-агент, 2026-04-20.

## 1. Что это
Экспериментальный инструмент Google Labs: текстовые промпты, скетчи и скриншоты → UI-макеты + фронтенд-код на Gemini, экспорт в Figma и ряд фреймворков ([Google Dev Blog](https://developers.googleblog.com/stitch-a-new-way-to-design-uis/)).

## 2. История

### Публичный запуск
Google I/O **20 мая 2025** — новый эксперимент Google Labs на Gemini 2.5 Pro ([Google Dev Blog](https://developers.googleblog.com/stitch-a-new-way-to-design-uis/)).

### Связь с Galileo AI
**Прямой наследник.** Google приобрёл Galileo AI в мае 2025. Основатель Arnaud Benard (X, 20.05.2025): «Galileo AI has been acquired by Google. We launched today the next generation of our product, powered by Gemini: Stitch» ([X](https://x.com/arnaudai/status/1924942577545195982)). Старый домен Galileo AI редиректит на Stitch; 30-дневная миграция ([Gapsy Studio](https://gapsystudio.com/blog/galileo-ai-design/)).

### Ключевые изменения 2025–2026
- **Май 2025:** запуск на Gemini 2.5 Pro, single-screen gen, paste-to-Figma, theme selector, chat-refine
- **Декабрь 2025:** Gemini 3 + **Prototypes** (связывание экранов) ([Google Blog](https://blog.google/technology/google-labs/stitch-gemini-3/))
- **18–19 марта 2026 (Stitch 2.0):** AI-native infinite canvas, мульти-экранная генерация (до 5 связанных), **Voice Canvas**, Agent Manager, DESIGN.md, MCP server, экспорт в AI Studio и Antigravity ([Google Blog](https://blog.google/innovation-and-ai/models-and-research/google-labs/stitch-ai-ui-design/), [Neowin](https://www.neowin.net/news/google-updates-stitch-with-vibe-design-and-infinite-ai-canvas/))

**19 марта 2026** — акции Figma упали на ~8.8% за день после анонса ([Medium, Alex P.](https://medium.com/@0xmega/google-stitch-tutorial-2026-the-tool-that-made-figmas-stock-drop-10-in-a-day-7a051b77a591)).

## 3. Статус апрель 2026
- Google Labs experiment, **бесплатно**, не GA
- Прогноз аналитиков — выход из Labs Q4 2026 ([NxCode](https://www.nxcode.io/resources/news/google-stitch-pricing-plans-complete-guide-2026))
- Доступ: Google-аккаунт, веб, без установки
- **География:** "Sorry, Stitch is unavailable" в ряде регионов ([Google AI forum](https://discuss.ai.google.dev/t/stitch-is-unavailable/87225/87)). По РФ/СНГ официальных данных нет; гайды рекомендуют VPN ([Medium ekstremac](https://ekstremac.medium.com/how-to-access-google-stitch-from-restricted-regions-19139d5ae3a5))

## 4. Фичи

| Фича | Статус |
|---|---|
| Генерация UI из текста | Да |
| Image input (скриншот/реф) | Да |
| Редактирование в чате / theme | Да (цвета, радиусы, типографика) |
| Выделение элемента и правка | **Ограниченно** — только регенерация |
| Hierarchy/flows | Да, с декабря 2025 (Prototypes); март 2026 — до 5 связанных экранов |
| Voice Canvas (голос) | Да (март 2026) |
| Экспорт в Figma | Да, плагин, сохраняет auto-layout, слои |
| Экспорт кода | HTML/CSS, Tailwind, JSX/React; ~7 фреймворков после 2026 update |
| Flutter | Через MCP + Antigravity |
| Jetpack Compose / Kotlin | Нет данных |
| Design system | DESIGN.md + URL-импорт + MCP |
| Real-time collaboration | Нет |

## 5. Модель
Две Gemini-модели:
- **Standard:** Gemini 3.0 Flash (or 2.5 Flash fallback) — 350 ген/мес
- **Experimental/Pro:** Gemini 3.0 Pro (or 2.5 Pro) — 200 ген/мес

Собственной специализированной модели нет ([NxCode pricing](https://www.nxcode.io/resources/news/google-stitch-pricing-plans-complete-guide-2026)).

## 6. Цена
**Полностью бесплатно.** Нет платных тарифов, нет карты. Лимиты: 350 Flash + 200 Pro = 550 ген/мес. Multi-screen (5 экранов) = 1 генерация. Enterprise-тарифа на апрель 2026 нет. Прогноз: $10–15/мес после выхода из Labs.

## 7. Ограничения по отзывам

- **Accessibility:** «many designs struggled to meet even basic accessibility requirements — color contrast, touch target sizes» ([LogRocket](https://blog.logrocket.com/ux-design/i-tried-google-stitch-heres-what-i-loved-hated/))
- **Повторяемость макетов:** похожие layout-структуры «with minor variations»
- **Нет точечного редактирования** элементов ([Moda review](https://moda.app/blog/google-stitch-review))
- **Static, non-responsive** — базовые макеты не адаптивны
- **Несогласованность navigation** между экранами в multi-screen
- **Нет real-time collaboration**, нет продвинутого prototyping/анимаций
- **Figma export недоступен в Experimental mode** на часть 2025 (часть устранена, но полной консистентности нет) ([UX Planet](https://uxplanet.org/google-stitch-for-ui-design-544cf8b42d52))
- **Нет upgrade-пути** при исчерпании лимита — ждать новый месяц
- **Отсутствие видимости действий агента** — меняет без уточнений ([Product Hunt](https://www.producthunt.com/products/stitch-by-google))

## 8. Цитаты

1. Arnaud Benard (бывший CEO Galileo AI): о сделке — см. выше
2. Product Hunt: «I never imagined front-end designs like this were possible. Two years ago, I'd hire Figma designers, and projects would drag for a month. Now — under a minute» ([PH](https://www.producthunt.com/products/stitch-by-google))
3. iOS-инженер на PH: «lack of visibility into what Stitch is doing... starts making changes without confirming»
4. Mangal (PH, Stitch 2.0): «The MCP export feature actually changes the workflow — it's a full handoff pipeline»
5. LogRocket: «[Stitch] would almost certainly result in a product riddled with usability issues [if used without a designer]»
6. UX Planet: «In Experimental Mode where you can reference from images, Figma export isn't supported»

## 9. Сравнение Stitch vs Figma Make vs Claude Design vs v0

| Метрика | Google Stitch | Figma Make | Claude Design | v0 |
|---|---|---|---|---|
| Запуск | I/O май 2025 | июль 2025 | 17.04.2026 | 2023 |
| Модель | Gemini 3.0 Flash/Pro | Figma AI (Claude 4.6 / Gemini 3) | Claude Opus 4.7 | Proprietary v0 |
| Цена | **Free** (550/мес) | $16–$90 Full seat + credits | В подписке Pro/Max/Team | Free $5 / Team $30 |
| Output | UI + frontend-код | React прототип + Supabase | Дизайны / прототипы / слайды | Production React + shadcn |
| Экспорт | Figma, HTML, Tailwind, JSX; Flutter через MCP | Код через MCP | PDF/URL/PPTX → Canva | Deploy на Vercel |
| Design system | DESIGN.md + URL + MCP | Team Libraries (полноценно) | Авто из codebase | shadcn/ui |
| Multi-screen | Да, до 5 + infinite canvas | Да | Да | Ограниченно |
| Real-time collab | Нет | Native | Через ссылку | Через Vercel |

## 10. Где Stitch выигрывает

- **Speed from idea to clickable prototype** — минуты, бесплатно
- **Multi-screen flow** за одну генерацию
- **Google ecosystem:** Stitch MCP → Antigravity + AI Studio + Firebase, Flutter/Android
- **Цена = 0.** Команда 20 человек: ~$13 200/год экономии vs Figma

## 11. Где проигрывает

- **Figma-native workflow** — нет pixel-perfect правки, variants, constraints, auto-layout операторов
- **Fine-tuning существующих Figma-файлов** — только через DESIGN.md + URL-импорт
- **Design system consistency** — нет component naming, не применяет brand guidelines автоматически
- **Production-readiness кода** — v0 деплоит напрямую, Stitch нет: «Stitch is a design tool. v0 is a builder»
- **Accessibility и детализация** — см. LogRocket

## 12. Оценка ускорения

Жёстких бенчмарков Google не публикует. Пользовательские оценки:

| Задача | Ручной в Figma | Stitch | Экономия |
|---|---|---|---|
| 3–5 макетов главных экранов | 4–8 ч | 2–5 мин | **10–20×** |
| Multi-screen flow (5 + связи) | 2–4 ч | ~30 с + 10–20 мин правок | **5–10×** |
| Вариации стиля (темы) | 30–60 мин/вариант | 5–15 с/вариант | **100×+** |
| Handoff → dev | 3–6 ч | десятки минут (через MCP → Antigravity) | **5–10×** |
| Pixel-perfect + a11y | — | часто медленнее | ← |

## 13. Сценарии применения в workflow

1. **Ideation (0→1):** Stitch primary — 10 концептов/час vs день
2. **Discovery (1→10):** Stitch + paste-to-Figma → ручные правки в Figma
3. **Production (10→100):** Figma основной; Claude Design для client-deliverables в PPTX/PDF
4. **Dev-handoff Android/Flutter:** Stitch → MCP → Antigravity → Flutter
5. **Dev-handoff React/Next.js:** Stitch мокап → v0 production + deploy

## Итог
Stitch апрель 2026 — лучший бесплатный AI-спринтер для раннего этапа и handoff в Google-стек. Не замена Figma для production, не замена v0 для deploy-ready. На «идея → кликабельный прототип» — **5–20× ускорение** по отзывам. Главные риски: a11y, отсутствие платного tier для roadmap, региональная блокировка.
