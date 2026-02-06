@echo off
echo ========================================
echo   Запуск Backend сервера
echo ========================================
echo.
cd /d "%~dp0"
echo Текущая директория: %CD%
echo.
echo Проверка зависимостей...
if not exist "node_modules" (
    echo Установка зависимостей...
    call npm install
    echo.
)
echo.
echo Запуск сервера на http://localhost:5000
echo Нажмите Ctrl+C для остановки
echo.
call npm run dev
pause

