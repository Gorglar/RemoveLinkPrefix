@echo off
setlocal enabledelayedexpansion
chcp 65001 >nul
title Remove Link Prefix

echo ================================
echo Удаление префикса "- ярлык"
echo ================================

set "Key=HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\NamingTemplates"
set "Value=ShortcutNameTemplate"

::Проверка состояния реестра...
reg query "%Key%" /v "%Value%" >nul 2>&1

if %errorlevel% == 0 (
    ::Удаление параметра...
    reg delete "%Key%" /v "%Value%" /f >nul
    echo Режим: Ярлыки будут создаваться С приставкой.
    set "Action=Включена"
) else (
    ::Создание параметра...
    reg add "%Key%" /v "%Value%" /t REG_SZ /d "\"%%s.lnk\"" /f >nul
    echo Режим: Ярлыки будут создаваться БЕЗ приставки.
    set "Action=Отключена"
)

echo Перезапускаю Проводник...
taskkill /f /im explorer.exe >nul 2>&1
timeout /t 1 /nobreak >nul
start explorer.exe

echo Нажмите любую клавишу для продолжения...
pause >nul
goto :eof