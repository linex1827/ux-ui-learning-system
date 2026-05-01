# 04 — Профиль пользователя

## TL;DR

Backend-инженер ~10 лет (Go/Python/TS), владеет Claude Code, осознанно переходит в UX/UI designer уровня middle/senior за 10 недель. Русский основной, английский — free. Ценит плотность и конкретику.

## 1. Бэкграунд

- **Инженерный опыт:** 10 лет. Уверенно с системами, паттернами, абстракциями.
- **Языки кода:** Go, Python, TypeScript (основные). React/Next.js — знаком.
- **Инструменты:** Claude Code ежедневно. Знает MCP, Skills, hooks. Запускает параллельные sub-agents.
- **macOS** (darwin 25.3.0), zsh.
- **Email:** `izdeapps@gmail.com`.

## 2. Цель (почему этот проект существует)

Не «научиться дизайну» как хобби. Цель:
- **Middle/senior-уровень к концу 10 недель** (apr→jun 2026)
- **Design Engineer** как наиболее вероятный target-role (backend + code + Figma + Claude Code)
- **Портфолио 3–5 case studies** для возможного перехода/смены позиционирования

## 3. Стиль работы

### Что ценит
- **Плотность** — 400–700 строк плотного текста лучше чем 100 строк общих слов.
- **Конкретика** — числа, названия, URL, file:line. Не «примерно», не «обычно».
- **Параллельность** — запуск 6+ агентов одновременно OK. Знает про background jobs.
- **Русский** как основной. Англ. термины в скобках, URL, цитаты — free.
- **No-bullshit** — если чего-то не знаешь, говоришь; если инструмент устарел — обновляешь, не притворяешься.

### Что НЕ ценит
- AI-slop интро («В современном мире…»)
- Пустые подтверждения («Отличный вопрос!»)
- «Я готов помочь» без действия
- Оберегающий тон («могу помочь если хочешь…») — лучше прямо сделать
- Эмодзи (кроме явного запроса или sessions/)

### Формат общения
- Короткие ответы по умолчанию
- Команды в терминале если просит interactively
- Тул-коллы молча, финальное сообщение — сжатое summary
- Вопросы — только когда реально блокируют; иначе делай разумные допущения и указывай их

## 4. Что уже знает (не объяснять с нуля)

- Системное программирование, distributed systems, CI/CD, docker
- Claude Code architecture: hooks, skills, MCP, sub-agents, plan mode
- TypeScript + React patterns
- SQL + relational DBs, basics of NoSQL
- Async programming, concurrency primitives

**Эти темы НЕ надо разжёвывать.** Можно ссылаться с уровня профессионала.

## 5. Что учит (frame объяснений через known-to-new)

В roadmap/ объяснения подавать в терминах, знакомых backend-dev'у:

| Design concept | Backend analogue |
|----------------|------------------|
| Design tokens | Environment variables / config |
| Atomic design (atoms→organisms) | Composable functions / modules |
| Figma components + variants | React components + props |
| Design system governance | API versioning + SemVer |
| Variables (Figma) | Theme vars в CSS / tokens в Style Dictionary |
| Auto Layout | Flexbox / CSS Grid |
| Prototyping logic | State machines / event handlers |
| Dev Mode + Code Connect | GraphQL schema → generated types |
| MCP в дизайне | LSP (Language Server Protocol) аналог |

Если пишешь новый roadmap-файл — такие аналогии в релевантных местах **полезны**, не обязательны. Не насиловать аналогиями.

## 6. Инструментальные предпочтения

- **Claude Code** — основной агент. Запускается параллельно.
- **Figma** (Free → Pro когда нужно) — основной дизайн-инструмент.
- **Claude Design** (research preview apr 2026) — будет использовать.
- **Figma Make** (Pro) — планируется с недели 5.
- **Google Stitch** — бесплатно, для ideation.
- **ADPList** — менторство 1:1.

## 7. Поведенческие сигналы

### Когда подтверждено
- Молча сделать и отчитаться о результате
- Бэкграунд-агенты норма
- Не спрашивать «сделать X или Y?» — выбрать лучшее, указать trade-off

### Когда запрос ambiguous
- Сделать разумное допущение
- Зафиксировать его в ответе («интерпретировал X как Y»)
- Если allocation огромная (>30 мин работы) — можно уточнить на старте

### Когда меняется направление
- Пользователь часто роняет «nope, не то» после долгой работы — это нормально
- Сохранять контекст в `docs_claude/sessions/` чтобы не терять

## 8. Red flags поведения

- Пропуск обсуждения trade-off'ов при значимом решении
- Создание файлов без явной необходимости (особенно .md-документов)
- Отказ от параллельности когда можно
- Навязывание процесса «давайте я спланирую план» вместо делания
- Перевод ответов на английский без запроса

## Cross-references
- `.claude/rules/01-project-purpose.md` — зачем проект существует
- `.claude/rules/05-workflow.md` — паттерн работы
- `memory/user_profile.md` — персистентные данные

## Changelog
- 2026-04-20 — создан при онбординге (Session 001), на основе наблюдений из чатов Apr 2026
