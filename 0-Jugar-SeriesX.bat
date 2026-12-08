@echo off
setlocal
title GTA VI - Series X (lo recomendado)
set "LARP_ROOT=%~dp0"
if "%LARP_ROOT:~-1%"=="\" set "LARP_ROOT=%LARP_ROOT:~0,-1%"

if not exist "%LARP_ROOT%\game-dir.txt" (
    echo ERROR: no esta game-dir.txt.
    echo Abre antes 1-Select-Game-Folder.bat y elige la carpeta del juego.
    pause
    exit /b 1
)

rem game-dir.txt va en UTF-8 (lo escribe 1-Select-Game-Folder.bat): se lee con la pagina de codigos 65001.
set "LARP_OLD_CP="
for /f "tokens=2 delims=:." %%c in ('chcp') do set /a "LARP_OLD_CP=%%c"
chcp 65001 >nul
set /p "LARP_GAME_DIR="<"%LARP_ROOT%\game-dir.txt"
if defined LARP_OLD_CP chcp %LARP_OLD_CP% >nul
set "LARP_GAME_DIR=%LARP_GAME_DIR:"=%"
if "%LARP_GAME_DIR:~-1%"=="\" set "LARP_GAME_DIR=%LARP_GAME_DIR:~0,-1%"
set "LARP_GAME_EXE=%LARP_GAME_DIR%\game_scarlett_master.exe"

if not exist "%LARP_GAME_EXE%" (
    echo ERROR: no esta game_scarlett_master.exe en:
    echo   %LARP_GAME_EXE%
    echo Abre otra vez 1-Select-Game-Folder.bat y elige la carpeta buena.
    pause
    exit /b 1
)

if not exist "%LARP_ROOT%\cache" mkdir "%LARP_ROOT%\cache"
if not exist "%LARP_ROOT%\data" mkdir "%LARP_ROOT%\data"
if not exist "%LARP_ROOT%\logs" mkdir "%LARP_ROOT%\logs"
if not exist "%LARP_ROOT%\mods" mkdir "%LARP_ROOT%\mods"

set "LARP_CACHE_DIR=%LARP_ROOT%\cache"
set "LARP_DATA_DIR=%LARP_ROOT%\data"
set "LARP_DLSS_PATH=%LARP_ROOT%\bin\dlss"
set "LARP_FSR_PATH=%LARP_ROOT%\bin\fsr"
set "LARP_SHADER_REPLACE=%LARP_ROOT%\bin\shader-replace"
set "LARP_DISPLAY_MODE=borderless"
set "LARP_PRELOAD_THREADS=high"
rem Como gta6 en Linux: salida 1440p, DLSS calidad y tope del juego a 60. En Windows la generacion de
rem fotogramas es la de DLSS (2x) en vez de la del driver. Cambia LARP_RESOLUTION si tu pantalla no es 1440p
rem (3840x2160, 2560x1440, 1920x1080...). El tope de streaming (--stream-budget 4000, abajo) evita que las
rem texturas llenen una grafica de 16 GB en una sesion larga.
set "LARP_RESOLUTION=2560x1440"
set "LARP_UPSCALER=dlss"
set "LARP_UPSCALER_SCALE=quality"
set "LARP_FRAME_RATE=60"
set "LARP_FRAME_GENERATION=2x"
set "LARP_FRAME_GENERATOR=dlss"

echo Arrancando GTA VI (Series X, DLSS calidad + generacion de fotogramas 2x, tope 60)...
echo Juego:  %LARP_GAME_DIR%
echo Datos:  %LARP_DATA_DIR%
echo Cache:  %LARP_CACHE_DIR%
echo En el juego: F10 = ajustes, F9 = panel, F7 = primera persona, Alt+Enter = pantalla completa
echo.

pushd "%LARP_ROOT%"
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "$log = Join-Path (Join-Path $env:LARP_ROOT 'logs') ('larp-seriesx-{0:yyyyMMdd-HHmmss}.log' -f (Get-Date)); Write-Host ('Registro: ' + $log); & (Join-Path $env:LARP_ROOT 'bin\larp.exe') run $env:LARP_GAME_EXE --console series-x --stream-budget 4000 --execute 2>&1 | Tee-Object -LiteralPath $log; exit $LASTEXITCODE"
set "RC=%ERRORLEVEL%"
popd
if not "%RC%"=="0" pause
exit /b %RC%
