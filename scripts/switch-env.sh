#!/bin/bash
# Script para cambiar entre ambientes de forma sencilla (Unix/Linux/Mac)
# Uso: 
#   ./scripts/switch-env.sh development
#   ./scripts/switch-env.sh production
#   ./scripts/switch-env.sh staging

set -e

ENVIRONMENT=$1

if [ -z "$ENVIRONMENT" ]; then
    echo "❌ Error: Debes especificar un ambiente"
    echo "💡 Uso: ./scripts/switch-env.sh [development|production|staging]"
    exit 1
fi

if [[ ! "$ENVIRONMENT" =~ ^(development|production|staging)$ ]]; then
    echo "❌ Error: Ambiente inválido: $ENVIRONMENT"
    echo "💡 Ambientes válidos: development, production, staging"
    exit 1
fi

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ENV_FILE=".env.$ENVIRONMENT"
TARGET_FILE=".env"

SOURCE_PATH="$PROJECT_ROOT/$ENV_FILE"
TARGET_PATH="$PROJECT_ROOT/$TARGET_FILE"

if [ -f "$SOURCE_PATH" ]; then
    cp "$SOURCE_PATH" "$TARGET_PATH"
    echo "✅ Ambiente cambiado a: $ENVIRONMENT"
    echo "📄 Archivo copiado: $ENV_FILE -> .env"
    echo ""
    echo "🚀 Puedes ejecutar la app con:"
    echo "   flutter run"
else
    echo "❌ Error: El archivo $ENV_FILE no existe"
    echo "💡 Crea el archivo primero o usa .env.example como plantilla"
    exit 1
fi
