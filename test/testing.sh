#!/bin/bash
#chmod +x testing.sh

# arrêter le script en cas d'erreur
set -e

# crée le dossier sand-box si il n'existe pas
mkdir -p sand-box

cd sand-box

../../newods.sh

# attendre que utilisateur appuie sur une touche
# -n 1 : lire un seul caractère, -s : ne pas afficher le caractère tapé, -r : lecture brute (ne pas interpréter les backslashes)
read -n 1 -s -r -p "Appuyez sur une touche pour reset la sand-box..."

# sort du dossier sand-box
cd ..

rm -rf sand-box

echo ""
echo ""
echo "🧪 Environnement de test réinitialisé."