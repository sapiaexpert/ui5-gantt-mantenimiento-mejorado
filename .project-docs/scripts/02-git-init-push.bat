@echo off
REM Script: 02-git-init-push.bat
REM Propósito: Inicializar Git y hacer push inicial a GitHub

echo ========================================
echo  Git Setup - UI5 Gantt Mejorado
echo ========================================
echo.

cd /d D:\2024\GEMINI\MisterSAPPM\UI5Projects\ui5-gantt-mantenimiento-mejorado

echo Inicializando repositorio Git...
git init
git branch -M main

echo.
echo Configurando remote...
git remote add origin https://github.com/sapiaexpert/ui5-gantt-mantenimiento-mejorado.git

echo.
echo Agregando archivos...
git add .

echo.
echo Creando commit inicial...
git commit -m "feat: Initial commit - UI5 Gantt Mejorado"

echo.
echo ========================================
echo  IMPORTANTE: Usa tu Personal Access Token
echo ========================================
echo Username: sapiaexpert
echo Password: [PEGA TU TOKEN AQUI]
echo.
pause

echo.
echo Haciendo push a GitHub...
git push -u origin main

echo.
echo ========================================
echo  Git Setup Completado!
echo ========================================
echo.
pause
