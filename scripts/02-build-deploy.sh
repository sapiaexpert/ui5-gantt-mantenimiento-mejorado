#!/bin/bash
# Script de Build y Deploy
# Propósito: Build MTA y deploy a SAP BTP

set -e

echo "================================================"
echo "     Build & Deploy a SAP BTP"
echo "================================================"
echo ""

# Verificar login a CF
echo "🔐 Verificando login a Cloud Foundry..."
cf target || { echo "❌ No estás logueado. Ejecuta: cf login"; exit 1; }

echo ""
echo "🏗️  Building MTA..."
mbt build

echo ""
echo "🚀 Deploying a BTP..."
cf deploy mta_archives/*.mtar

echo ""
echo "✅ Deployment completado!"
echo ""
echo "📋 Verificando deployment..."
cf apps

echo ""
cf html5-list -di ui5-gantt-mantenimiento-mejorado-destination -u

echo ""
echo "================================================"
echo "✅ Aplicación desplegada exitosamente!"
echo ""
echo "🌐 Accede desde tu Fiori Launchpad"
echo "📚 Ver docs/DEPLOYMENT.md para más información"
echo "================================================"
