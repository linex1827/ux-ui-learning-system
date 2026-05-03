# Figma AI Suite — глубокое исследование (апрель 2026)

> Источник: research-агент, 2026-04-20. Все факты сопровождаются URL.

## 1. Figma AI (общий хаб) — https://www.figma.com/ai/

**Что это.** Зонтичный бренд и маркетинговая страница для всего набора AI-возможностей Figma (image-инструменты, auto-rename, First Draft, FigJam AI, MCP-сервер, интеграция с Make), не отдельный продукт ([Figma AI главная](https://www.figma.com/ai/)).

**История релиза.**
- Config 2024 — анонс Make Designs, First Draft, auto-rename, auto auto-layout ([Config 2024 обзор](https://noughtsandones.com/blogs/news/figma-config-2024)).
- Июль 2024 — Make Designs на паузе после твита Andy Allen о копии Apple Weather ([AppleInsider](https://appleinsider.com/articles/24/07/07/figma-disables-ai-powered-make-design-feature-after-weather-app-rip-off)).
- Config 2025 (7 мая 2025) — возвращение под зонтиком Figma AI с Make, Sites, Draw, Buzz ([Config 2025](https://help.figma.com/hc/en-us/articles/30965205437975-What-s-new-from-Config-2025)).
- 24 июля 2025 — Figma Make GA + система AI-кредитов ([GA blog](https://www.figma.com/blog/figma-make-general-availability/)).
- 18 марта 2026 — жёсткий энфорсмент AI-кредитов для Full seats ([AI credits update](https://forum.figma.com/product-updates-3/ai-credits-update-new-purchasing-options-and-enforcement-on-march-18-51782)).

**Статус апрель 2026.** GA (MCP — open beta с марта 2026). Доступен на всех платных планах ([Plans & Pricing](https://www.figma.com/pricing/)).

**Ключевые фичи:**
- **Rename layers with AI** — контекстное ([docs](https://help.figma.com/hc/en-us/articles/24004711129879-Rename-layers-with-AI)).
- **First Draft** — идея → макет за минуты.
- **AI image tools** (Expand, Erase, Isolate, Vectorize, Background removal, Boost Resolution) — расширены на FigJam/Slides/Buzz 30 марта 2026. Модели: Gemini 3.0 Pro, OpenAI GPT Image 1.
- **FigJam AI** — диаграммы, сортировка фидбека.
- **Dev Mode MCP Server** — open beta март 2026, доступен на Dev/Full seat всех платных планов ([MCP blog](https://www.figma.com/blog/introducing-figma-mcp-server/), [MCP guide](https://help.figma.com/hc/en-us/articles/32132100833559-Guide-to-the-Figma-MCP-server)).
- **Microsoft 365 Copilot → FigJam** — диаграммы из контекста M365 (1 апреля 2026).

**Цена (апрель 2026)** ([pricing](https://www.figma.com/pricing/)):
- Starter — 500 AI-кредитов/мес (cap 150/день)
- Professional — $16/мес Full seat, 3 000 кредитов
- Organization — $55/мес, 3 500 кредитов
- Enterprise — $90/мес, 4 250 кредитов
- Dev/Collab — 500 кредитов/мес
- Топ-ап: 1 000 = $24 (в 4.5× дороже базы)

**Интеграции с ядром Figma:**
- Variables → MCP прокидывает в IDE
- Components → Code Connect показывает маппинг
- Auto Layout → auto auto-layout
- Dev Mode → основной гражданин MCP
- Code Connect → соответствие сгенерированного кода реальным компонентам

**Ограничения:**
- Generic UI, «clunky» ([Figma AI Overhyped](https://forum.figma.com/share-your-feedback-26/figma-ai-overhyped-and-underdelivered-39411))
- Кредиты сгорают: 150+ на один .md, 700+ на промпт ([AI Credit Limits](https://forum.figma.com/share-your-feedback-26/figma-make-ai-credit-limits-not-feasible-51713/index4.html))
- Падение производительности на больших файлах ([Reddit reviews 2026](https://reddgrow.ai/directory/design-tools/figma))

**Цитаты:**
- Sanjay Tarani: «It's clunky, barely understands prompts beyond surface-level UI, and ends up creating generic screens» ([Forum](https://forum.figma.com/share-your-feedback-26/figma-ai-overhyped-and-underdelivered-39411)).
- Andy Allen (X, 2024): «Figma AI looks rather heavily trained on existing apps» ([X](https://x.com/asallen/status/1807675146020454808)).

---

## 2. Figma AI Design Generator — https://www.figma.com/solutions/ai-design-generator/

**Что это.** SEO-лендинг-обёртка над Figma Make (постеры, соц-посты, hero-изображения). Не отдельный продукт ([страница](https://www.figma.com/solutions/ai-design-generator/)).

**Фичи:**
- Prompt-to-design — текст → графика, флоу, ассеты
- Шаблоны Poster / Social Post / Hero Image
- Визуальный редактор поверх генерации
- Code adjustment для тонкой правки
- Re-prompting — итерация в альтернативных направлениях
- Interactive prototype share
- Make Attachments и Make Kits — прототипы стартуют с реальных компонент ([blog](https://www.figma.com/blog/introducing-make-kits-and-make-attachments/))

**Цена.** Наследует Figma Make: Starter — unlimited drafts/3 файла шаринг; Full seat — публикация + приватный шаринг.

**Ограничения:**
- Generic по отзывам ([Forum](https://forum.figma.com/share-your-feedback-26/figma-ai-overhyped-and-underdelivered-39411))
- Тот же жёсткий бюджет кредитов Make

---

## 3. Figma Make — https://www.figma.com/make/

**Что это.** Prompt-to-code продукт: текст + Figma-фреймы → рабочий React-прототип или веб-приложение с Supabase-бэкендом.

**История:**
- Config 2025 (7 мая 2025) — бета на Claude 3.7 ([CMSWire](https://www.cmswire.com/digital-experience/figma-make-beta-launches-to-turn-designs-into-apps-and-prototypes/))
- GA — 24 июля 2025 ([GA blog](https://www.figma.com/blog/figma-make-general-availability/))
- Январь 2026 — embeds в Design/FigJam/Slides, inline-edit ([embeds blog](https://www.figma.com/blog/introducing-figma-make-embeds/))
- Февраль 2026 — выбор модели (Claude 4.6 / Gemini 3) ([docs](https://help.figma.com/hc/en-us/articles/36400680326551-Select-an-AI-model-to-use-in-Figma-Make))
- 2 апреля 2026 — Make Kits + Make Attachments ([blog](https://www.figma.com/blog/introducing-make-kits-and-make-attachments/))

**Ключевые фичи:**
- Prompt-to-app / prompt-to-prototype
- Frame-based prompting
- Design-system styling context из Figma-библиотек
- **Make Kits** — npm-пакеты + токены/стили + гайдлайны, публичный или приватный registry
- **Make Attachments** — PDF, Markdown, TSX/JS/CSS, CSV, JSON, MP4 как контекст
- **Supabase backend** — auth, key-value (полноценный SQL пока нет) ([docs](https://help.figma.com/hc/en-us/articles/32640822050199-Add-a-backend-to-a-functional-prototype-or-web-app))
- **Publish to URL** (Full seat)
- **Выбор модели**: Claude 4.6 / Gemini 3
- **Export preview → design layers** — обратно в Figma Design
- **Code Layers** (Figma Sites) — React как интерактивные элементы ([blog](https://www.figma.com/blog/introducing-code-layers/))
- **MCP sharing** — код Make через MCP

**Цена.** См. выше Figma AI pricing — тот же. В практике 3 000 кредитов ≈ 50–70 промптов/мес ([AI credits update](https://forum.figma.com/product-updates-3/ai-credits-update-new-purchasing-options-and-enforcement-on-march-18-51782)).

**Ограничения:**
- Агрессивный расход кредитов
- Галлюцинации, незапрошенные изменения ([Forum: gets worse everyday](https://forum.figma.com/share-your-feedback-26/figma-make-gets-worse-everyday-44061))
- Supabase только key-value
- После анонса Google Stitch voice/infinite canvas (март 2026) акции Figma упали на 12% ([NxCode](https://www.nxcode.io/resources/news/vibe-design-tools-compared-stitch-v0-lovable-2026))

**Цитаты:**
- Gui Seiz (Design Director, Figma): «It's a mindset shift that encourages you to play, take risks» ([GA blog](https://www.figma.com/blog/figma-make-general-availability/))
- Forum user: «AI constantly hallucinating and making unrequested changes to the point that projects are almost ruined» ([Forum](https://forum.figma.com/share-your-feedback-26/figma-make-gets-worse-everyday-44061))

---

## A. Сравнительная таблица

| Продукт | Назначение | Вход | Выход | Цена | Killer |
|---|---|---|---|---|---|
| [Figma AI](https://www.figma.com/ai/) | Зонтик AI-фич | Слои, текст, картинки, IDE через MCP | Переименования, тексты, картинки, код в IDE | 500–4 250 кредитов/мес | Dev Mode MCP |
| [AI Design Generator](https://www.figma.com/solutions/ai-design-generator/) | Быстрые ассеты | Промпт + attachments | Макет + прототип | Наследует Make | Prompt → бренд-ассет |
| [Figma Make](https://www.figma.com/make/) | Prompt-to-code | Промпт + фрейм + Kit + attachments | React-приложение, Supabase, URL, embeds | $16–$90 Full seat | Make Kits + Supabase |

## B. Влияние на workflow дизайнера

Ускорения:
- Wireframing + placeholder text — **5–10×**
- Брендированные ассеты — часы → минуты
- Переименование слоёв большого макета — **30–60 мин → секунды**
- Hand-off дизайнер→dev через MCP — минус копирование вручную
- Интерактивный прототип — неделя с dev → часы
- Реальный кейс: берлинское агентство — 4 дизайнера делают объём, раньше требующий 7 ([similarlabs review](https://similarlabs.com/blog/figma-ai-review))

Что НЕЛЬЗЯ делегировать:
- Уникальный визуальный язык (AI → «generic»)
- Сложный SQL backend (Supabase key-value only)
- Продолжительные итерации в бюджете (50–70 промптов/мес)
- Точная типографика, motion, accessibility-нюансы
- IP-чувствительные кейсы (Apple Weather прецедент)

По ролям:
- **Solo/фриланс:** Starter или Pro $16 — скорость прототипов и ассетов
- **Продуктовая команда:** Organization $55, MCP + Code Connect + Make Kits
- **Enterprise:** $90, M365 Copilot → FigJam, приватный registry

## C. Альтернативы

1. **Lovable** — full-stack MVP, Supabase встроена, GitHub-экспорт; $20M ARR за 2 мес ([lovable.dev](https://lovable.dev/))
2. **v0 by Vercel** — React/Tailwind компоненты, Figma-to-code, без бэка ([v0.app](https://v0.app/))
3. **Bolt.new** — WebContainer в браузере, $40M ARR за 6 мес ([bolt.new](https://bolt.new/))

Google Stitch (март 2026, voice + infinite canvas) — обвалил акции Figma на 12%.
