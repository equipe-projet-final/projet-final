# Projet final DevOps

Projet d'équipe du module Linux et environnement de développement IA (bachelor IA, première année, groupe 2).
Un site web est livré dans une image Docker, lancé dans un conteneur sur un serveur Linux, et piloté avec deux scripts bash.

Équipe : Emma, Lydia, Nazim.

## Structure du dépôt

    projet-final/
    ├── Dockerfile
    ├── .dockerignore
    ├── README.md
    ├── scripts/
    │     ├── deploy.sh
    │     └── stats.sh
    └── site/

## Installation sur un serveur neuf

    sudo apt update && sudo apt install -y docker.io curl git
    sudo service docker start
    sudo usermod -aG docker $USER
    mkdir -p ~/serveur && cd ~/serveur
    git clone https://github.com/equipe-projet-final/projet-final.git
    cd projet-final
    echo "127.0.0.1 equipe-projet-final.test" | sudo tee -a /etc/hosts
    ./scripts/deploy.sh
    curl http://equipe-projet-final.test:8081

## Les scripts

- `scripts/deploy.sh` : met à jour le dépôt, reconstruit l'image, remplace le conteneur `site` sur le port 8081 et vérifie avec `curl` que le site répond.
- `scripts/stats.sh` : lit le journal du conteneur et affiche le nombre de requêtes, d'erreurs 404, l'IP la plus active et la page la plus demandée. Il accepte le nom du conteneur en argument (`site` par défaut).

## Qui a fait quoi

- Emma : le site (issue 1), `stats.sh` (issues 4 et 10), l'organisation GitHub.
- Lydia : le Dockerfile (issue 2) et le README (issue 5).
- Nazim : `deploy.sh` (issue 3) et la relecture des pull requests.
Le site présente notre projet et test un déploiement avec Docker.

## Captures d'écran

Ces captures ont été prises lors du test sur le serveur.

### deploy.sh : déploiement réussi

![deploy.sh](captures/deploy.png)

### stats.sh : statistiques du conteneur

![stats.sh](captures/stats.png)

### curl sur le domaine local

![curl](captures/curl.png)
