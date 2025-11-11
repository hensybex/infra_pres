# CONTINUE — Infra Pitch Session

## Ключевые директории
- **Flutter-презентация**: `/Users/hensybex/Desktop/projects/flutter_presentations/infra_pitch`
  - План: `PRES_PLAN.md`
  - Тексты слайдов: `slides/slide01.md` … `slides/slide15.md`, общий файл `slides/slides.md`
  - Каталог продуктов (рус.) : `BI_CATALOGUE.md`
  - Скрипты запусков: `start_presentation.command` (mac), `start_presentation.bat` + `start_presentation.ps1` (Windows)
  - Готовые архивы: `infra_pitch_presentation_mac.zip`, `infra_pitch_presentation_win.zip`

- **Исследования и исходные материалы**: `/Users/hensybex/Desktop/projects/self_talk/hensybex/projects/infra_pitch`
  - DR1 (архитектура): `reports/DR1_architecture_validation.md` (+ `.ru.md`)
  - DR2 (портфель/roadmap): `reports/DR2_solution_pathing.md` (+ `.ru.md`), каталог 30 решений — секция Discovery Catalog
  - DR2.5 (кросс-бордер/BRICS): `reports/DR2_5_market_access.md` (+ `.ru.md`) и чек-лист `notes/DR2_5_compliance_checklist.md`
  - DR3 (финансы/ROI): `reports/DR3_value_pricing.md` (+ `.ru.md`)
  - Общие планы и промпты: `notes/overall_plan.md`, `notes/storyline_alignment.md`, `notes/continue_prompt.md`
  - Пакет для Риты: `infra_pitch/paket_pod_rity/` (русские отчёты + README)

## Текущий статус
- Слайды 1–15 переписаны на русском, без англицизмов, в `slides/`
- Презентация собирается в Flutter Deck, готова web-сборка (`build/web`)
- План презентации (`PRES_PLAN.md`) синхронизирован с нарративом (`notes/storyline_alignment.md`)
- Созданы архивы для macOS и Windows с автозапуском локального сервера
- Каталог 30 продуктов (`BI_CATALOGUE.md`) можно включать в доп. материалы или отдельный документ

## Следующие шаги (при необходимости)
1. Доработка визуала/анимаций в Flutter Deck согласно `slides/`.
2. Очистка рисков/финансовых слайдов под конкретный сценарий (если показываем без ценника — скрыть slide11).
3. При необходимости — публикация web-сборки на внешнем хостинге (Netlify/Vercel) или доработка скриптов.
