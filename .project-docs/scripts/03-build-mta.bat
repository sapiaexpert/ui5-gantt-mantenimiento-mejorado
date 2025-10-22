@echo off
REM Script: 03-build-mta.bat
REM Propósito: Build MTA package

echo ========================================
echo  Building MTA - UI5 Gantt Mejorado
echo ========================================
echo.

cd /d D:\2024\GEMINI\MisterSAPPM\UI5Projects\ui5-gantt-mantenimiento-mejorado

echo Limpiando builds anteriores...
if exist mta_archives rmdir /s /q mta_archives
if exist .mta rmdir /s /q .mta

echo.
echo Building MTA...
call mbt build

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ERROR: Build fallo!
    pause
    exit /b 1
)

echo.
echo ========================================
echo  Build Completado!
echo ========================================
echo.
echo Archivo .mtar creado en:
dir mta_archives\*.mtar
echo.
pause
