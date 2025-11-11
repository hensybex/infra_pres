#!/bin/bash

# Определяем путь к каталогу со сборкой
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
WEB_DIR="$SCRIPT_DIR/build/web"

if [[ ! -d "$WEB_DIR" ]]; then
  echo "Не найден каталог build/web. Сначала соберите презентацию командой:"
  echo "flutter build web --release"
  exit 1
fi

# Запускаем локальный сервер на свободном порту
PORT=8045
echo "Запускаю локальный сервер на http://localhost:$PORT ..."
cd "$WEB_DIR" || exit 1
python3 -m http.server "$PORT" >/dev/null 2>&1 &
SERVER_PID=$!

# Даем серверу секунду на запуск и открываем браузер
sleep 2
open "http://localhost:$PORT"

echo "Презентация открыта в браузере. Чтобы завершить, закройте окно браузера и вернитесь сюда."
echo "Нажмите Ctrl+C, когда захотите остановить сервер."

# Ждем завершения процесса
wait $SERVER_PID
