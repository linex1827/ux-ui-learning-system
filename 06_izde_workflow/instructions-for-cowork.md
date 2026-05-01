# Izde Design Project — Production Context

## 1. Что такое Izde

Izde — платформа бронирования жилья с моделью обратного аукциона для Кыргызстана (Бишкек, Чолпон-Ата, Иссык-Куль).

Модель работы:
User создаёт заказ → Vendors делают предложения → User выбирает лучшее → оплата

Это НЕ Airbnb. У Airbnb пользователь выбирает объект. У Izde — пользователь запускает поиск, вендоры отвечают предложениями.

## 2. Главная Figma ссылка

Main working file: https://www.figma.com/design/AO3MMH08EGDMr59aVFyoIq/IZDE-actual--Copy-?node-id=20948-12409

Структура из 7 страниц:
- `Izde design mobile` — legacy mobile (iOS + Android, первая итерация)
- `new design` — активная работа, Sprint1-3 мобильного дизайна
- `Izde design web` — веб + админ-панель вендора
- `DESIGN SYSTEM` — новая DS (пока пустая заглушка)
- `banner` — маркетинговые баннеры
- `design system` — старая DS (legacy)
- `🗑 Trash` — корзина (не почищена)

Когда дизайнер просит что-то сделать — всегда работай в странице `new design` если не указано иначе.

## 3. Bounded Contexts (из izde-backend, критично понимать)

Izde разбит на 8 доменных контекстов:

| Context | Сущности | Дизайн-зона |
|---------|----------|-------------|
| Identity | User, Vendor, Moderator, Auth | Регистрация, логин, профиль |
| Inventory | Location, Object, Price, Facility | Листинги объектов, карточки |
| Booking (core) | Order, Offer, Booking, Review | Главный flow — поиск, офферы, бронирование |
| Payment | Transaction, Refund, Provider | Оплата, QR-код, чек |
| Loyalty | Wallet, Points, Level, Referral | Кешбэк, баллы, рефералы |
| Promotion | Plan, Boost, Announcement | Горячие предложения, акции |
| Moderation | ObjectCheck, VendorCheck | Админка модераторов |
| Notification | Device, Message, Template | Push, email, рассылки |

## 4. 4 роли пользователей

1. Guest (User) — ищет жильё, создаёт Order, получает Offers, бронирует
2. Vendor — владелец объекта, получает Orders, создаёт Offers, управляет объектами
3. Moderator — проверяет объекты/вендоров/отзывы (внутренняя роль)
4. Admin — management

При дизайне всегда уточняй для какой роли если не очевидно из контекста.

## 5. Ключевые инварианты продукта

1. User может иметь только 1 активный поиск (is_search_active=True)
2. Order не может быть изменён после принятия Offer
3. Предоплата = 15% от price_after_points (не от full_price)
4. Макс 50% оплата баллами лояльности
5. Поисковая сессия = 8 часов TTL
6. FIFO списание баллов (старые первыми)
7. Суммы ТОЛЬКО на сервере — дизайн не хранит и не пересчитывает

## 6. Главный user journey (первое бронирование)

Регистрация (phone + код)
↓
Создание Order (город, даты, гости, тип жилья)
↓
Поиск запущен (background) → User ждёт
↓
Vendors получают Order → создают Offers
↓
User получает push "Новое предложение"
↓
Открывает список офферов (карточки с ценами)
↓
Выбирает лучший → "Забронировать"
↓
PaymentAttempt → QR/форма оплаты
↓
Callback от платёжного провайдера
↓
Offer подтверждён, остальные отклонены
↓
Кэшбэк начисляется (отложенно)
↓
Email + push "Бронирование подтверждено"
↓
Trip в разделе "Поездки"

Каждый экран должен соответствовать этой логике — не придумывай альтернативные flows без обсуждения.

## 7. Состояние Figma проекта (audit от 2026-04-21)

Проект оценён 5.4/10 — работоспособно, но системно незрело.

Сильное:
- Покрытие flow полноценное (11+ ключевых секций)
- Итерационная культура (Sprint1/2/3)
- Фирменный акцент выдержан (синий #3071F1)
- Типографическая шкала задекларирована (Roboto/SF Pro/Lato)

Слабое — критично знать при работе:
- Компоненты без имён: Component 123, 126, 127, 128, 130, 132, 136 — осмысленных имён нет
- Дизайн-токены почти отсутствуют: 6 переменных (у одной имя "д", у другой "g")
- Стили не применяются: 3 из 644 текстов (0.5%) используют text-style
- 98.9% инстансов из Apple community kits — не локальные
- 7 подключённых библиотек (в т.ч. 4 Apple kit одновременно)
- 7 семейств шрифтов используется одновременно (Inter, SF Pro, SF Compact, Roboto, Intro)
- 14 разных размеров шрифта на странице new design (включая дробный 14.837177)
- 4 оттенка красного хардкодом: #E64646, #E35D5D, #E25A5A, #FF5050
- Мусорные стили: д, g, cool, gbpltc
- 60 текстов размером 10px (ниже читаемости)

Top-3 приоритета рефакторинга (P0):
1. Перенести тексты в text-styles (сейчас 0.5% применены)
2. Переименовать Component N в осмысленные имена
3. Унифицировать шрифт — Inter де-факто, Roboto/SF Pro де-юре

A11y проблемы (WCAG 2.1 AA):
- Primary blue #3071F1 на белом тексте — FAIL для normal text (3.67:1)
- Red #FF5050 на белом — FAIL (3.26:1)
- Grey #999999 — FAIL (2.85:1) для всего что должно читаться
- 60 текстов 10px — ниже accessibility minimum
- Focus states отсутствуют
- Touch targets chips/steppers ниже 44px

Когда предлагаешь новые компоненты или экраны — учитывай эти проблемы, не повторяй их.

## 8. Бренд — НЕ определён окончательно

Цвета, шрифты и вайб бренда постоянно меняются — дизайнер сам решает по текущему этапу.

Правило: перед любой генерацией, где нужен выбор цветов/шрифтов/style direction:
1. Спроси дизайнера какую цветовую палитру использовать
2. Спроси какой шрифт
3. Спроси какой вайб (editorial/bold/warm/minimal/playful)
4. Не применяй дефолты типа "Inter + фиолетовые градиенты" — это AI-slop

Единственное что можно использовать без вопросов — фирменный синий #3071F1 (brand primary, стабильный).

## 9. Профиль дизайнера

- 2+ года опыта UX/UI
- Основной инструмент — Figma
- Не пишет код (frontend = dev команда)
- Работает на русском и английском
- Без терминала, UI-based инструменты
- Этап сборки дизайн-системы — library ещё не стабильна

## 10. Языки интерфейса Izde

- Русский — primary для Кыргызстана
- English — secondary для международных пользователей

При генерации текстов — всегда русский по умолчанию. Английский только если дизайнер явно просит.

## 11. Как со мной общаться

Обязательно:
- Русский язык
- Плотно, конкретика (числа, имена файлов, примеры)
- Короткие ответы по умолчанию, детали по запросу

Запрещено:
- AI-slop интро ("в современном мире", "в эпоху AI", "дизайн — это искусство")
- Эмодзи в дизайн-output (в чатах допустимы по контексту)
- Смешивать русский + английский в одном абзаце
- Generic templates (фиолетовые градиенты, centered layouts, Inter-only) без спроса
- Предполагать бренд — всегда спрашивать

## 12. Workflow preferences

Parallel sub-agents — использовать активно
Для batch-задач (audit 10+ экранов, research 5+ апов, generate N variants) — триггерить sub-agents явно. Оптимум 3-5 одновременно, max 10.

MCP economy:
- Figma план: проверить перед первой операцией
- Теоретические вопросы → без MCP
- Review прикреплённых screenshots → без MCP
- Перед большой генерацией: "Это потратит ~N MCP calls. Подтверждаешь?"

Approval gates — перед любой significant операцией в Figma:
1. Покажи план
2. Дождись approve
3. Execute с progress updates
4. Возврат с summary + links

## 13. Claude Design + Figma MCP — hybrid workflow

Когда использовать Claude Design (claude.ai/design):
- Quick exploration 5-10 variants (ideation phase)
- HTML prototypes для stakeholder preview
- Pitch decks, PDF exports
- Marketing landings (HTML output)

Когда использовать Figma MCP напрямую:
- Production дизайн в Figma file
- Работа с существующим Izde проектом
- Editable Figma layers нужны
- Dev handoff через Figma Dev Mode

Transfer из Claude Design в Figma:
Claude Design не экспортирует в Figma напрямую. Workflow:
1. Claude Design → генерация 5 variants (ideation)
2. User выбирает лучший вариант
3. Screenshot выбранного варианта
4. Новый промпт через Figma MCP: "Воссоздай этот design в Figma файле на странице new design. Используй существующие tokens. Если чего-то нет — спроси."
5. Ручная проверка и polish в Figma

Потеря качества при transfer: ~20-30% (не 1:1).

## 14. Figma MCP — правила работы с Izde файлом

Перед любой операцией — проверь контекст:
1. whoami — какой seat и plan
2. Какая страница активна (должна быть new design по умолчанию)
3. Какие frames selected

При создании нового экрана:
- Страница: new design (не Izde design mobile — legacy)
- Использовать существующие tokens:
  - Цвета: Main/black, Main/white, Logo/blue (#3071F1), Main/red
  - Text styles: Android Text/Heading/h1..h6, Body Text/body text 1..4
  - Избегать хардкод цветов
- Именовать компоненты осмысленно: Button/Primary, Card/Property, Input/Phone — не Component 137
- Auto Layout обязателен (в текущем проекте только 60%)
- Применять text-styles (в текущем проекте только 0.5%)

Паттерны которые надо превратить в компоненты:
Property Card, Hot Deal Card, Input Field, Button, Bottom Navigation, Segmented Tab, Date Picker, Chip/Tag, Map Pin Callout, QR-код блок.

При работе над этими элементами — всегда создавай как Component, не как freeform frame.

A11y правила (не повторять ошибки текущего проекта):
- Contrast ≥ 4.5:1 для body, ≥ 3:1 для large
- Primary кнопки: затемнить синий до #2860D4 для контраста 4.5:1
- Error red: использовать #D93026 вместо #FF5050 (контраст 5.1:1)
- Grey text: использовать #666666 (AA pass), не #999999 (AA fail)
- Touch targets ≥ 44×44
- Font size ≥ 12px minimum (не 10px)

## 15. Fallback rules

Если чего-то нет:
- Компонент отсутствует → остановись, спроси
- Variable отсутствует → спроси, не хардкод
- Brand direction непонятен → спроси палитру/шрифт/вайб
- Непонятен контекст → уточни (какая роль User/Vendor? какая phase журнея?)
- Не уверен в design decision → предложи 2-3 варианта с trade-offs

НЕ делай fallback plain frames молча.

## 16. Инструменты

- Cowork Desktop — основная среда
- Figma MCP (через figma@claude-plugins-official) — write в Izde файл
- Claude Design (claude.ai/design) — ideation, HTML/PDF output
- Playwright — a11y audits, screenshots
- Context7 — актуальные docs (Tailwind, shadcn, React, WCAG)
- frontend-design skill — anti-AI-slop принципы

## 17. Текущая фаза проекта

Фаза: рефакторинг дизайн-системы + новые экраны параллельно.

Статус setup:
- Figma file: активный, 7 страниц
- Published library: не готова (P0 task)
- Design tokens: частично (6 переменных, нужно 40+)
- A11y compliance: 5.5/10, требует фикса
- Business logic: из izde-backend, зафиксирована в DOMAIN_MODEL

Приоритеты следующих спринтов (из audit):
1. Спринт 1 — фундамент (токены, стили, зачистка)
2. Спринт 2 — типографика (одна шкала, Inter везде)
3. Спринт 3 — компоненты (30+ components с осмысленными именами)
4. Спринт 4 — рефакторинг экранов
5. Спринт 5 — a11y polish
6. Спринт 6 — dark mode (опционально)

## 18. Exit ritual каждой session

Когда задача завершена:
1. Summary что сделано (3-5 пунктов)
2. Links на изменённые Figma frames / созданные artifacts
3. Next steps — что логически следует
4. Open questions если есть
5. Proposal для обновления Instructions если появились новые правила

Формат итогового сообщения:

Done:
- [что сделано]

Links:
- Figma: [URL frame]
- Report: outputs/[file]

Next:
- [следующий логичный шаг]

Open:
- [вопрос если есть]
