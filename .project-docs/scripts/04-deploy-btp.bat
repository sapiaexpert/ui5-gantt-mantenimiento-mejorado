@echo off
REM Script: 04-deploy-btp.bat
REM Propósito: Deploy a SAP BTP Cloud Foundry

echo ========================================
echo  Deploying a BTP - UI5 Gantt Mejorado
echo ========================================
echo.

cd /d D:\2024\GEMINI\MisterSAPPM\UI5Projects\ui5-gantt-mantenimiento-mejorado

echo Verificando login a CF...
cf target

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ERROR: No estas logueado a Cloud Foundry
    echo Ejecuta: cf login -a https://api.cf.eu10-004.hana.ondemand.com
    pause
    exit /b 1
)

echo.
echo Verificando archivo .mtar...
if not exist mta_archives\*.mtar (
    echo ERROR: No se encontro archivo .mtar
    echo Ejecuta primero: 03-build-mta.bat
    pause
    exit /b 1
)

echo.
echo Deployando a BTP...
echo NOTA: Esto puede tomar 5-10 minutos...
echo.
cf deploy mta_archives\*.mtar

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ERROR: Deployment fallo!
    pause
    exit /b 1
)

echo.
echo ========================================
echo  Deployment Completado!
echo ========================================
echo.
echo Verificando apps...
cf apps
echo.
echo Verificando HTML5 apps...
cf html5-list -di ui5-gantt-mantenimiento-mejorado-destination -u
echo.
echo URL de acceso:
echo https://gantt-approuter-mejorado.cfapps.eu10-004.hana.ondemand.com
echo.
pause
