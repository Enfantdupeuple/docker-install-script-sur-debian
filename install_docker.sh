#!/bin/bash
set -e

echo "=== Mise à jour des dépôts ==="
sudo apt-get update

echo "=== Installation des dépendances ==="
sudo apt-get install -y ca-certificates curl gnupg lsb-release

echo "=== Création du dossier des clés ==="
sudo install -m 0755 -d /etc/apt/keyrings

echo "=== Téléchargement de la clé GPG Docker ==="
sudo curl -fsSL https://download.docker.com/linux/debian/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

echo "=== Ajout du dépôt officiel Docker ==="
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] \
https://download.docker.com/linux/debian $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \
sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

echo "=== Mise à jour des dépôts avec Docker ==="
sudo apt-get update

echo "=== Installation de Docker et composants ==="
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

echo "=== Ajout de l'utilisateur courant au groupe docker ==="
sudo usermod -aG docker $USER

echo "=== Installation terminée ==="
echo "⚠️ Déconnecte-toi/reconnecte-toi (ou reboot) pour que l’ajout au groupe docker soit pris en compte."
