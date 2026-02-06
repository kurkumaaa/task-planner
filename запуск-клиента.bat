@echo off
echo ========================================
echo   Запуск React приложения
echo ========================================
echo.
cd /d "%~dp0"
echo Текущая директория: %CD%
echo.
cd client
echo Проверка зависимостей...
if not exist "node_modules" (
    echo Установка зависимостей...
    call npm install
    echo.
)
echo.
echo Запуск React приложения на http://localhost:3000
echo Браузер откроется автоматически
echo Нажмите Ctrl+C для остановки
echo.
call npm start
pause

