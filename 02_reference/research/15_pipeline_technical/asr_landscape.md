# ASR (Speech-to-Text) ландшафт — апрель 2026

> Источник: research-агент с web-доступом, 2026-04-20.

Задача контекста: 16 YouTube-видео (en + ru, 5–20 мин, UI-демо AI-инструментов, суммарно 3.25 ч). Требования — точность en+ru, word-level timestamps, опционально OCR экранного текста и диаризация.

## 1. Локальные open-source ASR

| Модель | Параметры | WER en | WER ru | Word TS | Диаризация | Mac-оптимум | URL |
|---|---|---|---|---|---|---|---|
| Whisper large-v3 | 1.55B | ~6.4% avg, LibriSpeech clean ~2–3% | 9.84% CV | да (через align/whisperx) | нет | MLX / whisper.cpp + CoreML | [HF](https://huggingface.co/openai/whisper-large-v3-turbo) |
| Whisper large-v3-turbo | 809M | ~7.75% | чуть выше v3 | да | нет | MLX Turbo идеально | [HF](https://huggingface.co/openai/whisper-large-v3-turbo) |
| Distil-Whisper | ~756M | ~в пределах 1% от large-v3 | en-only | да | нет | faster-whisper/MLX | [Northflank 2026](https://northflank.com/blog/best-open-source-speech-to-text-stt-model-in-2026-benchmarks) |
| NVIDIA Canary-Qwen-2.5B | 2.5B | **5.63% avg (лидер Open ASR)** | en-only | да | нет | CUDA, медленно на Mac | [HF blog](https://huggingface.co/blog/open-asr-leaderboard) |
| NVIDIA Canary-1B-v2 | 1B | сильный | **ru/uk + 23 EU** | да | нет | NeMo, Mac слабо | [NVIDIA](https://blogs.nvidia.com/blog/speech-ai-dataset-models/) |
| NVIDIA Parakeet-TDT-0.6B-v3 | 600M | ~6.1% | **ru среди 25 EU, ~6.34% avg** | да | нет | NeMo | [arxiv](https://arxiv.org/abs/2509.14128) |
| Qwen3-ASR-1.7B | 1.7B | 5.76% avg | ru поддержан | да | нет | — | [HF leaderboard](https://huggingface.co/spaces/hf-audio/open_asr_leaderboard) |
| **GigaAM-v3 (Sber)** | 220–240M | n/a (ru-only) | **open-domain 2.6–3.0% WER; avg 8.4% сложные домены** | да | VAD pyannote 4.0 | CPU/Metal ok | [ai-sage/GigaAM-v3](https://huggingface.co/ai-sage/GigaAM-v3) |
| Vosk / wav2vec | — | 15–25% | 12–20% | да | нет | CPU | [alphacephei](https://alphacephei.com/nsh/2024/04/14/russian-models.html) |

### Топ-5 карточек

**1. faster-whisper (CTranslate2)** — универсальная рабочая лошадь.
```bash
pip install faster-whisper
```
На Mac GPU-ускорения нет (CUDA-only), но [Apple Accelerate CPU-бэкенд](https://pypi.org/project/ctranslate2/) даёт ~17× realtime на M-чипах. Word timestamps + VAD + batched inference.

**2. MLX-Whisper / Lightning-Whisper-MLX** — нативный Apple Silicon.
```bash
pip install mlx-whisper
```
[mlx-whisper](https://github.com/ml-explore/mlx-examples): ~29.7× realtime на base. [lightning-whisper-mlx](https://github.com/mustafaaljadery/lightning-whisper-mlx): ~36.4× realtime, «10× быстрее whisper.cpp». Идеально для M3/M4.

**3. whisper.cpp + Core ML** — минимум зависимостей.
```bash
git clone https://github.com/ggml-org/whisper.cpp && make
```
Core ML + Metal: [8–12× ускорение над CPU-only](https://news.ycombinator.com/item?id=43880345).

**4. WhisperX** — word-level + диаризация в одном пайплайне.
```bash
pip install whisperx
```
Связка faster-whisper + wav2vec2 forced alignment + pyannote-audio 3.1. Настоящие per-word timestamps (обычный Whisper использует cross-attention approximation).

**5. GigaAM-v3 (Sber, MIT)** — лучший open-source для русского.
```python
from transformers import AutoModel
model = AutoModel.from_pretrained("ai-sage/GigaAM-v3", revision="e2e_rnnt", trust_remote_code=True)
transcription = model.transcribe("example.wav")
```
220M параметров, 700k часов русской речи. [2.6% WER (RNNT) / 3.0% (CTC)](https://huggingface.co/ai-sage/GigaAM-v3). В side-by-side с Whisper-large-v3 на русском — [70:30 по Gemini-as-judge](https://github.com/salute-developers/GigaAM).

## 2. Cloud APIs

| Провайдер | Модель | WER en | WER ru | $/ч batch | Word TS | Диаризация | Streaming | URL |
|---|---|---|---|---|---|---|---|---|
| OpenAI | Whisper API | ~6.4% | ~9.8% | $0.36 | partial | нет | нет | [pricing](https://developers.openai.com/api/docs/pricing) |
| OpenAI | gpt-4o-transcribe | **2.46% (claim)** | лучше Whisper | $0.36 | нет | нет | нет | [audio](https://openai.com/index/introducing-our-next-generation-audio-models/) |
| OpenAI | gpt-4o-mini-transcribe | хуже 4o | — | $0.18 | нет | нет | нет | [costgoat](https://costgoat.com/pricing/openai-transcription) |
| AssemblyAI | Universal-3 Pro | лидер mult. WER | **ru НЕ в 6 языках Pro** | $0.21 | да | +$0.02/ч | $0.45/ч | [pricing](https://www.assemblyai.com/pricing) |
| AssemblyAI | Universal-2 | 6–7% | ru среди 99 | $0.15 | да | +$0.02/ч | $0.15/ч | [pricing](https://www.assemblyai.com/pricing) |
| Deepgram | Nova-3 multilingual | ~5% | **ru поддержан, −34% WER agg** | $0.55 / $0.0092/мин | да | да | да | [pricing](https://deepgram.com/pricing) |
| Rev AI | Reverb | ~5% | en-only | $0.20 | да | да | нет | [pricing](https://www.rev.ai/pricing) |
| Rev AI | Whisper Fusion | ~6% | ~10% | $0.30 | да | да | нет | [pricing](https://www.rev.ai/pricing) |
| Google | STT v2 / Chirp 2 | — | ru есть | $0.96 / $0.18 dynamic | да | да | да | [pricing](https://cloud.google.com/speech-to-text/pricing) |
| Gladia | Solaria-1 | — | ru в 100+ | $0.61 / $0.20 Growth | да | встроено | есть | [pricing](https://www.gladia.io/pricing) |
| Speechmatics | Ursa (Pro) | 4–6% | ru среди 55+ | от $0.24 | да | да | да | [pricing](https://www.speechmatics.com/pricing) |
| **ElevenLabs** | Scribe v2 | **2.3% (лидер AA)** | **≤5% (Excellent)** | $0.40 | да | да | $0.28+ realtime | [speech-to-text](https://elevenlabs.io/speech-to-text) |
| Mistral | Voxtral Small | 2.9% | — | ~$0.24 | да | нет | нет | [AA](https://artificialanalysis.ai/speech-to-text) |

### Bottom-line для 3.25 часа аудио

| Провайдер | Стоимость 3.25 ч |
|---|---|
| AssemblyAI Universal-2 | **$0.49** |
| gpt-4o-mini-transcribe | **$0.59** |
| Google STT v2 (dynamic batch) | **$0.59** |
| Rev AI Reverb | **$0.65** |
| Speechmatics Pro | ~**$0.78** |
| gpt-4o-transcribe | **$1.17** |
| ElevenLabs Scribe v2 | **$1.30** |
| Deepgram Nova-3 multilingual | **$1.79** |
| Gladia Solaria (Starter) | **$1.98** |
| AWS Transcribe | **$4.68** |
| **Локально (MLX/faster-whisper)** | **$0** + 10–20 мин |

## 3. Диаризация

Для UI-демо с одним ведущим обычно не нужна. Для интервью/диалога:
- **Локально:** [pyannote-audio 3.1](https://huggingface.co/pyannote/speaker-diarization-3.1) — PyTorch без onnxruntime, MPS через `pipeline.to("mps")`. Известны [баги таймкодов на M1](https://github.com/pyannote/pyannote-audio/issues/1337) — используйте CPU для стабильности.
- **WhisperX** — инкапсулирует pyannote + alignment, одна команда, .srt с speaker labels.
- **Cloud** — встроено у AssemblyAI, Deepgram, Rev, Gladia.

## 4. YouTube auto-captions

```bash
yt-dlp --write-auto-sub --sub-lang "ru,en" --sub-format json3 --skip-download URL
```
Формат: vtt, ttml, srv1–3, json3. YouTube auto-captions на русском [заметно слабее английских](https://support.google.com/youtube/answer/6373554?hl=en). Типичный WER ru: 15–25%, без пунктуации и капитализации.

**Когда хватает:** черновое summary, английские видео с чёткой дикцией.
**Когда не хватает:** русский, технический жаргон (MCP/RAG/tool calling/Claude), фоновая музыка, быстрая речь.

Для UI-демо про AI-инструменты **рекомендую локальный Whisper/GigaAM** — YouTube auto-subs дадут слишком много ошибок в терминологии.

## 5. OCR для экранного текста

| Движок | Лицензия | RU | Точность | Скорость | Цена | URL |
|---|---|---|---|---|---|---|
| Tesseract 5 | Apache 2.0 | rus traineddata | хороший на чистых шрифтах | очень быстро | $0 | [koncile](https://www.koncile.ai/en/ressources/paddleocr-analyse-avantages-alternatives-open-source) |
| EasyOCR | Apache 2.0 | да (Cyrillic) | средний-высокий | средне, PyTorch | $0 | [CodeSOTA](https://www.codesota.com/ocr/tesseract-vs-easyocr) |
| **PaddleOCR 3 / PP-OCRv5** | Apache 2.0 | да | **топ на сложных layout** | быстро | $0 | [tenorshare](https://www.tenorshare.com/ocr/paddleocr.html) |
| PaddleOCR-VL (март 2026) | Apache 2.0 | да | бьёт GPT-5.4, Gemini 2.5 Pro | GPU | $0 | [bitget](https://www.bitget.com/academy/compare-tesseract-ocr-vs-open-source-ocr-tools-for-accuracy-speed-india-2026) |
| RapidOCR | Apache 2.0 | да (из PaddleOCR) | близко к Paddle | очень быстро (ONNX) | $0 | [IntuitionLabs](https://intuitionlabs.ai/articles/non-llm-ocr-technologies) |
| Google Cloud Vision | closed | да | high | быстро | $1.50/1000 изобр. | [buildmvpfast](https://www.buildmvpfast.com/alternatives/google-vision) |
| AWS Textract | closed | да | топ для форм | средне | $1.50/1000 стр., $15/1000 tables | [pricing](https://aws.amazon.com/textract/pricing/) |
| Azure Document Intelligence | closed | да | high | быстро | $1.50/1000 стр. | [aiproductivity](https://aiproductivity.ai/blog/best-ocr-tools-2026/) |

### Стратегия для UI-демо видео

1. Извлечь кадры-кандидаты: `ffmpeg -vf "select='gt(scene,0.3)'"` → ~20–60 ключевых кадров на 10-мин видео
2. Дедупликация через perceptual hash (pHash)
3. OCR: **PaddleOCR 3 / RapidOCR локально** — $0, Cyrillic ok
4. Для 16 видео × ~30 кадров = ~480 изображений. Cloud: $0.72 (Google Vision); локально: $0

## 6. Независимые бенчмарки

### Open ASR Leaderboard (en) — [huggingface.co/spaces/hf-audio/open_asr_leaderboard](https://huggingface.co/spaces/hf-audio/open_asr_leaderboard)

1. CohereLabs/cohere-transcribe-03-2026 — **5.42%**
2. IBM Granite 4.0 1B — 5.52%
3. NVIDIA Canary-Qwen-2.5B — 5.63%
4. IBM Granite-Speech-3.3-8B — 5.74%
5. Qwen3-ASR-1.7B — 5.76%
6. Whisper large-v3 — ~6.43% (RTFx 68)
7. NVIDIA Parakeet CTC 1.1B — 6.68% (RTFx 2794 — чемпион скорости)

### ArtificialAnalysis Speech-to-Text — [artificialanalysis.ai/speech-to-text](https://artificialanalysis.ai/speech-to-text)

| Модель | WER | RTFx | $/1000 мин |
|---|---|---|---|
| **ElevenLabs Scribe v2** | **2.3%** | 31.4 | $6.67 |
| Google Gemini 3 Pro (High) | 2.9% | 7.1 | $18.40 |
| Mistral Voxtral Small | 2.9% | 66.9 | $4.00 |
| AssemblyAI Universal-3 Pro | 3.2% | 81.6 | $3.50 |
| OpenAI Whisper Large v2 | 4.2% | 30.0 | $6.00 |
| Deepgram Nova-2 | 5.5% | 485.1 | — |

### Русский

- [Russian ASR Leaderboard (Vikhrmodels)](https://huggingface.co/spaces/Vikhrmodels/Russian_ASR_Leaderboard)
- Whisper large-v3 на Common Voice RU: [9.84% WER](https://huggingface.co/antony66/whisper-large-v3-russian). Fine-tune на CV17 снижает до 6.39%.
- **GigaAM-v3:** 2.6% (RNNT) / 3.0% (CTC) на open datasets ([ai-sage/GigaAM-v3](https://huggingface.co/ai-sage/GigaAM-v3))
- **ElevenLabs Scribe:** русский категория Excellent (≤5%)
- **Deepgram Nova-3 multilingual:** −34% WER agg, code-switching ru↔en ([deepgram.com](https://deepgram.com/learn/nova-3-multilingual-major-wer-improvements-across-languages))

## 7. Три рекомендованных стека

### A. Максимум качества ($$)

```
1. ffmpeg -i video.mp4 -ar 16000 -ac 1 audio.wav
2. Язык-детектор (silero-vad + lang-id ИЛИ заранее)
3. RU → GigaAM-v3 (e2e_rnnt + пунктуация)
4. EN → ElevenLabs Scribe v2 API ИЛИ Whisper large-v3 (MLX)
5. WhisperX для word-TS alignment
6. pyannote 3.1 (CPU) — опциональная диаризация
7. OCR: PaddleOCR 3 по scene-change кадрам
8. Merge: JSON schema с words + speaker + on_screen_text
```
**Стоимость: ~$1.30** (ElevenLabs на en) + **$0** (GigaAM локально). **Время: ~20 мин на 3.25 ч.**

### B. Оптимум ($ / free)

```
1. ffmpeg → audio.wav 16kHz mono
2. MLX-Whisper large-v3-turbo (M-chip, ~30× realtime)
3. WhisperX если нужны word-TS
4. RapidOCR (rapidocr-onnxruntime) на scene-change кадрах
5. JSON/YAML output
```
**Стоимость: $0. Время: 10–15 мин на M2/M3.**

```bash
pip install mlx-whisper
mlx_whisper audio.wav --model mlx-community/whisper-large-v3-turbo \
  --output-format json --word-timestamps True
```

### C. Быстрый минимум ($0)

```
1. yt-dlp --write-auto-sub --sub-lang "ru,en" --sub-format json3 --skip-download URL
2. Если auto-sub нет → Whisper-small через faster-whisper CPU
3. OCR пропустить (скрин-граб вручную)
```
**Стоимость: $0. Время: ~5 мин на 3.25 ч.**

## 8. Red flags

- **Whisper галлюцинации на тишине.** VAD обязателен ([PR #1838](https://github.com/openai/whisper/pull/1838), [Calm-Whisper](https://arxiv.org/html/2505.12969v1)). В faster-whisper и WhisperX `vad_filter=True`.
- **Повторы фраз (looping)** на low-quality audio. Митигация: `condition_on_previous_text=False`, `temperature=[0.0, 0.2, 0.4, 0.6, 0.8]` fallback.
- **Доменная терминология** (MCP, Claude, RAG, tool calling, LangChain) искажается в ru-транскрипте. Лучшее: **initial_prompt** со списком терминов. Deepgram Nova-3 и AssemblyAI U-3 Pro — [keyterm prompting](https://www.assemblyai.com/pricing).
- **Ru-en code-switching** — классика для AI-видео. **Deepgram Nova-3** единственный с [официальной поддержкой code-switching между 10 языками](https://deepgram.com/learn/nova-3-multilingual-major-wer-improvements-across-languages).
- **Фоновая музыка / интро** → source hallucinations. Demucs/spleeter или VAD.
- **Длинные монологи без пауз** → обрывы слов на 30-сек чанках. WhisperX VAD-chunking.
- **Word-timestamps ≠ реальным границам** в base Whisper (±200–500 мс). WhisperX + wav2vec2 или GigaAM-v3 (CTC).
- **Universal-3 Pro НЕ поддерживает ru** — только en/es/de/fr/pt/it. Для ru — Universal-2.
- **CTranslate2 на Mac CPU-only** — GPU только CUDA. На Apple Silicon — MLX-Whisper.

## Итоговая рекомендация

Для 16 видео (en+ru, 3.25 ч, UI-демо про AI) **оптимум — стек B** (MLX-Whisper large-v3-turbo локально + WhisperX для word-TS + RapidOCR для скринов). Бесплатно, <20 мин на всё, качество достаточное для поиска и summary. Для максимальной ru-точности — **GigaAM-v3** на ru-части. Для максимальной en — **ElevenLabs Scribe v2** ($0.40/ч, 2.3% WER).

Post-процессинг транскриптов (cleanup терминологии, извлечение цитат) — Claude/GPT поверх raw JSON: они автоматически чинят большую часть ошибок распознавания AI-специфичной лексики.
