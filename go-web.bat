@echo off
setlocal EnableExtensions
chcp 65001 >nul
set "PYTHONUTF8=1"
set "PYTHONIOENCODING=utf-8"
title Ultimate RVC Core - C:\ultimate-rvc

set "ENGINE_DIR=C:\Super Impersonator app by don24crk\Engine"
set "ULTIMATE_RVC_DIR=C:\ultimate-rvc"
set "APPLIO_DIR=%ULTIMATE_RVC_DIR%\src\ultimate_rvc"
set "APPLIO_ENV_DIR=%ENGINE_DIR%\.venv"
set "PYTHON_EXE=%APPLIO_ENV_DIR%\Scripts\python.exe"
set "GRADIO_SERVER_PORT=7860"
set "FFMPEG_BIN_DIR=%ENGINE_DIR%"

rem Add the supplied source checkout and common source layouts to Python's import path.
set "PYTHONPATH=%ULTIMATE_RVC_DIR%;%ULTIMATE_RVC_DIR%\src;%ULTIMATE_RVC_DIR%\ultimate_rvc;%APPLIO_DIR%;%ENGINE_DIR%;%PYTHONPATH%"

if not exist "%ENGINE_DIR%\infer-web.py" (
    echo [FEHLER] infer-web.py nicht gefunden:
    echo "%ENGINE_DIR%\infer-web.py"
    pause
    exit /b 1
)

if not exist "%APPLIO_DIR%" (
    echo [FEHLER] Applio/RVC-Quellordner nicht gefunden:
    echo "%APPLIO_DIR%"
    pause
    exit /b 1
)

if not exist "%PYTHON_EXE%" (
    echo [FEHLER] Python der Engine-Umgebung nicht gefunden:
    echo "%PYTHON_EXE%"
    echo Bitte pruefen, ob die virtuelle Umgebung unter "%APPLIO_ENV_DIR%" existiert.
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
echo [INFO] Applio-Quellordner: "%APPLIO_DIR%"
echo [INFO] Virtuelle Umgebung: "%APPLIO_ENV_DIR%"
echo [INFO] Pruefe huggingface-hub...

"%PYTHON_EXE%" -m pip install --disable-pip-version-check --upgrade "huggingface-hub>=1.5.0,<2.0"
if errorlevel 1 (
    echo.
    echo [FEHLER] huggingface-hub konnte nicht aktualisiert werden.
    echo Fuehre diesen Befehl manuell aus:
    echo "%PYTHON_EXE%" -m pip install --upgrade "huggingface-hub>=1.5.0,<2.0"
    pause
    exit /b 1
)

echo.
echo [INFO] PYTHONPATH: "%PYTHONPATH%"
echo [INFO] Starte Ultimate RVC Core auf http://127.0.0.1:7860
"%PYTHON_EXE%" "%ENGINE_DIR%\infer-web.py"

set "APP_EXIT_CODE=%ERRORLEVEL%"
if not "%APP_EXIT_CODE%"=="0" (
    echo.
    echo [FEHLER] Die App wurde mit Fehlercode %APP_EXIT_CODE% beendet.
    echo Die torch.jit.script-Meldung ist nur eine Warnung.
    echo Falls der Importfehler weiterhin auftritt, pruefe die Paketabhaengigkeiten
    echo in der virtuellen Umgebung unter "%APPLIO_ENV_DIR%".
)
pause
exit /b %APP_EXIT_CODE%