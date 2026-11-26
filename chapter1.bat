@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"

set /a kas=0, eset=0, drweb=0
echo ==============================================
echo МОДУЛЬ 1. ВЫБОР АНТИВИРУСНОГО РЕШЕНИЯ
echo Вариант 8: офис на 50 рабочих станций
echo ==============================================
echo.
echo Вопрос 1. Насколько важно централизованное управление?
echo 1. Критически важно: единая консоль и политики для всех ПК
echo 2. Желательно, но допустима частичная настройка
echo 3. Не принципиально
choice /c 123 /n /m "Выберите 1-3: "
if errorlevel 3 (
    set /a drweb+=2
) else if errorlevel 2 (
    set /a eset+=3
) else (
    set /a kas+=5
)

echo.
echo Вопрос 2. Какой приоритет у защиты от сложных угроз?
echo 1. Максимально высокий
echo 2. Сбалансированный уровень
echo 3. Базовая защита для типового офиса
choice /c 123 /n /m "Выберите 1-3: "
if errorlevel 3 (
    set /a drweb+=2
) else if errorlevel 2 (
    set /a eset+=3
) else (
    set /a kas+=4, eset+=2
)

echo.
echo Вопрос 3. Какой подход к бюджету предпочтителен?
echo 1. Готовы платить больше за расширенное администрирование
echo 2. Нужен баланс цены и возможностей
echo 3. Минимизация расходов — главный фактор
choice /c 123 /n /m "Выберите 1-3: "
if errorlevel 3 (
    set /a drweb+=4, eset+=1
) else if errorlevel 2 (
    set /a eset+=4, kas+=2
) else (
    set /a kas+=3
)

echo.
echo Вопрос 4. Какой уровень нагрузки на администратора допустим?
echo 1. Низкий: предпочтительна автоматизация
echo 2. Средний
echo 3. Высокий допустим
choice /c 123 /n /m "Выберите 1-3: "
if errorlevel 3 (
    set /a drweb+=2
) else if errorlevel 2 (
    set /a eset+=3
) else (
    set /a kas+=3, eset+=2
)

echo.
echo Баллы:
echo Kaspersky Endpoint Security: %kas%
echo ESET NOD32: %eset%
echo Dr.Web: %drweb%

set "winner=Kaspersky Endpoint Security"
set /a best=kas
if %eset% gtr %best% set /a best=eset & set "winner=ESET NOD32"
if %drweb% gtr %best% set /a best=drweb & set "winner=Dr.Web"

echo.
echo Рекомендация: %winner%
>"%~dp0result1.txt" echo Рекомендация модуля 1: %winner% (Kaspersky=%kas%, ESET=%eset%, Dr.Web=%drweb%)
echo Результат сохранён в result1.txt
pause
endlocal
