# Philologists Paradise

## Обзор
- Платформа автоматизирует расшифровку и тематический анализ лекций для команд цифровых гуманитариев и филологов, соединяя загрузку аудио, серверную аналитику и работу с корпусом текстов.
- Сервер на Serverpod и Flutter-клиент предоставляют интерактивные расшифровки, фильтры и просмотр видео, чтобы исследователи оперативно находили цитаты и фрагменты.

## Проблема
- Ручная расшифровка академических лекций и поиск литературных цитат занимают много времени и сложно масштабируются для исследовательских групп.

## Решение
- Автоматическое создание лекции из аудиоссылки, запуск STT-пайплайна и сохранение абзацев в базе через Serverpod эндпоинты и Deepgram (`lecture_preprocess_endpoint.dart`, `stt_usecase.dart`).
- Двухшаговый LLM-процесс (reasoning + formatting) на моделях Gemini/Mistral/OpenAI для поиска цитат, идентификации стихов и обновления метаданных лекций (`llm_usecase.dart`, `two_step_runner.dart`).
- Расширенные эндпоинты для поиска, тэгирования и экспорта CSV, а также Flutter-клиент с фильтрами, редактированием абзацев и интеграцией видеоплеера (`enhanced_lecture_endpoint.dart`, `search_endpoint.dart`, `lecture_provider.dart`, `interactive_video_player.dart`).
- Python-утилиты для пакетной загрузки и повторного запуска обработки лекций из JSON-списков (`process_lectures.py`, `convert.py`).

## Технологический стек
- Dart + Serverpod с PostgreSQL и Redis, обёрнутые в Docker Compose для dev/prod окружений (`docker-compose.dev.yaml`, `docker-compose.yaml`).
- Flutter (GoRouter, Provider, video_player) для кроссплатформенного клиента (`philologists_paradise_flutter/pubspec.yaml`).
- LangChain, custom LLM router и REST-эндпоинты Serverpod для оркестрации Gemini, Mistral, OpenAI и OpenRouter моделей (`llm_usecase.dart`, `llm_router_client.dart`).
- Deepgram Speech-to-Text API для распознавания русскоязычных лекций (`deepgram_service.dart`).
- Python-скрипты и Makefile для подготовки данных и управления окружением (`process_lectures.py`, `Makefile`).

## Компоненты AI/BI
- Deepgram STT для перевода аудио в текст с разбивкой на абзацы (`stt_usecase.dart`, `deepgram_service.dart`).
- LLM-пайплайны на основе Gemini 2.5 и вспомогательных моделей для извлечения цитат, генерации тегов и обновления описаний лекций (`llm_usecase.dart`, `two_step_runner.dart`, `llm_router_client.dart`).
- Поисковые сервисы с фильтрацией по типам сущностей и связью с поэтическим корпусом (`search_endpoint.dart`, `enhanced_poem_endpoint.dart`).

## Результаты и статус
- В разработке: настроены контейнеризированные окружения с Doppler-секретами и сервером, готовым к запуску пайплайна (`Makefile`, `docker-compose.dev.yaml`).
- Метрики уточняются.

## Демонстрационные материалы
- Демо готовится.

## Следующие шаги / расширение
- Уточняется.
