#!/bin/bash
# Script de Git Setup y Push
# Propósito: Configurar Git y subir a GitHub

set -e

echo "================================================"
echo "       Git Setup y Push a GitHub"
echo "================================================"
echo ""

# Verificar si ya hay remote
if git remote get-url origin 2>/dev/null; then
    echo "ℹ️  Remote origin ya configurado"
else
    echo "🔗 Configurando remote origin..."
    git remote add origin https://github.com/sapiaexpert/ui5-gantt-mantenimiento-mejorado.git
fi

echo ""
echo "📝 Agregando archivos..."
git add .

echo ""
echo "💾 Creando commit..."
git commit -m "feat: Initial commit - UI5 Gantt Maintenance Orders Mejorado

- Aplicación SAP UI5 con TypeScript
- Gantt Chart con API_MAINTENANCEORDER
- Filtros por rango de fechas
- Tabla detallada responsive
- Deployment MTA a SAP BTP
- Documentación completa en /docs"

echo ""
echo "🚀 Pushing a GitHub..."
echo ""
echo "⚠️  IMPORTANTE: Usa tu Personal Access Token como password"
echo "   Genera uno en: https://github.com/settings/tokens"
echo "   Permisos: repo, workflow"
echo ""

git push -u origin main

echo ""
echo "================================================"
echo "✅ Código subido a GitHub exitosamente!"
echo ""
echo "🔗 Repositorio: https://github.com/sapiaexpert/ui5-gantt-mantenimiento-mejorado"
echo "================================================"
