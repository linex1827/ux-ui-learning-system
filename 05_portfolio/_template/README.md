# _template — реусабельный шаблон case study

> Copy эту папку для каждого нового case study: `cp -r _template <project_name>`. Заполни template files, удали этот README в копии.

## Файлы в template

| File | Назначение |
|------|------------|
| `CASE_STUDY_TEMPLATE.md` | 1500-word структура (Problem/Research/Process/Solution/Outcome/Learnings) |
| `PORTFOLIO_CHECKLIST.md` | Quality gates — что проверить перед publish |
| `_assets/README.md` | Что хранить в _assets (screenshots, GIFs, Loom) |

## Workflow при создании нового case study

```bash
cd /Users/bekbolsun/Desktop/pet-projects/design/05_portfolio

# 1. Copy template
cp -r _template my_project_name
cd my_project_name

# 2. Rename template files
mv CASE_STUDY_TEMPLATE.md case_study.md
rm README.md  # этот, не нужен в копии

# 3. Заполнить case_study.md
# 4. Положить screenshots в _assets/
# 5. Pass через PORTFOLIO_CHECKLIST.md

# 6. Publish — добавить figma_link.md, vercel_demo_link.md, loom_walkthrough.md
```

## Cross-references

- [`../README.md`](../README.md) — портфолио общий обзор
- [`../../02_reference/roadmap/11_career/01_case_study_writing.md`](../../02_reference/roadmap/11_career/01_case_study_writing.md) — теория writing
