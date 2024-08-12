#!/bin/bash
# Vérifie si un nom de dépôt a été fourni en argument
if [ -z "$1" ]; then
    echo "Usage: $0 nom_du_depot nom_du_dossier"
    exit 1
fi
# Vérifie si un nom de dossier a été fourni en argument
if [ -z "$2" ]; then
    echo "Usage: $0 nom_du_depot nom_du_dossier"
    exit 1
fi
# Recherche le dossier par son nom
dossier=$(find ~ -type d -name "$2" 2>/dev/null)
# Vérifie si le dossier a été trouvé
if [ -z "$dossier" ]; then
    echo "Dossier '$2' non trouvé."
    exit 1
fi
# Configurer l'environnement Git
git config --global credential.helper store
git config --global user.name "sbadiane"
git config --global user.email "badstephane14@gmail.com"
# Cloner le dépôt
git clone "https://learn.zone01dakar.sn/git/sbadiane/$1.git"
# Vérifie si le clonage a réussi
if [ ! -d "$1" ]; then
    echo "Le clonage a échoué ou le dépôt '$1' n'a pas été créé."
    exit 1
fi
# Déplace le dossier cloné dans le dossier trouvé
mv "$1" "$dossier"
# Vérifie si le déplacement a réussi
if [ $? -ne 0 ]; then
    echo "Le déplacement du dossier '$1' vers '$dossier' a échoué."
    exit 1
else
    echo "Dossier '$1' déplacé avec succès vers '$dossier'."
fi