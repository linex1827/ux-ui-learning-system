# 04_pipeline/prompts — Claude prompts для Phase 2

> 2 промпта для extraction knowledge base из 16 транскриптов через Claude Opus 4.7 (1M context).

## Файлы

| # | Prompt | Назначение | Время в Claude |
|---|--------|------------|----------------|
| 1 | [`10_per_video_card.md`](10_per_video_card.md) | 16 транскриптов → 16 карточек (per-video) | ~5 мин compute, ~30 мин активно |
| 2 | [`11_cross_kb_extraction.md`](11_cross_kb_extraction.md) | 16 карточек → 5 cross-KB файлов | ~5 мин compute, ~30 мин активно |

## Workflow

### Step 1 — Per-video cards

1. Открыть Claude.ai, выбрать **Opus 4.7** model (требует Pro $20+ или Max plan)
2. Создать новый chat, проверить что включён 1M context window
3. Скопировать содержимое [`10_per_video_card.md`](10_per_video_card.md) в первое сообщение
4. **Прикрепить все 16 `.txt`** из `../raw/` (drag-and-drop в чат)
5. Submit
6. Получить 16 карточек как single response (split при необходимости)
7. Save каждую карточку → `../knowledge_base/summaries/NN_<slug>.md`

### Step 2 — Cross-synthesis

1. В **том же чате** (контекст с 16 карточками сохранён)
2. Скопировать содержимое [`11_cross_kb_extraction.md`](11_cross_kb_extraction.md) в новое сообщение
3. Submit
4. Получить 5 cross-KB файлов
5. Save → `../knowledge_base/CONCEPTS_ALL.md`, `EXPERT_OPINIONS_ALL.md`, `WORKFLOWS_ALL.md`, `PROMPTS_ALL.md`, `TOOLS_ALL.md`

### Step 3 — Manual INDEX assembly

Создать `../knowledge_base/INDEX.md` вручную (template в `11_cross_kb_extraction.md` § Next).

### Step 4 — Verification

```bash
cd ../raw

# Спот-чек цитат (5 из EXPERT_OPINIONS_ALL)
for quote in "цитата1" "цитата2" "цитата3" "цитата4" "цитата5"; do
  grep -l "${quote}" *.srt && echo "✓ найдено" || echo "❌ галлюцинация"
done

# Спот-чек промптов (5 из PROMPTS_ALL)
# Аналогично через grep в *.txt
```

Если **>2 из 5** не найдены — re-run Phase 2 с уточнением "не галлюцинируй timestamps, верифицируй grepом".

---

## Rate limits & token economics

**Claude Pro $20/мес:**
- Opus 4.7 — лимит ~10-45 messages / 5 hours
- 16 транскриптов × ~10K tokens = 160K input tokens (укладывается в 1M)
- Output 16 карточек × ~3K tokens = 48K
- Phase 1 в Pro plan = ~30-50% недельного лимита

**Claude Max $100-200/мес:**
- Лимиты в 5-20× выше Pro
- Удобнее для multi-iteration cleanup

**Recommended:** один полный pipeline run на Pro plan, или итеративные улучшения на Max plan.

---

## Что НЕ делать

- **Не запускай оба промпта в один submit** — output получится >100K tokens, обрезается
- **Не используй Sonnet** для cross-synthesis — теряет связи между источниками. Только Opus
- **Не пытайся через API** без 1M ctx feature flag — обычная default Anthropic API даёт 200K, мало для 16 видео
- **Не верь output без верификации** — Claude может галлюцинировать timestamps. §Verification обязателен

---

## Cross-references

- [`../README.md`](../README.md) — общий pipeline overview
- [`../scripts/README.md`](../scripts/README.md) — bash scripts (Phase 1)
- [`../knowledge_base/README.md`](../knowledge_base/README.md) — что хранится в KB
- [`../../01_plan/PLAN.md`](../../01_plan/PLAN.md) — master pipeline plan
- [`../../02_reference/research/claude_ecosystem.md`](../../02_reference/research/claude_ecosystem.md) — Claude limits, models, MCP
