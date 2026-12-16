#!/bin/bash
set -e
# Mettre a jour le depot
git pull origin main

# Reconstruire l'image Docker
docker build -t site .

# Arreter et supprimer l'ancien conteneur
docker stop site 2>/dev/null
docker rm site 2>/dev/null

# Lancer le nouveau conteneur
docker run -d --name site -p 8081:80 site

# Verifier que le site repond
curl -s http://localhost:8081 | head -5
