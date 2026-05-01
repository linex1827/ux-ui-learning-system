#!/bin/bash
# 03_verify_transcripts.sh — sanity check 16 транскриптов
# Output: report формата ID | Lines | Chars | Lang-hint
# Если что-то < expected — re-run 02_batch_transcribe.sh для конкретного ID

set -euo pipefail

PIPELINE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${PIPELINE_DIR}/raw"

[[ -f metadata.json ]] || { echo "ERROR: metadata.json отсутствует"; exit 1; }

echo "=== Verify transcripts ==="
echo ""
printf "%-15s | %-7s | %-7s | %-8s | %s\n" "ID" "Lines" "Chars" "Lang" "Status"
echo "------------------------------------------------------------"

issues=0
for id in $(jq -r '.[].id' metadata.json); do
  if [[ ! -f "${id}.txt" ]]; then
    printf "%-15s | %-7s | %-7s | %-8s | %s\n" "${id}" "MISS" "0" "?" "❌ NO TXT"
    issues=$((issues + 1))
    continue
  fi

  lines=$(wc -l < "${id}.srt" 2>/dev/null || echo "0")
  chars=$(wc -c < "${id}.txt" 2>/dev/null || echo "0")
  ru_count=$(LC_ALL=C grep -c '[а-яА-Я]' "${id}.txt" 2>/dev/null || echo 0)

  # Language detection: >100 cyrillic chars = ru
  if [[ ${ru_count} -gt 100 ]]; then
    lang="ru"
  else
    lang="en"
  fi

  # Quality status
  status="✓ OK"
  if [[ ${chars} -lt 1000 ]]; then
    status="⚠️ short"
    issues=$((issues + 1))
  fi
  if [[ ${chars} -lt 100 ]]; then
    status="❌ FAIL"
    issues=$((issues + 1))
  fi

  printf "%-15s | %-7s | %-7s | %-8s | %s\n" "${id}" "${lines}" "${chars}" "${lang}" "${status}"
done

echo ""
if [[ ${issues} -eq 0 ]]; then
  echo "✓ Все транскрипты OK. Готов к Phase 2 (KB extraction в Claude)."
  echo ""
  echo "Next: открыть Claude (Opus 4.7, Pro plan), скопировать prompts/10_per_video_card.md,"
  echo "      прикрепить все 16 .txt файлов, submit."
else
  echo "⚠️ Найдено ${issues} проблем. Re-run 02_batch_transcribe.sh для упавших ID."
fi
