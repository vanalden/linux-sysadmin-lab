#!/bin/bash

# 1. Definir les variables (la date du jours et les dossiers)
DATE=$(date +%Y-%m-%d_%H-%M)
SOURCE="/var/www/html"
DESTINATION="$HOME/backups"

# 2. Creer le dossier de sauvegarde sil nexiste pas
mkdir -p "$DESTINATION"

# 3. Compresser le site web dans une archive datee
tar -czf "$DESTINATION/site_$DATE.tar.gz" "$SOURCE"

# 4. Verifier si la commande a reussi ($? vaut 0 si tout est OK)
if [ $? -eq 0 ]; then
    echo "[$DATE] Sauvagarde reussie : site_$DATE.tar.gz"
else
    echo "[$DATE] ERREUR lors du sauvegarde !"
fi
