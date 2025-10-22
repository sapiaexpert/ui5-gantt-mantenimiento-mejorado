@echo off
REM Script: 01-install-dependencies.bat
REM Propósito: Instalar todas las dependencias del proyecto

echo ========================================
echo  Instalando Dependencias - UI5 Gantt
echo ========================================
echo.

cd /d D:\2024\GEMINI\MisterSAPPM\UI5Projects\ui5-gantt-mantenimiento-mejorado

echo [1/3] Instalando dependencias del proyecto principal...
call npm install
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Fallo instalacion proyecto principal
    pause
    exit /b 1
)
echo OK - Proyecto principal instalado
echo.

echo [2/3] Instalando dependencias del deployer...
cd deployer
call npm install
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Fallo instalacion deployer
    pause
    exit /b 1
)
cd ..
echo OK - Deployer instalado
echo.

echo [3/3] Instalando dependencias del approuter...
cd ..\gantt-approuter-mejorado
call npm install
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Fallo instalacion approuter
    pause
    exit /b 1
)
echo OK - Approuter instalado
echo.

echo ========================================
echo  Instalacion Completada con Exito!
echo ========================================
echo.
pause
