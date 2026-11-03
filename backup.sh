#!/bin/bash

set -Eeuo pipefail

DOSSIER="${1:-data}"
DESTINATION="backups"

if [ ! -d "$DOSSIER" ]; then
    echo "ERREUR : le dossier '$DOSSIER' n'existe pas." >&2
    exit 1
fi

mkdir -p "$DESTINATION"

HORODATAGE=$(date +%Y-%m-%d_%H-%M-%S)
NOM_ARCHIVE="$DESTINATION/backup_${HORODATAGE}.tar.gz"

echo "Début de la sauvegarde de '$DOSSIER'..."

tar -czf "$NOM_ARCHIVE" -C "$(dirname "$DOSSIER")" "$(basename "$DOSSIER")"

echo "Sauvegarde créée : $NOM_ARCHIVE"

for fichier in "$DESTINATION"/*.tar.gz; do
    [ -f "$fichier" ] || continue

    if [ "$fichier" != "$NOM_ARCHIVE" ] && [ "$(find "$fichier" -maxdepth 0 -type f -mtime +7 -print)" ]; then
        echo "Suppression de l'ancienne sauvegarde : $fichier"
        rm -- "$fichier"
    fi
done

echo "Sauvegarde terminée."
exit 0
