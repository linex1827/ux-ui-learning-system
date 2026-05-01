# PLAN: технический пайплайн обработки 16 видео

> **Роль документа:** supporting для [LEARNING_PATH.md](LEARNING_PATH.md). Этот файл — ТОЛЬКО про как транскрибировать и извлекать знания из 16 YouTube-видео. Какое видео когда смотреть и для чего — в LEARNING_PATH.md.

---

## 1. Зачем нужны транскрипты

В LEARNING_PATH.md видео раскиданы по неделям 3–10 как **применённые примеры** к изученной теории. Транскрипты + извлечённые знания нужны для того, чтобы:

1. **Не пересматривать** (смотришь только выбранные топ-3–5 видео живьём)
2. **Найти конкретные промпты/приёмы** по grep без перематывания
3. **Собрать knowledge base** — PROMPTS/TOOLS/WORKFLOWS/CONCEPTS/OPINIONS — для повторного использования при capstone project (недели 9–10)
4. **Сравнить инструменты** — кто упоминал что, какие расходятся во мнениях

---

## 2. Список видео

| # | ID | Длит. | Название | Язык | Когда смотреть (неделя) |
|---|----|-------|----------|------|--------------------------|
| 0 | 3mMPtWjlefM ★ | 19:54 | Vibe Design — Figma + OpenAI Codex | **ru** | 7–8 (priority) |
| 1 | JkuHKE_jfeI | 19:47 | Expert UX/UI Designer Using AI - FULL WORKFLOW | en | 7–8 |
| 2 | GcNwDqqoafo | 14:58 | Ultimate AI Design Workflow for UI/UX | en | 5–6 |
| 3 | 1ClbYm_mgpk | 5:29 | AI Tools for UX: Complete 2026 Workflow | en | 3–4 |
| 4 | JMQ0X_si144 | 16:10 | Design with Claude Code: Designer's Guide | en | 7–8 |
| 5 | xYv4_cTOSNM | 16:28 | INSANE Claude Design Websites | en | 7–8 |
| 6 | wIAiRK5s1Wk | 18:13 | UX Pilot Demo | en | 5–6 |
| 7 | Lk0FwLbkw5I | 14:32 | Top 3 AI Models for UI/UX Design | en | 7–8 |
| 8 | aYjKZS9WD7w | 8:00 | Generate UI Designs Faster | en | 9–10 |
| 9 | IICzWZjEZtQ | 6:56 | 2 Biggest Ways my UI/UX Workflow Changed | en | 3–4 |
| 10 | dBFOLQf4JsA | 10:46 | New AI UX/UI Design Tools | en | 9–10 |
| 11 | 19bVwESg7TU | 6:12 | Design Your App UI in 6 Minutes | en | 9–10 |
| 12 | Dei-1TQJLLo | 9:05 | Ultimate AI UX/UI Tricks | en | 5–6 |
| 13 | wb44fMU6SIM | 9:21 | AI Design Review | en | 9–10 |
| 14 | FDPyLP6D-cs | 5:52 | UX Pilot + Figma | en | 9–10 |
| 15 | 11ixIV656X0 | 13:58 | New UX/UI Tools You Need to Try | en | 9–10 |

**Суммарно:** 3 ч 15 мин.

---

## 3. Стратегия (гибрид — подтверждено ранее)

**Не все 16 смотрятся живьём.** Разделение:

- **Транскрипция всех 16** (один раз, на ночь) → база данных для поиска
- **Извлечение KB** (через Claude Opus с 1M ctx) → структурированные знания
- **Живой просмотр 4–6 видео** топ-по-плотности/приоритету, в ускорении 1.25×, в неделях из таблицы выше

Никакой Gemini visual extraction, никакого deep-dive × 5 видео (от этого отказались ранее — слишком дорого времени).

---

## 4. Технический стек

Базируется на [research/asr_landscape.md](../02_reference/research/asr_landscape.md) стек B:

| Слой | Инструмент | Зачем |
|------|-----------|-------|
| Download | `yt-dlp` | Извлечение mp3 из YouTube |
| ASR (en) | **MLX-Whisper large-v3-turbo** | Лучший на Apple Silicon |
| ASR (ru) | **GigaAM-v3** (Sber, MIT) | Лучший open-source для русского (2.6% WER vs Whisper 9.8%) |
| Alignment | **WhisperX** | Word-level timestamps |
| Extraction | **Claude Opus 4.7** (1M ctx) | Глотает все 16 транскриптов разом для кросс-анализа |
| Поиск | `grep` / `ripgrep` по .txt | Быстрый поиск по базе |

---

## 5. Структура папок

```
design/
├── 01_plan/
│   ├── LEARNING_PATH.md                     ← master plan
│   └── PLAN.md                              ← этот файл
├── 02_reference/
│   └── research/
│       ├── figma_ai_suite.md
│       ├── claude_ecosystem.md
│       ├── google_stitch.md
│       ├── video_understanding.md
│       ├── asr_landscape.md
│       └── UI_UX_AI_TOOLS_2026_RESEARCH.md
└── 04_pipeline/
    ├── raw/
    │   ├── metadata.json                    ← метаданные 16 видео
    │   ├── <id>.mp3                         ← × 16
    │   ├── <id>.srt                         ← × 16 (с word-TS)
    │   └── <id>.txt                         ← × 16 (плоский текст)
    ├── knowledge_base/
    │   ├── INDEX.md                         ← каталог + плотность + статус просмотра
    │   ├── CONCEPTS_ALL.md                  ← ось #1
    │   ├── EXPERT_OPINIONS_ALL.md           ← ось #2
    │   ├── WORKFLOWS_ALL.md                 ← ось #3
    │   ├── PROMPTS_ALL.md                   ← ось #4
    │   ├── TOOLS_ALL.md                     ← ось #5
    │   └── summaries/
    │       ├── 00_priority_<slug>.md
    │       └── 01..15_<slug>.md
    ├── scripts/
    │   ├── 01_fetch_metadata.sh
    │   ├── 02_batch_transcribe.sh
    │   └── 03_verify_transcripts.sh
    └── prompts/
        ├── 10_per_video_card.md
        └── 11_cross_kb_extraction.md
```

---

## 6. Пайплайн — 3 фазы

### PHASE 0 — Setup (10 мин)

```bash
cd /Users/bekbolsun/Desktop/pet-projects/design/04_pipeline
mkdir -p raw knowledge_base/summaries scripts prompts

# Инструменты
brew install ffmpeg yt-dlp jq
pip3 install -U mlx-whisper whisperx

# GigaAM-v3 для русского (ставится по запросу, см. scripts/02)
# Не ставится сразу — только если есть ru-видео (приоритетное 3mMPtWjlefM)
```

### PHASE 1 — Метаданные + транскрипция (5 мин работы + 20–30 мин фон)

#### 1.1 Скрипт `scripts/01_fetch_metadata.sh`

```bash
#!/bin/bash
set -euo pipefail
cd /Users/bekbolsun/Desktop/pet-projects/design/04_pipeline/raw

IDS=(3mMPtWjlefM JkuHKE_jfeI GcNwDqqoafo 1ClbYm_mgpk JMQ0X_si144 \
     xYv4_cTOSNM wIAiRK5s1Wk Lk0FwLbkw5I aYjKZS9WD7w IICzWZjEZtQ \
     dBFOLQf4JsA 19bVwESg7TU Dei-1TQJLLo wb44fMU6SIM FDPyLP6D-cs \
     11ixIV656X0)

echo "[" > metadata.json
for i in "${!IDS[@]}"; do
  id="${IDS[$i]}"
  url="https://www.youtube.com/watch?v=${id}"
  yt-dlp --skip-download --dump-json "$url" >> metadata.json || echo "FAIL: $id"
  [[ $i -lt $((${#IDS[@]} - 1)) ]] && echo "," >> metadata.json
done
echo "]" >> metadata.json

jq -r '.[] | "\(.id) | \(.duration_string) | \(.channel) | \(.title)"' \
  metadata.json | tee metadata_summary.txt
```

#### 1.2 Скрипт `scripts/02_batch_transcribe.sh`

```bash
#!/bin/bash
set -euo pipefail
cd /Users/bekbolsun/Desktop/pet-projects/design/04_pipeline/raw

IDS=$(jq -r '.[].id' metadata.json)
RU_IDS=("3mMPtWjlefM")  # добавить другие ru-видео если обнаружатся

for id in $IDS; do
  if [[ -f "${id}.srt" ]]; then
    echo "skip ${id} (already done)"
    continue
  fi

  echo ""
  echo "=== $id ==="
  yt-dlp -x --audio-format mp3 "https://www.youtube.com/watch?v=${id}" \
    -o "${id}.%(ext)s"

  # Выбор модели по языку
  if [[ " ${RU_IDS[*]} " =~ " ${id} " ]]; then
    echo "[RU] GigaAM-v3 — только если установлен; иначе MLX-Whisper auto-detect"
    python3 -c "
from transformers import AutoModel
m = AutoModel.from_pretrained('ai-sage/GigaAM-v3', revision='e2e_rnnt', trust_remote_code=True)
import json
r = m.transcribe('${id}.mp3')
open('${id}.txt','w').write(r if isinstance(r, str) else r.get('text',''))
" 2>/dev/null || \
    mlx_whisper "${id}.mp3" --model mlx-community/whisper-large-v3-turbo \
      --output-format srt --output-format txt --word-timestamps True --output-dir .
  else
    mlx_whisper "${id}.mp3" --model mlx-community/whisper-large-v3-turbo \
      --output-format srt --output-format txt --word-timestamps True --output-dir .
  fi
done

echo ""
echo "=== Summary ==="
ls -1 *.srt | wc -l
```

#### 1.3 Запуск

```bash
chmod +x scripts/*.sh
./scripts/01_fetch_metadata.sh

# Транскрипцию — на ночь в фоне
nohup ./scripts/02_batch_transcribe.sh > raw/whisper.log 2>&1 &
echo $! > raw/whisper.pid
# Проверка: tail -f raw/whisper.log
```

**Ориентировочное время:** 3 ч 15 мин аудио × коэф 0.05 (MLX-Whisper turbo на M-series) ≈ **10–15 минут на всё**. На ночь не нужно — готово за обед.

#### 1.4 Sanity check — `scripts/03_verify_transcripts.sh`

```bash
#!/bin/bash
cd /Users/bekbolsun/Desktop/pet-projects/design/04_pipeline/raw
echo "ID | Lines | Chars | Lang-hint"
echo "---"
for id in $(jq -r '.[].id' metadata.json); do
  srt=$(wc -l < "${id}.srt" 2>/dev/null || echo "MISSING")
  chars=$(wc -c < "${id}.txt" 2>/dev/null || echo "0")
  ru=$(LC_ALL=C grep -c '[а-яА-Я]' "${id}.txt" 2>/dev/null || echo 0)
  [[ $ru -gt 100 ]] && lang="ru" || lang="en"
  echo "$id | $srt | $chars | $lang"
done
```

---

### PHASE 2 — Извлечение KB (1.5–2 ч работы + Claude session)

#### 2.1 Промпт 1 — индивидуальные карточки

`prompts/10_per_video_card.md` — вход для каждого из 16 транскриптов (или батчем в 1 сессию Claude Opus 4.7):

```
Роль: аналитик, строит knowledge base из множества источников.

Вход: 16 транскриптов YouTube-видео (.txt), каждый начинается строкой:
=== <video_id> | <title> | <lang> ===

Задача: создать карточку для каждого видео в следующем строгом формате.
Без воды, без вводных фраз.

=== ФОРМАТ ДЛЯ КАЖДОГО ВИДЕО ===

# <title>

- **ID / URL:** <id> / https://www.youtube.com/watch?v=<id>
- **Канал:** <если указано в транскрипте или "нет данных">
- **Длительность, язык:** из metadata
- **Спикер:** <имя или "не представлен">

## Тема (1 предложение)

## Концепции / ментальные модели (до 7)
Для каждой: название — 1–2 предложения сути — [MM:SS] первого упоминания

## Мнения / критика экспертов (до 7)
Для каждого: «цитата» [MM:SS] — о чём спор, с чем спорит

## Workflow / пошаговые процессы (до 5)
Название → шаг1 → шаг2 → ... [MM:SS]

## Промпты (все, что есть)
Для каждого:
```
<полный текст промпта дословно>
```
**Этап / инструмент:** ... [MM:SS]

## Инструменты упомянутые
- **<name>** — URL если есть — что делает по автору [MM:SS]

## Плотность (скоринг 1–10)
| Ось | Балл | 1-строка обоснования |
| Концепции | N | ... |
| Expert opinions | N | ... |
| Workflow | N | ... |
| Промпты | N | ... |
| Инструменты | N | ... |
| **Средняя** | N.N |

## Вердикт
"Смотреть живьём" / "Только саммари достаточно" — 1 строка почему.

=== ПРАВИЛА ===

1. Каждая цитата или факт — timestamp. Без timestamp не пиши.
2. Промпты дословно. Если не раскрыт — "текст промпта не приведён".
3. Концепция ≠ мнение: концепция = модель/идея, мнение = оценочное суждение.
4. Скоринг честный: 10 только если ось реально насыщенная.
5. Язык карточки = язык видео.
```

**Выход:** 16 карточек → `knowledge_base/summaries/NN_<slug>.md`.

#### 2.2 Промпт 2 — кросс-синтез в 5 KB-файлов

`prompts/11_cross_kb_extraction.md`:

```
Роль: строитель единой базы знаний.

Вход: 16 карточек видео (из PHASE 2.1).

Задача: слить в 5 агрегированных документов. Каждый элемент из любого видео
должен ссылаться на источник(и).

=== ВЫХОДНЫЕ ФАЙЛЫ ===

1. CONCEPTS_ALL.md
## <группа концепций>
### <название>
<суть 2–3 предложения — синтез по всем упоминаниям>
**Источники:** [<video_id>, MM:SS] × N

2. EXPERT_OPINIONS_ALL.md
## <тема>
- «цитата» — [<video_id>, MM:SS]
- **Где сходятся / расходятся:** синтез

3. WORKFLOWS_ALL.md
## <название workflow>
**Источник:** [<video_id>, MM:SS]
**Шаги:** 1. ... 2. ...
**Инструменты:** ...
**Промпты:** ссылки на PROMPTS_ALL

4. PROMPTS_ALL.md
## <категория: Discovery / Generation / Refinement / Review>
### <имя промпта>
```
<полный текст>
```
- **Источник:** [<id>, MM:SS]
- **Инструмент:** ...
- **Этап:** ...

5. TOOLS_ALL.md
Таблица: | Tool | URL | Упоминаний | Видео | Суть | Оценка |

+ карточки:
## <Tool>
- URL
- Суть (синтез)
- Упоминания: [<id>, MM:SS] × N
- Плюсы (по мнениям)
- Минусы
- Цена (из ресерча apr 2026 — см. research/*.md)

=== ПРАВИЛА ===

1. Дедупликация: концепция в 5 видео = один раздел с 5 источниками.
2. Каждый элемент — минимум 1 источник.
3. Сортировка: по частоте упоминаний (топ сверху).
4. Single-source элемент: маркер "single-source".
5. Язык KB = русский (кроме прямых цитат — оригинал).
```

**Выход:** 5 файлов в `knowledge_base/`.

#### 2.3 Построить INDEX.md

```markdown
# Каталог 16 видео

| # | ID | Название | Язык | Длит. | Ср. плотность | Саммари | Смотрел живьём? |
|---|----|----------|------|-------|---------------|---------|------------------|
| 00 | 3mMPtWjlefM | ... | ru | 19:54 | X.X | [link] | ☐ |
| 01 | JkuHKE_jfeI | ... | en | 19:47 | X.X | [link] | ☐ |
...

## Топ-10 кросс-концепций (из CONCEPTS_ALL)
1. ...
2. ...

## Топ-10 инструментов (из TOOLS_ALL)
1. ...
```

Колонка «Смотрел живьём?» — ты сам отмечаешь по мере прохождения недель из LEARNING_PATH.md.

---

### PHASE 3 — Живой просмотр топ-видео по графику LEARNING_PATH

Не все 16. По таблице из §2:

- **Week 3–4** (обзорные): видео 3, 9
- **Week 5–6** (design systems context + первые AI-тулы): видео 2, 6, 12
- **Week 7–8** (глубокий AI workflow + critique): видео 0★, 1, 4, 5, 7
- **Week 9–10** (capstone + финальные обзоры): видео 8, 10, 11, 13, 14, 15

Каждое смотрится с **уже готовым саммари перед глазами** — это × 3 ускоряет: знаешь куда смотреть, что пропускать.

**В 1.25×** большинство, **в 1.5×** те, что отмечены «только обзор» (видео 3, 9, 11).

При просмотре заполняешь **свои** наблюдения (что ИИ упустил: тон, визуал, контекст). Записи добавляешь внизу соответствующего `summaries/NN_*.md`.

---

## 7. Верификация

После PHASE 2:

1. **Цитаты:** 5 случайных из `EXPERT_OPINIONS_ALL` → `grep` в `.srt` → дословное совпадение ≥ 4 из 5
2. **Промпты:** 5 из `PROMPTS_ALL` → `grep` в `.txt` → ≥ 4 из 5
3. **INDEX:** все 16 видео представлены? ✅/❌
4. **Объём «нет данных»:** счётчик в KB-файлах должен быть < 10

При провале — перезапустить PHASE 2.

---

## 8. Бюджет времени

| Фаза | Активно | Фон |
|------|---------|-----|
| PHASE 0 Setup | 10 мин | — |
| PHASE 1.1 Metadata | 5 мин | — |
| PHASE 1.2 Batch transcribe | 2 мин запуск | 10–15 мин (NOT ночью, обед) |
| PHASE 1.4 Verify | 5 мин | — |
| PHASE 2.1 Карточки | 30 мин (1 Claude-сессия) | ~5 мин на Opus |
| PHASE 2.2 Cross-KB | 30 мин | ~5 мин |
| PHASE 2.3 INDEX | 15 мин | — |
| Верификация | 20 мин | — |
| **Итого до готовой KB** | **~2 ч активно** | **~20 мин фон** |
| PHASE 3 Живой просмотр 4–6 видео в 1.25× | растянуто на недели 3–10 | — |

Это **намного** короче предыдущей версии плана (10–14 ч) — потому что:
- Нет Gemini visual extraction × 16
- Нет ресерча инструментов внутри этого плана (уже в `research/*.md`)
- Нет deep-dive × 5 (переложено на живой просмотр по графику)

---

## 9. Риски и митигации

| Риск | Митигация |
|------|-----------|
| Whisper ошибается на ru-терминологии | `initial_prompt` со списком доменных терминов; GigaAM-v3 для ru-видео |
| Claude галлюцинирует timestamp | Верификация §7 |
| Карточки получаются «водой» | Промпт явно запрещает вводные фразы, требует timestamp на каждый факт |
| 16 транскриптов не влезают в один Claude-сессию | 1M ctx Opus 4.7 вмещает. Запас. Если всё равно — разбить по 8+8 |
| Просмотр видео откладывается бесконечно | В LEARNING_PATH.md недели жёстко привязаны — как вехи |

---

## 10. Точка старта

Когда захочешь реально запустить:

1. `mkdir` + `brew install` + `pip install` (PHASE 0) — 10 мин
2. `./scripts/01_fetch_metadata.sh` — 5 мин
3. `./scripts/02_batch_transcribe.sh` — запустить в фоне, 10–15 мин
4. Собрать `.txt` всех 16 в один файл с разделителями → загнать в Claude Opus 4.7 с промптом §2.1
5. Собрать карточки → отдать Claude с промптом §2.2 → получить KB
6. Заполнить INDEX.md
7. Верификация
8. Дальше — по графику LEARNING_PATH.md

---

## Changelog

- **2026-04-20** v1: план для 1 видео, глубокий разбор.
- **2026-04-20** v2: план для 16 видео, двухуровневая схема с Tier 1/2.
- **2026-04-20** v3 (гибрид): убраны Gemini visual, ресерч 2026, deep-dive × 5. Оставлены транскрипция + кросс-KB. Живой просмотр топ-видео вынесен в LEARNING_PATH.md как применённая практика на неделях 3–10.
- **2026-04-20** v4 (текущий): PLAN.md — supporting для LEARNING_PATH.md. Только технический пайплайн извлечения знаний. Смысл/график/применение — в LEARNING_PATH.
