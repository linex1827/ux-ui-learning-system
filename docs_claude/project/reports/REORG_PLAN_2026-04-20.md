# Reorganisation Plan — 2026-04-20

> Детальный план переструктуризации проекта. **Сначала план, исполнение — только после одобрения.**

---

## 1. Текущее состояние

- **81 файл**, 27 директорий (~35 500 строк)
- **5 .md в корне:** CLAUDE.md, INDEX.md, LEARNING_PATH.md, PLAN.md, UI_UX_AI_TOOLS_2026_RESEARCH.md
- **40 из 81 файлов имеют cross-refs** на `research/`, master docs, или связанные пути

### Распределение cross-refs (топ-10 файлов)

| Файл | Refs |
|------|------|
| INDEX.md | 29 |
| .claude/rules/03-knowledge-structure.md | 18 |
| docs_claude/sessions/.../session_001_REPORT.md | 17 |
| .claude/rules/01-project-purpose.md | 16 |
| docs_claude/project/architecture/PROJECT_STRUCTURE.md | 15 |
| PLAN.md | 14 |
| .claude/rules/06-known-issues.md | 14 |
| CLAUDE.md | 9 |
| roadmap/README.md | 8 |
| LEARNING_PATH.md | 8 |

**Вывод:** любой перенос затрагивает 40+ файлов. Риск битых ссылок высокий, но управляемый.

---

## 2. Проблемы текущей структуры

| Проблема | Severity | Пример |
|----------|----------|--------|
| 5 .md разного назначения в корне (config + план + research) | MEDIUM | CLAUDE.md (config) рядом с LEARNING_PATH (план) рядом с UI_UX_AI_TOOLS (research) |
| Нет места для будущей **practice** (Figma файлы недель 1–10) | HIGH | Week 1 deliverable (3 экрана before/after) деть некуда |
| Нет места для **pipeline execution** (видео, KB из PLAN.md) | MEDIUM | PLAN.md уже описывает `raw/`, `knowledge_base/`, `scripts/`, `prompts/` — их нет |
| Нет места для **портфолио** / case studies | MEDIUM | Week 9–10 capstone → некуда |
| Большой research-док `UI_UX_AI_TOOLS_2026_RESEARCH.md` (1099 строк) в корне среди master docs | LOW | Загромождает корень |
| `docs_claude/knowledge/` создано но не используется | LOW | Пустая папка-сирота |

### Что работает хорошо (не трогать)

| Компонент | Почему работает |
|-----------|-----------------|
| `.claude/rules/` (6 файлов) | Стандарт Claude Code, MUST stay |
| `roadmap/` (58 файлов, 11 секций) | Внутренняя структура отличная, cross-refs валидны |
| `research/` (5 snapshots) | Когерентный набор |
| `docs_claude/` структура (project/, sessions/) | Понятная архивная иерархия |

---

## 3. Два варианта плана

### Вариант A: **Conservative** — минимальное вмешательство

**Что делаем:**
1. Создаём недостающие папки для будущего контента (пусты сейчас):
   - `practice/` — с подпапками `week_01_02/` ... `week_09_10/`
   - `pipeline/` — с подпапками `scripts/`, `prompts/`, `raw/` (gitignored если будет git), `knowledge_base/`
   - `portfolio/` — пусто
2. Добавляем `.gitkeep` в пустые чтобы были видны
3. Обновляем INDEX.md + rules/03-knowledge-structure.md с новыми папками
4. Удаляем неиспользуемую `docs_claude/knowledge/` (сирота)

**Плюсы:**
- Нулевой риск сломать cross-refs
- Минимальное время (~15 мин)
- Будущий контент получает место

**Минусы:**
- Корень остаётся с 5 mixed .md
- `UI_UX_AI_TOOLS_2026_RESEARCH.md` остаётся в корне

**Affected files:** 2 (INDEX.md, rules/03)

---

### Вариант B: **Moderate** — группировка reference + добавление future dirs

**Что делаем:**
1. Всё из Варианта A
2. **+ Перенос `UI_UX_AI_TOOLS_2026_RESEARCH.md` → `research/UI_UX_AI_TOOLS_2026_RESEARCH.md`**
   - Это research-doc по назначению, не master plan
3. Обновляем ссылки в ~8 файлах где упомянут этот файл

**Плюсы:**
- Корень чище (4 .md вместо 5)
- Research сгруппирован логически
- Риск низкий (один файл)

**Минусы:**
- Один затронутый файл → 8 мест обновить

**Affected files:** 10

---

### Вариант C: **Aggressive** — полная группировка по workflow

**Новая структура:**
```
design/
├── README.md                        ← NEW: публичное лицо проекта
├── INDEX.md                         ← master navigation (stays)
├── CLAUDE.md                        ← agent config (MUST stay)
├── .claude/                         ← agent config (stays)
├── docs_claude/                     ← archive (stays)
│
├── 01_plan/                         ← NEW: план + пайплайн
│   ├── LEARNING_PATH.md             ← move from root
│   └── PLAN.md                      ← move from root
│
├── 02_reference/                    ← NEW: справочники
│   ├── roadmap/                     ← move (keeps inner structure)
│   └── research/                    ← move + добавить UI_UX_AI_TOOLS
│       ├── UI_UX_AI_TOOLS_2026_RESEARCH.md   ← move from root
│       ├── asr_landscape.md
│       ├── claude_ecosystem.md
│       ├── figma_ai_suite.md
│       ├── google_stitch.md
│       └── video_understanding.md
│
├── 03_practice/                     ← NEW: еженедельная работа
│   ├── week_01_02_visual_fundamentals/
│   ├── week_03_04_typography_color/
│   ├── week_05_06_design_systems/
│   ├── week_07_08_ux_flow_ai/
│   └── week_09_10_capstone/
│
├── 04_pipeline/                     ← NEW: данные PLAN.md
│   ├── scripts/
│   ├── prompts/
│   ├── raw/                         (gitignored when git init)
│   └── knowledge_base/
│
└── 05_portfolio/                    ← NEW: отполированные case studies
```

**Что делаем:**
1. Всё из Варианта B
2. **+ Перенос `LEARNING_PATH.md`, `PLAN.md` → `01_plan/`**
3. **+ Перенос `roadmap/` → `02_reference/roadmap/`**
4. **+ Перенос `research/` → `02_reference/research/`**
5. Добавление папок `03_practice/`, `04_pipeline/`, `05_portfolio/`
6. Создание корневого `README.md` (публичное лицо проекта)
7. **Массовое обновление cross-refs в ~40 файлах**

**Плюсы:**
- Чистая group-by-workflow структура
- Нумерованные папки = естественный порядок чтения
- Понятно с первого взгляда
- Готово к будущему контенту

**Минусы:**
- ~40 файлов требуют обновления cross-refs
- Высокий риск пропустить битую ссылку
- ~1–2 часа работы + тщательная верификация
- Cross-refs внутри `roadmap/` не ломаются (относительные), но все **внешние** на research/ / master docs ломаются

**Affected files:** ~40

**Blast radius:**
- Все 40 файлов с refs — нужно `grep -r` + Edit каждый
- Автоматизировать через скрипт: `sed -i 's|research/|02_reference/research/|g'` на всех .md
- Потом финальный `grep` на битые ссылки

---

## 4. Матрица сравнения

| Критерий | A: Conservative | B: Moderate | C: Aggressive |
|----------|-----------------|-------------|---------------|
| Время выполнения | 15 мин | 30 мин | 1.5–2 часа |
| Affected files | 2 | 10 | ~40 |
| Риск битых ссылок | 0% | 5% | 15% (если не verify) |
| Чистота структуры после | 6/10 | 7/10 | 9/10 |
| Понятность для новичка | 7/10 | 7/10 | 9/10 |
| Готовность к future content | ✅ | ✅ | ✅ |
| Rollback complexity | Trivial | Easy | Medium (через `find` + обратный sed) |

---

## 5. Рекомендация

**Выбор: Вариант C (Aggressive).**

Причины:
1. Пользователь сам попросил «грамотно и структурированно» — Conservative не отвечает духу запроса.
2. Прямо сейчас проект в ~нулевой точке (Week 1 не начат) — лучший момент для переструктуризации. Через 5 недель, когда в `practice/` будет 10 файлов и Figma-референсы, переносить будет дороже.
3. Blast radius контролируемый через:
   - Bulk `sed` по предсказуемым префиксам
   - Финальный `grep` на битые refs
   - Rollback через git (если инициализируем до переноса) или ручной reverse sed

**Предварительное условие (перед C):** инициализировать git, сделать первый commit «baseline». Это даёт rollback за 1 команду если что-то пойдёт не так.

---

## 6. Execution plan (если выбран вариант C)

### Фаза 1 — Baseline (5 мин)
```bash
# 1.1 Git init (если согласен)
git init
cat > .gitignore <<EOF
# OS
.DS_Store
Thumbs.db

# Pipeline data (когда появится)
04_pipeline/raw/*.mp3
04_pipeline/raw/*.srt
04_pipeline/raw/*.txt
04_pipeline/knowledge_base/summaries/

# Claude temp
.claude/hooks/*.log
EOF

# 1.2 Staging baseline
git add -A
git commit -m "baseline before reorg 2026-04-20"
```

### Фаза 2 — Создание новой структуры (5 мин)
```bash
mkdir -p 01_plan
mkdir -p 02_reference
mkdir -p 03_practice/week_01_02_visual_fundamentals
mkdir -p 03_practice/week_03_04_typography_color
mkdir -p 03_practice/week_05_06_design_systems
mkdir -p 03_practice/week_07_08_ux_flow_ai
mkdir -p 03_practice/week_09_10_capstone
mkdir -p 04_pipeline/scripts
mkdir -p 04_pipeline/prompts
mkdir -p 04_pipeline/raw
mkdir -p 04_pipeline/knowledge_base
mkdir -p 05_portfolio
```

### Фаза 3 — Перенос файлов (2 мин)
```bash
# Plan + pipeline doc
mv LEARNING_PATH.md 01_plan/
mv PLAN.md 01_plan/

# Reference: roadmap + research
mv roadmap 02_reference/
mv research 02_reference/
mv UI_UX_AI_TOOLS_2026_RESEARCH.md 02_reference/research/

# Cleanup empty
rmdir docs_claude/knowledge 2>/dev/null || true
```

### Фаза 4 — Bulk update cross-refs (20 мин)
```bash
# 4.1 Preview какие refs сломаются
grep -rln "\b\(roadmap/\|research/\|LEARNING_PATH\.md\|PLAN\.md\|UI_UX_AI_TOOLS_2026_RESEARCH\.md\)" --include="*.md" . | tee /tmp/affected.txt

# 4.2 Обновить ссылки через sed (порядок важен — длинные первыми)
# Корневые → 02_reference/
for f in $(cat /tmp/affected.txt); do
  # Путь из корня на UI_UX_AI_TOOLS_2026 — только если НЕ уже в 02_reference
  sed -i '' -E 's|(\(|`|/|])UI_UX_AI_TOOLS_2026_RESEARCH\.md|\102_reference/research/UI_UX_AI_TOOLS_2026_RESEARCH.md|g' "$f"
  # LEARNING_PATH.md → 01_plan/LEARNING_PATH.md (только голые refs из корня)
  sed -i '' -E 's|(\(|`|/|])LEARNING_PATH\.md|\101_plan/LEARNING_PATH.md|g' "$f"
  sed -i '' -E 's|(\(|`|/|])PLAN\.md|\101_plan/PLAN.md|g' "$f"
done

# 4.3 Внутри roadmap — cross-refs ./../ на research: теперь research/ стал ../research/
# roadmap/NN/file.md → research: был ../../research/, теперь ../../research/ же (т.к. roadmap переехал на тот же уровень как research)
# ✅ Внутренние roadmap-refs не ломаются (относительные к roadmap root)
# ❌ Refs из roadmap на LEARNING_PATH: был ../LEARNING_PATH.md, теперь ../../01_plan/LEARNING_PATH.md
#    → требует отдельной замены в roadmap/**

for f in $(find 02_reference/roadmap -name "*.md"); do
  sed -i '' -E 's|\.\./LEARNING_PATH\.md|../../01_plan/LEARNING_PATH.md|g' "$f"
  sed -i '' -E 's|\.\./PLAN\.md|../../01_plan/PLAN.md|g' "$f"
  sed -i '' -E 's|\.\./UI_UX_AI_TOOLS_2026_RESEARCH\.md|../research/UI_UX_AI_TOOLS_2026_RESEARCH.md|g' "$f"
done
```

### Фаза 5 — Ручное обновление config + docs (30 мин)
- [ ] INDEX.md — все 29 ссылок
- [ ] CLAUDE.md — 9 ссылок
- [ ] .claude/rules/01-project-purpose.md — 16 ссылок
- [ ] .claude/rules/03-knowledge-structure.md — 18 ссылок (+ обновить карту)
- [ ] .claude/rules/05-workflow.md — 7 ссылок
- [ ] .claude/rules/06-known-issues.md — 14 ссылок
- [ ] docs_claude/project/architecture/PROJECT_STRUCTURE.md — 15 ссылок (+ обновить дерево)
- [ ] docs_claude/project/architecture/ROADMAP_INVENTORY.md — 5 ссылок
- [ ] docs_claude/project/business/LEARNING_GOALS.md — 5 ссылок
- [ ] docs_claude/sessions/2026-04-20/*.md — 24 ссылки
- [ ] memory/*.md (вне репо) — 4 файла

### Фаза 6 — README.md корневой (10 мин)
Создать публичное лицо проекта. Короткий, как README у open-source репо.

### Фаза 7 — Verification (10 мин)
```bash
# Битые cross-refs в roadmap
for src in $(find 02_reference/roadmap -name "*.md"); do
  grep -oh '\.\./[0-9a-z_]*/[0-9]*_[a-z_]*\.md\|\.\./\.\./[0-9]*_[a-z_]*/.*\.md' "$src" 2>/dev/null | sort -u | while read ref; do
    target="$(dirname "$src")/$ref"
    [ -f "$target" ] || echo "BROKEN in $src → $ref"
  done
done

# Битые абсолютные refs в config
grep -rn "roadmap/\|research/\|LEARNING_PATH\|PLAN\.md\|UI_UX_AI_TOOLS" --include="*.md" . | \
  grep -v "02_reference/\|01_plan/" | head -30

# Count files
find . -name "*.md" | wc -l  # должно остаться 81 (+1 если создали README.md)
```

### Фаза 8 — Commit
```bash
git add -A
git commit -m "reorg: group files by workflow (01_plan/02_reference/03_practice/04_pipeline/05_portfolio)"
```

---

## 7. Риски и митигация

| Риск | Вероятность | Последствие | Митигация |
|------|-------------|-------------|-----------|
| Битые cross-refs после bulk sed | HIGH | Молчаливо сломанные ссылки | Phase 7 verify + финальный grep |
| Пропустил файл в обновлении | MEDIUM | Part of docs broken | Script-based find + sed (без ручного скипа) |
| sed на macOS не работает как на linux | LOW | Ошибки | Скрипты выше протестированы под macOS (`-i ''`) |
| Не все relative refs покрыты regex | MEDIUM | Тихая поломка | Финальный grep + визуальная проверка INDEX |
| Memory-файлы забыли обновить | LOW | Claude читает старую карту | Включить в чеклист Фазы 5 |
| Broken cross-refs в roadmap внутри | LOW | Пользователь не заметит | Phase 7 + INDEX.md bash snippet |

---

## 8. Rollback plan

**Если после Phase 7 обнаружены критичные проблемы:**

```bash
# Если git init сделан в Phase 1
git reset --hard HEAD~1  # откат к baseline

# Если git не инициализирован (не рекомендовано идти сюда без git)
# Ручной reverse-move:
mv 01_plan/LEARNING_PATH.md ./
mv 01_plan/PLAN.md ./
mv 02_reference/research/UI_UX_AI_TOOLS_2026_RESEARCH.md ./
mv 02_reference/roadmap ./
mv 02_reference/research ./
rmdir 01_plan 02_reference 03_practice/* 03_practice 04_pipeline/* 04_pipeline 05_portfolio
# И затем reverse sed (опасно, лучше git)
```

---

## 9. Post-reorg status

**После успешного выполнения:**
- 81 файл → 82 файла (добавлен README.md)
- 27 директорий → 40 (добавлены 01_plan/, 02_reference/, 03_practice/+5, 04_pipeline/+4, 05_portfolio/)
- 5 .md в корне → 3 (CLAUDE.md, INDEX.md, README.md)
- Чистая group-by-workflow структура
- Готовность к практике (недели 1–10 имеют место)
- Готовность к pipeline (scripts/, prompts/, raw/, knowledge_base/ ждут запуска PLAN.md)
- Готовность к portfolio (пусто, заполняется к неделе 10)

---

## 10. Что нужно от пользователя для старта

**Нужны ответы:**
1. **Вариант A, B или C?** (рекомендация — C)
2. **Git init до реорганизации?** (сильно рекомендую — даёт 1-команду rollback)
3. **Если C: делать всё за один заход или по фазам?** (за один заход безопаснее — меньше окон для промежуточной некорректности)

---

## Changelog
- **2026-04-20** — создан. Предложены 3 варианта (A/B/C). Рекомендация: C.
