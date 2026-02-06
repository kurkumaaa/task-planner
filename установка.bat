@echo off
echo ========================================
echo   Установка зависимостей проекта
echo ========================================
echo.
cd /d "%~dp0"
echo Текущая директория: %CD%
echo.
echo [1/2] Установка зависимостей Backend...
call npm install
if errorlevel 1 (
    echo ОШИБКА: Не удалось установить зависимости Backend
    pause
    exit /b 1
)
echo.
echo [2/2] Установка зависимостей Frontend...
cd client
call npm install
if errorlevel 1 (
    echo ОШИБКА: Не удалось установить зависимости Frontend
    pause
    exit /b 1
)
cd ..
echo.
echo ========================================
echo   Установка завершена успешно!
echo ========================================
echo.
echo Теперь вы можете запустить:
echo   1. запуск-сервера.bat  - для запуска сервера
echo   2. запуск-клиента.bat   - для запуска клиента
echo.
pause

