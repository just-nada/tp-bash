#!/bin/bash

set -Eeuo pipefail

REPO="${1:-}"

if [ -z "$REPO" ]; then
    echo "Erreur : URL du depot manquante."
    exit 1
fi

LOG="ci.log"

log(){
    echo "[$(date '+%Y-%m-%d %H:%M%S')] $1" | tee -a "$LOG"
}

log "Debut du pipeline CI"

if [ -d "projet_ci" ]; then
    log "Mise a jour du depot"
    cd projet_ci
    git pull
else
    log "Clonage du depot"
    git clone "$REPO" projet_ci
    cd projet_ci
fi

log "Execution des tests"

if [ -f "test.sh" ]; then
    bash test.sh
    log "Tests réussis"
else
    log "Aucun fichier test.sh trouvé"
    exit 1
fi

log "Pipeline CI terminé avec succes"

exit 0
