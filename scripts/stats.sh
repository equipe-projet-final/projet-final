#!/bin/bash
# Affiche les statistiques du conteneur Docker "site"

echo "=== Nombre total de requetes ==="
docker logs site 2>/dev/null | grep "GET\|POST" | wc -l

echo "=== Erreurs 404 ==="
docker logs site 2>/dev/null | grep " 404 " | wc -l

echo "=== IP les plus actives ==="
docker logs site 2>/dev/null | grep "GET\|POST" | cut -d' ' -f1 | sort | uniq -c | sort -rn | head -5

echo "=== Pages les plus demandees ==="
docker logs site 2>/dev/null | grep "GET\|POST" | cut -d'"' -f2 | cut -d' ' -f2 | sort | uniq -c | sort -rn | head -5
