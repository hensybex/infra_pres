@echo off
setlocal

set SCRIPT_DIR=%~dp0
set PS_SCRIPT=%SCRIPT_DIR%start_presentation.ps1

if not exist "%SCRIPT_DIR%build\web" (
  echo Не найден каталог build\web. Сначала выполните:
  echo flutter build web --release
  pause
  exit /b 1
)

if not exist "%PS_SCRIPT%" (
  echo Не найден файл start_presentation.ps1.
  pause
  exit /b 1
)

echo Запускаю презентацию в браузере...
powershell -NoProfile -ExecutionPolicy Bypass -File "%PS_SCRIPT%"

echo Сервер остановлен. Окно можно закрыть.
pause
