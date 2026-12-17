# Projet final : déployer un site avec GitHub, Linux et Docker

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
