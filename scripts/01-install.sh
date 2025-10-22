#!/bin/bash
# Script de Instalación Inicial
# Propósito: Instalar todas las dependencias del proyecto

set -e

echo "================================================"
echo "   UI5 Gantt Mantenimiento Mejorado - Setup"
echo "================================================"
echo ""

echo "📦 Instalando dependencias principales..."
npm install

echo ""
echo "📦 Instalando dependencias del deployer..."
cd deployer
npm install
cd ..

echo ""
echo "✅ Instalación completada exitosamente!"
echo ""
echo "📋 Próximos pasos:"
echo "  1. Configurar Destination IQT_800 en BTP"
echo "  2. Verificar Cloud Connector activo"
echo "  3. Ejecutar: npm run serve (para desarrollo local)"
echo "  4. Ejecutar: mbt build && cf deploy (para BTP)"
echo ""
echo "📚 Ver documentación en: ./docs/README.md"
echo "================================================"
