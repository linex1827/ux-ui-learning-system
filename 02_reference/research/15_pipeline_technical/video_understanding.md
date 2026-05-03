# Video Understanding & Knowledge Extraction — апрель 2026

> Источник: research-агент, 2026-04-20. Базируется на training knowledge; URL нужно верифицировать.

## 1. Мультимодальные LLM с нативным video input

### 1.1 Таблица моделей

| Модель | Native video | Макс. длительность | FPS / сэмплинг | Цена input | URL |
|---|---|---|---|---|---|
| Gemini 2.5 Pro | Да (File API, YouTube URL, inline) | ~2 ч @ 1 FPS; ~6 ч @ low-res | 1 FPS default, 0.5–2 Hz настраиваемо | $0.00001875/сек + $1.25/1M tokens | [docs](https://ai.google.dev/gemini-api/docs/video-understanding), [pricing](https://ai.google.dev/gemini-api/docs/pricing) |
| Gemini 3.0 Pro | Да | ~2 ч hi-res, ~6 ч low-res | 0.5–2 FPS | $1.25/1M input, $10/1M output | [pricing](https://ai.google.dev/gemini-api/docs/pricing), [model](https://deepmind.google/models/gemini/pro/) |
| Gemini via Vertex AI | Да (GCS URI, YouTube) | аналогично | аналогично | + Vertex tier | [Vertex docs](https://cloud.google.com/vertex-ai/generative-ai/docs/model-reference/video-understanding) |
| NotebookLM | Да (YouTube URL + video uploads) | до 500 sources в Plus, ~200 MB/~2 ч на источник | Gemini внутренне | Free / Plus $19.99/мес через Google One AI Premium | [notebooklm](https://notebooklm.google/), [video uploads](https://blog.google/technology/ai/notebooklm-video-uploads/) |
| OpenAI GPT-5 | Нет native video — frames+audio через Realtime/Responses | н/д | пользователь сэмплит | $1.25/1M input, $10/1M output | [pricing](https://openai.com/api/pricing/), [vision](https://platform.openai.com/docs/guides/vision) |
| GPT-4o | Frames-only | н/д | пользователь | $2.50/1M input, $10/1M output | [pricing](https://openai.com/api/pricing/) |
| Claude Opus 4.7 | Images only, до 100 img/req, 5 MB каждое | н/д | пользователь извлекает кадры | $15/1M input, $75/1M output | [vision docs](https://docs.anthropic.com/en/docs/build-with-claude/vision), [pricing](https://www.anthropic.com/pricing) |
| Twelve Labs Pegasus 1.2 | Native video + audio | до 2 ч / 2 GB | внутреннее | $0.33/ч индексирование | [pricing](https://docs.twelvelabs.io/docs/pricing), [main](https://www.twelvelabs.io/pricing) |
| Twelve Labs Marengo 2.7 | Native embeddings | до 2 ч | — | $0.15/ч | [Marengo](https://docs.twelvelabs.io/docs/marengo) |
| Qwen2.5-VL / Qwen3-VL 72B | Native video | до 1 ч | 2 FPS | open-weights Apache 2.0 | [Qwen2.5-VL](https://qwenlm.github.io/blog/qwen2.5-vl/), [HF](https://huggingface.co/Qwen/Qwen2.5-VL-72B-Instruct) |
| LLaVA-Video 72B | Native (research) | обычно 64–128 кадров | — | open-weights | [LLaVA-Video](https://llava-vl.github.io/blog/2024-09-30-llava-video/) |
| Video-LLaMA 2/3 | Native video + audio | research, <5 мин | — | open-weights | [GitHub](https://github.com/DAMO-NLP-SG/Video-LLaMA) |

### 1.2 Ключевые заметки

**Gemini 2.5 / 3.0 Pro** — единственные коммерческие LLM, принимающие **YouTube URL напрямую** без скачивания. До 10 YouTube-URL на запрос. При `mediaResolution: MEDIA_RESOLUTION_LOW` ~66 токенов/сек → ~6 ч в контексте 2M.

**NotebookLM** (надстройка над Gemini) — с ноября 2025 принимает видеофайлы напрямую; YouTube URL, PDF, аудио. Audio Overview, Mind Maps, Study Guide. Русский поддерживается.

**OpenAI** на апрель 2026 — нативного video нет. Рекомендация: frame extraction (1 кадр / 1–5 сек) + Whisper/gpt-4o-audio. См. [OpenAI cookbook: GPT with Vision for Video](https://cookbook.openai.com/examples/gpt_with_vision_for_video_understanding).

**Claude Opus 4.7** — images only. Для видео: кадры + отдельный audio-транскрипт.

**Twelve Labs** — специализация: semantic video search + структурное понимание. Pegasus 1.2 (generative: summary, chapters, Q&A), Marengo 2.7 (embeddings/search).

**Qwen2.5-VL / Qwen3-VL 72B** (октябрь 2025) — лучшие open-source video LLM, timestamp grounding для событий на экране.

---

## 2. Frame extraction + Vision-LLM пайплайны

### 2.1 ffmpeg стратегии

```bash
# 1 кадр в секунду
ffmpeg -i video.mp4 -vf fps=1 frames/%05d.jpg

# Только keyframes (I-frames)
ffmpeg -i video.mp4 -vf "select=eq(pict_type\,I)" -vsync vfr keyframes/%05d.jpg

# Scene-change detection (порог 0.3)
ffmpeg -i video.mp4 -vf "select='gt(scene,0.3)',showinfo" -vsync vfr scenes/%05d.jpg

# Адаптивный: 1 кадр / 5 сек + сцены
ffmpeg -i video.mp4 -vf "fps=0.2,select='gt(scene,0.25)'" -vsync vfr frames/%05d.jpg
```

Документация: [ffmpeg filters select](https://ffmpeg.org/ffmpeg-filters.html#select_002c-aselect)

### 2.2 PySceneDetect

Python-библиотека, детектирует переходы (content-aware, adaptive, threshold). Для UI-демо особенно полезен `AdaptiveDetector` — реагирует на смену окна/скролл. [docs](https://www.scenedetect.com/docs/latest/)

```python
from scenedetect import detect, AdaptiveDetector, split_video_ffmpeg
scenes = detect("video.mp4", AdaptiveDetector(adaptive_threshold=3.0))
split_video_ffmpeg("video.mp4", scenes, output_template="scene_$SCENE_NUMBER.mp4")
```

### 2.3 Комбинированные пайплайны

**Whisper + GPT-4o Vision + Gemini synthesis:**

1. `whisper-large-v3` / `whisperX` → транскрипт с word-level timestamps
2. `ffmpeg` → 1 кадр/3 сек + сценовые переходы
3. GPT-4o Vision описывает кадры (батч 5–10) с привязкой к ASR timestamp
4. Gemini 2.5 Pro (2M ctx) получает ASR + кадровые описания → JSON

WhisperX: [GitHub](https://github.com/m-bain/whisperX) — word-level alignment + diarization

**Исследовательские:**
- VideoRAG (NeurIPS 2024) — [arxiv](https://arxiv.org/abs/2502.01549)
- MM-VID (Microsoft) — chapter-level captioning [multimodal-vid](https://multimodal-vid.github.io/)

---

## 3. Структура / главы / сегменты

### 3.1 YouTube chapters
- **Author chapters**: из описания (`00:00 Intro\n02:15 Setup`), парсинг регекспом через YouTube Data API v3
- **Auto-generated chapters** (с 2022/2023): официальной API точки нет, но `yt-dlp --write-info-json` возвращает поле `chapters` (и auto, и manual)

```bash
yt-dlp --write-info-json --skip-download "https://youtube.com/watch?v=..."
```

### 3.2 LLM-driven topic segmentation

Одношаговый промпт (Gemini 2.5 Pro / GPT-5) над транскриптом:

```
Ты редактор. Разбей транскрипт на 5–15 смысловых глав.
Для каждой: start_ts, end_ts, title (5–8 слов),
key_claims (3–5 bullets), tools_mentioned, concepts_mentioned.
Выход: JSON-массив.
```

### 3.3 Специализированные сервисы

| Сервис | Фича | URL |
|---|---|---|
| Twelve Labs Pegasus | API `/generate/chapters` | [docs](https://docs.twelvelabs.io/docs/generate-chapters) |
| Descript | Auto-chapters (semantic + silence) | [AI](https://www.descript.com/ai) |
| Trint | Auto-chapters on enterprise | [trint](https://trint.com/) |
| Happy Scribe | Главы на Business | [hs](https://www.happyscribe.com/) |
| Loom AI | Auto-chapters + titles | [loom ai](https://www.loom.com/ai) |

PySceneDetect + silence detection (`pydub.silence.detect_silence`) — классический не-LLM путь.

---

## 4. Extraction знаний из транскрипта

### 4.1 Single-pass vs multi-pass

**Single-pass**: быстро, теряет нюансы, усредняет тон. Только для meetings.

**Multi-pass (рекомендуется):**
1. Сегментация → главы
2. Per-chapter deep extraction: концепции, цитаты, шаги, caveats
3. Cross-video synthesis: темы, противоречия, consensus
4. Verification pass — проверка цитат по оригиналу (anti-hallucination)

### 4.2 Structured extraction — фреймворки

| Фреймворк | Подход | URL |
|---|---|---|
| Instructor (jxnl) | Pydantic schema + retry. Стандарт. | [instructor](https://python.useinstructor.com/) |
| Outlines | Regex/CFG-constrained generation | [outlines](https://dottxt-ai.github.io/outlines/) |
| Pydantic AI | Агенты с типизированным выходом | [ai.pydantic.dev](https://ai.pydantic.dev/) |
| LangChain `with_structured_output` | Обёртка над tool-calling | [LC structured output](https://python.langchain.com/docs/how_to/structured_output/) |
| LlamaIndex `PydanticProgram` | Schema-driven extraction | [LI program](https://docs.llamaindex.ai/en/stable/examples/output_parsing/llm_program/) |

Пример Pydantic-схемы:

```python
from pydantic import BaseModel
from typing import Literal

class ExpertClaim(BaseModel):
    quote: str
    timestamp: str
    confidence: Literal["asserted", "hedged", "speculative"]
    contradicts: list[str] = []

class Chapter(BaseModel):
    title: str
    mental_models: list[str]
    workflows: list[list[str]]
    opinions: list[ExpertClaim]
    ui_actions: list[str]
```

### 4.3 Knowledge graphs

- **LlamaIndex PropertyGraphIndex** — авто-KG + RAG: [docs](https://docs.llamaindex.ai/en/stable/module_guides/indexing/lpg_index_guide/)
- **Neo4j LLM Knowledge Graph Builder** — веб-UI: [neo4j](https://neo4j.com/labs/genai-ecosystem/llm-graph-builder/)
- **Graphiti (Zep AI)** — temporal KG, хорошо для интервью: [graphiti](https://github.com/getzep/graphiti)
- **Microsoft GraphRAG** — hierarchical community KG для long-form: [graphrag](https://microsoft.github.io/graphrag/)

### 4.4 Multi-agent пайплайны

| Фреймворк | Пригодность | URL |
|---|---|---|
| Haystack 2.x | RAG+extraction production | [haystack](https://haystack.deepset.ai/) |
| LangGraph | Стейт-машина агентов, multi-pass | [langgraph](https://langchain-ai.github.io/langgraph/) |
| CrewAI | Роли (Researcher, Critic, Synthesizer) | [crewai](https://www.crewai.com/) |
| AutoGen (MS) | Conversational agents | [autogen](https://microsoft.github.io/autogen/) |
| Langroid | Multi-agent + tool-use | [langroid](https://langroid.github.io/langroid/) |

---

## 5. Готовые сервисы — сравнение

| Сервис | URL | Что делает | Для long-form экспертного | Цена апр 2026 | RU |
|---|---|---|---|---|---|
| NotebookLM | [notebooklm](https://notebooklm.google/) | YouTube → транскрипт + Audio Overview + Q&A + Mind Map | **Высокое** (Gemini 3.0) | Free; Plus $19.99 | Да |
| Eightify | [eightify](https://eightify.app/) | YouTube-суммаризация по главам | Среднее | $9.99 Pro | Частично |
| Glasp | [glasp](https://glasp.co/youtube-summarizer) | Summary + транскрипт + highlights | Среднее | Free + $10 Pro | Да (ChatGPT integration) |
| NoteGPT | [notegpt](https://notegpt.io/) | YouTube summary, mind map, chapters | Среднее-хорошее | Free + $9.16 Pro | Да |
| Descript | [descript](https://www.descript.com/) | Transcription + editing + AI summary + chapters | **Высокое** (editing-grade) | Hobbyist free; Creator $16; Business $30 | RU транскрипция — да |
| Fireflies.ai | [fireflies](https://fireflies.ai/) | Meeting-focused: recording + summary + action items | Низкое для long-form лекций | Free + $10 Pro + $19 Business | RU транскрипция |
| Otter.ai | [otter](https://otter.ai/) | Meeting transcription + summary | Низкое для лекций | Free + $16.99 Pro | Нет RU официально |
| Summarize.tech | [summarize.tech](https://www.summarize.tech/) | YouTube summary по главам, GPT-based | Среднее | Free + $10 Premium | Частично |
| Notta | [notta](https://www.notta.ai/) | Transcription + summary, 58 языков | Среднее-хорошее, RU support | Free + $14.99 Pro + $27.99 Business | Да |
| Trint | [trint](https://trint.com/) | Enterprise transcription + vocab + chapters | Высокое для транскрипта | Starter $80/мес | Да |
| Happy Scribe | [hs](https://www.happyscribe.com/) | Transcription + subtitles + AI chapters | Высокое | Pay-as-you-go $0.20/мин | Да |

**Итог:** для экспертного long-form — **NotebookLM** (free/Plus) + **Descript** (точный транскрипт с edit) + собственный LLM-пайплайн.

---

## 6. Извлечение ОПЫТА / ТАЦИТНОГО знания

Ключевая проблема: LLM по умолчанию **генерализует** ("хороший prompt должен быть ясным"), стирая уникальные ходы эксперта.

### 6.1 Chain-of-Density (CoD)

5 итераций, каждая добавляет 1–3 сущности без увеличения длины. Результат — плотный конкретный summary. [arxiv](https://arxiv.org/abs/2309.04269)

```
Сгенерируй 5 всё более плотных summaries экспертного видео:
S1: 80 слов, стандартный
S2–S5: каждый раз вставляй 1–3 новых "missing entity"
(конкретный инструмент, число, имя, цитата эксперта), длина 80 слов.
Абстрактные фразы → конкретика.
Вернуть JSON: [{iteration, missing_entities, summary}]
```

### 6.2 Socratic / multi-turn extraction

Вместо "summarize" — последовательность:
1. «Какие НЕочевидные утверждения эксперт делает? Дословные цитаты.»
2. «Какие противоречат стандартному подходу индустрии?»
3. «Когда эксперт делает оговорку (hedge)? Цитату.»
4. «Какие шаги workflow он НЕ объясняет, считая самоочевидными?»
5. «Какие эмоциональные маркеры (раздражение, энтузиазм, сарказм) указывают на скрытые приоритеты?»

### 6.3 Cognitive Apprenticeship framework

Collins, Brown, Newman (1989) — 6 методов передачи экспертизы. [CMU](https://www.cmu.edu/teaching/assessment/assesslearning/cogAppr.html)

```
Для каждого мини-кейса:
1. MODELING: что эксперт сделал пошагово (+ UI-действия)
2. ARTICULATION: как вслух объяснил решение
3. REFLECTION: альтернативы, которые упомянул и отверг
4. SCAFFOLDING: подсказки/правила для новичка
5. HIDDEN: что осталось недосказанным — inferred best guess
```

### 6.4 Expert-in-the-loop

Первый проход LLM → экспертная правка (вы) → второй проход с few-shot на исправлениях. Снижает сглаживание «смелых» мнений.

### 6.5 Промпт-паттерны, которые работают

- **Voice preservation**: «Сохраняй идиоматику и провокационные формулировки дословно. Не парафразируй, если цитата характерна.»
- **Anti-generic filter**: «Отбрось любое утверждение, звучащее как generic-совет из любого курса по X. Оставляй только специфичное для опыта именно этого спикера.»
- **Contrarian flag**: «Помечай `contrarian: true`, если утверждение противоречит общепринятому; добавь `reason_expert_holds_it`.»
- **UI-action bind**: «Каждое утверждение, демонстрируемое на экране, привязывай к скриншоту кадра (timestamp) и описанию действия.»
- **Uncertainty scale**: «`confidence: asserted | hedged | speculative` — на основе глаголов (знаю / думаю / возможно).»

---

## 7. Три пайплайна

### A. Максимум глубины — Archive-grade

Для 1 видео ~45 мин:
1. `yt-dlp -f bestvideo+bestaudio --write-auto-subs --write-info-json URL` → mp4 + субтитры + chapters
2. `whisperX` (large-v3) → word-level timestamps + diarization
3. `ffmpeg` → 1 кадр/2 сек + PySceneDetect `AdaptiveDetector`
4. **Gemini 2.5 Pro native** (YouTube URL) → сегментация + UI-actions в JSON
5. **Параллельно**: GPT-5 Vision батчит сценовые кадры → UI-описания
6. Pydantic-AI агент сливает ASR + chapters + UI-actions по timestamp
7. Multi-pass extraction (CoD + Socratic + Cognitive Apprenticeship) через Instructor
8. KG: LlamaIndex PropertyGraphIndex → граф концепций/экспертов/инструментов
9. Verification: отдельный агент проверяет каждую цитату

**Стоимость для 16 видео × ~12 мин = ~3.25 ч: ~$40–80** (Gemini + GPT-5) + compute Whisper

### B. Оптимум для 16 видео en+ru — Pragmatic

1. Загрузить все 16 в один **NotebookLM** (до 500 sources на Plus) → Q&A + mind map бесплатно
2. Параллельно: `yt-dlp --write-auto-subs` → raw-транскрипты
3. `whisperX` на ru-видео (YouTube auto-subs для ru часто плохие)
4. Один запрос к **Gemini 3.0 Pro** (1M ctx) со всеми транскриптами + промпт §6 → JSON глав, concepts, quotes, workflows
5. Для UI-демо подмножества — отдельно Gemini native video для on-screen UI-actions
6. Ручная валидация топ-10% «смелых» утверждений

**Стоимость: ~$5–15 через Gemini API + $0 NotebookLM**

### C. Быстрый 1-click — Good enough в 5 минут

1. Все 16 видео → NotebookLM (drag YouTube URLs)
2. 5 промптов в чате:
   - "Mind map концепций по всем источникам"
   - "20 неочевидных утверждений экспертов с цитатами и таймкодами"
   - "Workflow-ы шаг за шагом"
   - "Противоречия между источниками"
   - "Audio Overview"
3. Экспорт

**Стоимость: $0–20/мес**

### Канонический формат события

```json
{
  "t": 734.2,
  "source": "interview_03.mp4",
  "asr": "вот здесь я всегда снимаю галочку…",
  "visual_frame": "frames/interview_03/00734.jpg",
  "visual_caption": "Settings panel, cursor on 'Auto-sync' toggle",
  "ui_action": "uncheck Auto-sync",
  "chapter": "Configuration pitfalls",
  "speaker": "S1"
}
```

Jsonl, индекс по `t` — база для RAG + cross-video synthesis.

---

## 8. Матрица решений по типу видео

| Тип видео | Рекомендуемый стек |
|---|---|
| Экранный walkthrough / UI demo | Gemini 2.5/3.0 Pro native (клики+UI state) + PySceneDetect `AdaptiveDetector` + OCR (PaddleOCR/RapidOCR) для промптов/кода |
| Лекция / talking head | whisperX + Gemini 3.0 Pro (single long-context pass) + CoD extraction |
| Интервью / подкаст | whisperX + diarization + multi-agent (CrewAI: Interviewer-summarizer, Expert-voice-extractor, Critic) + Graphiti |
| Конференц-доклад | Whisper + OCR слайдов (ffmpeg keyframes) + Gemini для bind slide↔speech |
| Tutorial с кодом | Gemini native + OCR (PaddleOCR) + отдельный LLM-pass reconstruction кода |
| UI-демо продукта | Twelve Labs Pegasus (auto chapters + events) + Gemini для voice-extraction |

OCR: [PaddleOCR](https://github.com/PaddlePaddle/PaddleOCR), [RapidOCR](https://github.com/RapidAI/RapidOCR)

---

## 9. Red flags

### 9.1 LLM-галлюцинации при summary
**Проявление**: цифры/утверждения, которых нет в транскрипте.
**Митигация**: verification pass — проверка подстрокой в whisperX. [RAGAS faithfulness](https://docs.ragas.io/en/stable/concepts/metrics/faithfulness.html)

### 9.2 Потеря визуальных примеров
**Проявление**: «конкретный промпт на экране» → «эксперт демонстрирует пример промпта» (generic).
**Митигация**: обязательный visual-канал, поле `visual_evidence` в schema.

### 9.3 Сглаживание «смелых» мнений → generic
**Проявление**: «всегда X, никогда Y» → «взвешивать плюсы и минусы».
**Митигация**: anti-generic filter, voice-preservation prompt, дословные цитаты в schema.

### 9.4 Потеря тона / иронии / провокации
**Проявление**: сарказм → утверждение; эмоциональные приоритеты теряются.
**Митигация**: хранить цитату дословно + `tone: [neutral | ironic | emphatic | dismissive]`. Для русского особенно.

### 9.5 Разметка chapters ≠ смысловые границы
**Проявление**: author-YouTube-chapters маркетинговые, не концептуальные.
**Митигация**: всегда перезапускать segmentation через LLM, author-chapters как подсказка.

### 9.6 Hallucinated diarization в интервью
**Проявление**: whisperX путает speakers при overlap, мнение приписано не тому.
**Митигация**: [pyannote-audio 3.x](https://github.com/pyannote/pyannote-audio), ручная проверка mapping.

### 9.7 Ru-ASR хуже en
**Проявление**: whisper large-v3 на ru WER ~8–12% vs ~4% en. Ошибки в терминологии.
**Митигация**: `initial_prompt` с доменным словарём; LLM post-correction; сравнение с YouTube auto-subs для популярных каналов.

### 9.8 Context bleeding в cross-video synthesis
**Проявление**: утверждение A → B.
**Митигация**: `source_video_id` + `source_speaker` + `timestamp` обязательные поля; pass проверки атрибуции.

### 9.9 Over-compression на длинном контексте
**Проявление**: Gemini при 1M ctx «забывает» середину (lost-in-the-middle).
**Митигация**: разбивать по видео, потом synthesis-pass; Needle-in-a-Haystack тест.

### 9.10 Переоценка native-video на UI-демо
**Проявление**: Gemini при 1 FPS пропускает быстрые клики и короткие toasts.
**Митигация**: для UI — поднять до 2 FPS (`MEDIA_RESOLUTION_MEDIUM`) или дублировать через PySceneDetect + OCR.

---

## Ключевые источники

- [Gemini video understanding](https://ai.google.dev/gemini-api/docs/video-understanding)
- [Gemini pricing](https://ai.google.dev/gemini-api/docs/pricing)
- [NotebookLM video uploads](https://blog.google/technology/ai/notebooklm-video-uploads/)
- [OpenAI vision](https://platform.openai.com/docs/guides/vision)
- [OpenAI pricing](https://openai.com/api/pricing/)
- [Anthropic vision](https://docs.anthropic.com/en/docs/build-with-claude/vision)
- [Twelve Labs pricing](https://www.twelvelabs.io/pricing)
- [Qwen2.5-VL](https://qwenlm.github.io/blog/qwen2.5-vl/)
- [Chain-of-Density](https://arxiv.org/abs/2309.04269)
- [Cognitive Apprenticeship](https://www.cmu.edu/teaching/assessment/assesslearning/cogAppr.html)
- [Instructor](https://python.useinstructor.com/)
- [Microsoft GraphRAG](https://microsoft.github.io/graphrag/)
- [LlamaIndex PropertyGraphIndex](https://docs.llamaindex.ai/en/stable/module_guides/indexing/lpg_index_guide/)
- [WhisperX](https://github.com/m-bain/whisperX)
- [PySceneDetect](https://www.scenedetect.com/)
- [Graphiti (temporal KG)](https://github.com/getzep/graphiti)

---

**Рекомендация под задачу пользователя** (16 видео × ~12 мин): **Пайплайн B** — Gemini 3.0 Pro + NotebookLM + whisperX для ru; добавить native-video pass для UI-демо подмножества; Pydantic-schema с полями `quote`, `timestamp`, `tone`, `confidence`, `visual_evidence`, `contrarian`. Бюджет ~$10–15 API + 4–6 ч инженерной работы.
