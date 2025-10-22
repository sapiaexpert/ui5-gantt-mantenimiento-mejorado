@echo off
REM Script: 05-update-deploy.bat
REM Propósito: Actualizar y redesplegar aplicación (NO crea nueva versión)

echo ========================================
echo  Update y Deploy - UI5 Gantt Mejorado
echo ========================================
echo.

cd /d D:\2024\GEMINI\MisterSAPPM\UI5Projects\ui5-gantt-mantenimiento-mejorado

echo [1/4] Git add y commit...
git add .

set /p commit_msg="Mensaje del commit: "
git commit -m "%commit_msg%"

echo.
echo [2/4] Building MTA...
call mbt build

if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Build fallo!
    pause
    exit /b 1
)

echo.
echo [3/4] Deploying a BTP...
cf deploy mta_archives\*.mtar

if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Deploy fallo!
    pause
    exit /b 1
)

echo.
echo [4/4] Pushing a GitHub...
git push origin main

echo.
echo ========================================
echo  Actualizacion Completada!
echo ========================================
echo.
echo Verificando...
cf apps
echo.
pause
