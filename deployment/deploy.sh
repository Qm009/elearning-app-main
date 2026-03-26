#!/bin/bash
# =============================================================
# Script de déploiement VPS avec Docker Compose
# Usage : chmod +x deploy.sh && ./deploy.sh
# =============================================================

set -e

COMPOSE_FILE="docker-compose.prod.yml"
ENV_FILE=".env"

echo "======================================"
echo "  🚀 Déploiement E-Learning App"
echo "======================================"

# Vérifier que .env existe
if [ ! -f "$ENV_FILE" ]; then
  echo "❌ Fichier .env manquant !"
  echo "   Copiez .env.example en .env et remplissez les valeurs"
  echo "   cp .env.example .env"
  exit 1
fi

echo "✅ Fichier .env trouvé"

# Pull des dernières images
echo ""
echo "📦 Construction des images Docker..."
docker compose -f $COMPOSE_FILE --env-file $ENV_FILE build --no-cache

# Arrêter et relancer les conteneurs
echo ""
echo "🔄 Redémarrage des services..."
docker compose -f $COMPOSE_FILE --env-file $ENV_FILE down
docker compose -f $COMPOSE_FILE --env-file $ENV_FILE up -d

# Vérifier l'état
echo ""
echo "🔍 État des conteneurs..."
sleep 5
docker compose -f $COMPOSE_FILE ps

echo ""
echo "======================================"
echo "  ✅ Déploiement terminé !"
echo "  Frontend : http://localhost:80"
echo "  Backend  : http://localhost:5000"
echo "======================================"
