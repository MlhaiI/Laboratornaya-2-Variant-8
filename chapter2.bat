@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"
set /a correct=0,total=3,points=0

echo ==============================================
echo МОДУЛЬ 2. ИНСПЕКЦИЯ КОДА
echo Тема: управление антивирусной защитой организации
echo ==============================================
echo.
echo Фрагмент 1. Получение числа защищаемых рабочих станций:
echo    def create_policy(config):
echo        workstation_count = config.get("workstations")
echo        if workstation_count ^> 0:
echo            return build_policy(workstation_count)
echo.
echo Какой дефект представлен?
echo 1. Неинициализированная переменная / отсутствие проверки значения
echo 2. Мёртвое присваивание
echo 3. Магическое число
choice /c 123 /n /m "Ответ: "
if errorlevel 3 goto q1wrong
if errorlevel 2 goto q1wrong
set /a correct+=1,points+=10
echo Верно: значение workstations может отсутствовать или быть None.
goto q2
:q1wrong
echo Неверно. Правильный ответ: 1.
set /a points-=5

:q2
echo.
echo Фрагмент 2. Настройка интервала проверки:
echo    def schedule_scan():
echo        interval_days = 7
echo        return create_schedule(interval_days)
echo.
echo Какой дефект представлен?
echo 1. Утечка ресурса
echo 2. Магическое число
echo 3. Отсутствие обработки ошибок
choice /c 123 /n /m "Ответ: "
if errorlevel 3 goto q2wrong
if errorlevel 2 (
    set /a correct+=1,points+=10
    echo Верно: значение 7 следует вынести в именованную константу или настройку.
) else (
    goto q2wrong
)
goto q3
:q2wrong
echo Неверно. Правильный ответ: 2.
set /a points-=5

:q3
echo.
echo Фрагмент 3. Отправка новой политики на сервер управления:
echo    def publish_policy(server, policy):
echo        response = server.send(policy)
echo        return response.status_code
echo.
echo Какой дефект представлен?
echo 1. Мёртвое присваивание
echo 2. Магическое число
echo 3. Отсутствие обработки ошибок
choice /c 123 /n /m "Ответ: "
if errorlevel 3 (
    set /a correct+=1,points+=10
    echo Верно: нет обработки сетевых ошибок и неуспешного ответа сервера.
) else (
    echo Неверно. Правильный ответ: 3.
    set /a points-=5
)

set /a percentage=correct*100/total
if %percentage% geq 80 (
    set "level=Senior Reviewer"
) else if %percentage% geq 50 (
    set "level=Middle Reviewer"
) else (
    set "level=Junior Reviewer"
)

echo.
echo ================ ИТОГОВЫЙ ОТЧЁТ ================
echo Просмотрено фрагментов: %total%
echo Правильных ответов: %correct%
echo Точность: %percentage%%%
echo Очки: %points%
echo Уровень ревьюера: %level%
>"%~dp0result2.txt" echo Уровень ревьюера модуля 2: %level% (правильных ответов: %correct% из %total%, точность: %percentage%%% )
echo Результат сохранён в result2.txt
pause
endlocal
