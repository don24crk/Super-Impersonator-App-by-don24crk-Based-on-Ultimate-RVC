@echo off
setlocal EnableExtensions
chcp 65001 >nul
set "PYTHONUTF8=1"
set "PYTHONIOENCODING=utf-8"
title Ultimate RVC Core - C:\ultimate-rvc

set "ENGINE_DIR=C:\Super Impersonator app by don24crk\Engine"
set "ULTIMATE_RVC_DIR=C:\ultimate-rvc"
set "APPLIO_DIR=C:\ultimate-rvc\src\ultimate_rvc"
set "PYTHON_EXE=C:\Users\Elias\AppData\Local\Programs\Python\Python312\python.exe"
set "GRADIO_SERVER_PORT=7860"
set "FFMPEG_BIN_DIR=%ENGINE_DIR%"

rem Add the supplied source checkout and common source layouts to Python's import path.
set "PYTHONPATH=%ULTIMATE_RVC_DIR%;%ULTIMATE_RVC_DIR%\src;%ULTIMATE_RVC_DIR%\ultimate_rvc;%ULTIMATE_RVC_DIR%\src\ultimate_rvc;%ENGINE_DIR%;%PYTHONPATH%"

if not exist "%ENGINE_DIR%\infer-web.py" (
    echo [FEHLER] infer-web.py nicht gefunden:
    echo "%ENGINE_DIR%\infer-web.py"
    pause
    exit /b 1
)

if not exist "%ULTIMATE_RVC_DIR%" (
    echo [WARNUNG] C:\ultimate-rvc wurde nicht gefunden.
    echo Lege den vollstaendigen Projektordner dort ab.
    echo Es werden keine leeren Ordner erstellt.
    echo.
) else (
    echo [INFO] RVC-Quellordner: "%ULTIMATE_RVC_DIR%"
)

if not exist "%PYTHON_EXE%" (
    echo [FEHLER] Python nicht gefunden:
    echo "%PYTHON_EXE%"
    echo Bitte den Python-Pfad in dieser BAT-Datei anpassen.
    pause
    exit /b 1
)

for %%I in ("%PYTHON_EXE%") do set "PYTHON_DIR=%%~dpI"
set "PATH=%PYTHON_DIR%;%PYTHON_DIR%Scripts;%FFMPEG_BIN_DIR%;%PATH%"

cd /d "%ENGINE_DIR%"
if errorlevel 1 (
    echo [FEHLER] Engine-Verzeichnis konnte nicht geoeffnet werden.
    pause
    exit /b 1
)

echo [INFO] Python: "%PYTHON_EXE%"
echo [INFO] PYTHONPATH: "%PYTHONPATH%"
echo [INFO] Starte Ultimate RVC Core auf http://127.0.0.1:7860
"%PYTHON_EXE%" "%ENGINE_DIR%\infer-web.py"

set "APP_EXIT_CODE=%ERRORLEVEL%"
if not "%APP_EXIT_CODE%"=="0" (
    echo.
    echo [FEHLER] Die App wurde mit Fehlercode %APP_EXIT_CODE% beendet.
    echo Hinweis: Der Quellpfad wird jetzt eingebunden, aber fehlende Projektdateien
    echo oder fehlende Pakete wie PyTorch muessen separat vorhanden sein.
)
pause
exit /b %APP_EXIT_CODE%
