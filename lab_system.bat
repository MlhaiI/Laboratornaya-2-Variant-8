@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"

:menu
cls
echo ==============================================
echo СИСТЕМА МОДЕЛИРОВАНИЯ ПРОЦЕССОВ РАЗРАБОТКИ ПО
echo Вариант 8. Выбор антивирусного решения
echo ==============================================
echo.
echo 1. Модуль выбора антивируса
echo 2. Модуль инспекции кода
echo 3. Модуль сравнительного анализа WSM
echo 4. Запустить все модули последовательно
echo 5. Выход
echo.
choice /c 12345 /n /m "Выберите пункт меню: "
if errorlevel 5 exit /b
if errorlevel 4 goto all
if errorlevel 3 call "%~dp0chapter3.bat" & goto menu
if errorlevel 2 call "%~dp0chapter2.bat" & goto menu
if errorlevel 1 call "%~dp0chapter1.bat" & goto menu

:all
call "%~dp0chapter1.bat"
call "%~dp0chapter2.bat"
call "%~dp0chapter3.bat"

(
    echo ИТОГОВЫЙ ОТЧЁТ. ЛАБОРАТОРНАЯ РАБОТА №2, ВАРИАНТ 8
    echo Дата формирования: %date% %time%
    echo.
    if exist "%~dp0result1.txt" type "%~dp0result1.txt"
    if exist "%~dp0result2.txt" type "%~dp0result2.txt"
    if exist "%~dp0result3.txt" type "%~dp0result3.txt"
) > "%~dp0report.txt"

echo.
echo Все модули завершены. Итоговый отчёт сохранён в report.txt.
pause
goto menu
