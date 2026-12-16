#!/bin/bash
set -e
# Se placer dans le dossier du depot
cd "$(dirname "$0")/.."
# Recuperer les dernieres modifications
git pull origin main
# Reconstruire l'image Docker
docker build -t projet-final .
# Supprimer l'ancien conteneur s'il existe
docker rm -f site 2>/dev/null || true
# Lancer le nouveau conteneur sur le port 8081
docker run -d --name site -p 8081:80 projet-final
# Laisser le temps a Apache de demarrer
sleep 2
# Verifier que le site repond
if curl -sf http://localhost:8081 > /dev/null; then
  # Succes
  echo "Déploiement réussi"
else
  # Echec
  echo "Échec du déploiement : le site ne répond pas"
  exit 1
fi
