#!/bin/bash
# Nom du conteneur : le premier argument, ou "site" par defaut
CONTENEUR="${1:-site}"
# Verifier que le conteneur existe
if ! docker ps -a --format '{{.Names}}' | grep -qx "$CONTENEUR"; then
  # Message d'erreur et arret
  echo "Erreur : le conteneur $CONTENEUR n'existe pas"
  exit 1
fi
# Lire le journal d'Apache et garder les lignes de requetes
LOGS=$(docker logs "$CONTENEUR" 2>/dev/null | grep -E '"(GET|POST|HEAD) ')
# Verifier qu'il y a eu au moins une visite
if [ -z "$LOGS" ]; then
  # Message d'erreur et arret
  echo "Erreur : le conteneur $CONTENEUR n'a recu aucune visite"
  exit 1
fi
# Nombre total de requetes
echo "Requêtes : $(echo "$LOGS" | wc -l)"
# Nombre d'erreurs 404 (champ 9 du journal)
echo "Erreurs 404 : $(echo "$LOGS" | cut -d' ' -f9 | grep -c '^404$')"
# IP la plus active (champ 1)
echo "IP la plus active : $(echo "$LOGS" | cut -d' ' -f1 | sort | uniq -c | sort -rn | head -1 | tr -s ' ' | cut -d' ' -f3)"
# Afficher le resultat final : page la plus demandee (champ 7)
echo "Page la plus demandée : $(echo "$LOGS" | cut -d' ' -f7 | sort | uniq -c | sort -rn | head -1 | tr -s ' ' | cut -d' ' -f3)"




