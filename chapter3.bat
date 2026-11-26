@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"

echo ==============================================
echo МОДУЛЬ 3. СРАВНИТЕЛЬНЫЙ АНАЛИЗ (WSM)
echo Кандидаты: Kaspersky Endpoint Security, ESET NOD32, Dr.Web
echo Оценка каждого критерия: от 1 до 5
echo ==============================================
echo.
echo Назначьте веса критериев. Сумма должна быть равна 100.
set /p w1="Централизованное управление (вес): "
set /p w2="Уровень защиты и функциональность (вес): "
set /p w3="Стоимость владения (вес): "
set /a sum=w1+w2+w3
if not "%sum%"=="100" (
    echo Ошибка: сумма весов равна %sum%, а должна быть 100.
    echo Повторно запустите модуль и введите корректные веса.
    pause
    exit /b
)

echo.
echo Введите оценки от 1 до 5.
echo --- Kaspersky Endpoint Security ---
call :getrating k1 "Централизованное управление"
if errorlevel 1 exit /b
call :getrating k2 "Защита и функциональность"
if errorlevel 1 exit /b
call :getrating k3 "Стоимость владения"
if errorlevel 1 exit /b
echo --- ESET NOD32 ---
call :getrating e1 "Централизованное управление"
if errorlevel 1 exit /b
call :getrating e2 "Защита и функциональность"
if errorlevel 1 exit /b
call :getrating e3 "Стоимость владения"
if errorlevel 1 exit /b
echo --- Dr.Web ---
call :getrating d1 "Централизованное управление"
if errorlevel 1 exit /b
call :getrating d2 "Защита и функциональность"
if errorlevel 1 exit /b
call :getrating d3 "Стоимость владения"
if errorlevel 1 exit /b

set /a sk=k1*w1+k2*w2+k3*w3
set /a se=e1*w1+e2*w2+e3*w3
set /a sd=d1*w1+d2*w2+d3*w3

echo.
echo Матрица решений (итоговые баллы делятся на 100):
echo Критерий                         Вес   Kaspersky   ESET   Dr.Web
echo Централизованное управление      %w1%       %k1%          %e1%      %d1%
echo Защита и функциональность         %w2%       %k2%          %e2%      %d2%
echo Стоимость владения                %w3%       %k3%          %e3%      %d3%
echo Взвешенная сумма                  100   %sk%         %se%     %sd%

set "winner=Kaspersky Endpoint Security"
set /a best=sk
if %se% gtr %best% set /a best=se & set "winner=ESET NOD32"
if %sd% gtr %best% set /a best=sd & set "winner=Dr.Web"
echo.
echo Победитель: %winner%
echo Итоговый балл: %best% / 500
>"%~dp0result3.txt" echo Победитель модуля 3: %winner% (Kaspersky=%sk%, ESET=%se%, Dr.Web=%sd%; веса %w1%/%w2%/%w3%)
echo Результат сохранён в result3.txt
pause
endlocal
exit /b

:getrating
set /p "%~1=%~2 (1-5): "
set "val="
call set "val=%%%~1%%"
for %%V in (1 2 3 4 5) do if "%%V"=="%val%" exit /b 0
echo Ошибка: оценка должна быть целым числом от 1 до 5.
exit /b 1
