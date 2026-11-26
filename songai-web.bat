@echo off
setlocal EnableExtensions
chcp 65001 >nul
set "PYTHONUTF8=1"
set "PYTHONIOENCODING=utf-8"
cd /d "%~dp0"
title Song AI Maker - don24crk

set "PYTHON_EXE=C:\Users\Elias\AppData\Local\Programs\Python\Python312\python.exe"
set "ULTIMATE_RVC_DIR=C:\ultimate-rvc"
set "APPLIO_DIR=C:\ultimate-rvc\src\ultimate_rvc"
set "PYTHONPATH=%ULTIMATE_RVC_DIR%;%ULTIMATE_RVC_DIR%\src;%ULTIMATE_RVC_DIR%\ultimate_rvc;%ULTIMATE_RVC_DIR%\src\ultimate_rvc;%PYTHONPATH%"

if not exist "%PYTHON_EXE%" (
    echo [ERROR] Python wurde nicht gefunden:
    echo "%PYTHON_EXE%"
    pause
    exit /b 1
)

if not exist "%~dp0songai-web.py" (
    echo [ERROR] songai-web.py wurde nicht gefunden:
    echo "%~dp0songai-web.py"
    pause
    exit /b 1
)

for %%I in ("%PYTHON_EXE%") do set "PYTHON_DIR=%%~dpI"
set "PATH=%PYTHON_DIR%;%PYTHON_DIR%Scripts;%PATH%"

echo [INFO] Ultimate-RVC-Quellpfad: "%ULTIMATE_RVC_DIR%"
if not exist "%ULTIMATE_RVC_DIR%" echo [WARNUNG] C:\ultimate-rvc wurde nicht gefunden.
echo [INFO] Starte Song AI Maker mit: "%PYTHON_EXE%"
"%PYTHON_EXE%" "%~dp0songai-web.py"

set "APP_EXIT_CODE=%ERRORLEVEL%"
if not "%APP_EXIT_CODE%"=="0" (
    echo.
    echo [ERROR] Song AI Maker wurde mit Fehlercode %APP_EXIT_CODE% beendet.
)
pause
exit /b %APP_EXIT_CODE%
