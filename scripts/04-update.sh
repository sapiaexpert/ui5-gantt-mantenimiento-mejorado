#!/bin/bash
# Script de Actualización
# Propósito: Actualizar aplicación en BTP sin crear nuevas versiones

set -e

echo "================================================"
echo "       Actualización de Aplicación"
echo "================================================"
echo ""

echo "🔍 Verificando cambios..."
git status

echo ""
read -p "¿Continuar con la actualización? (y/n): " -n 1 -r
echo ""

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "❌ Actualización cancelada"
    exit 1
fi

echo ""
echo "🏗️  Building MTA..."
mbt build

echo ""
echo "🚀 Deploying actualización..."
cf deploy mta_archives/*.mtar

echo ""
echo "📝 Commiteando cambios a Git..."
read -p "Mensaje de commit: " commit_msg
git add .
git commit -m "$commit_msg"

echo ""
echo "🚀 Pushing a GitHub..."
git push origin main

echo ""
echo "================================================"
echo "✅ Actualización completada!"
echo ""
echo "📋 Verificando..."
cf apps
echo ""
echo "🌐 Aplicación actualizada en BTP"
echo "================================================"
