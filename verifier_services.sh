#!/bin/bash
LOG="/var/log/examen_alertes.log"

for NOM in frontend database; do
    ETAT=$(docker inspect -f '{{.State.Running}}' "$NOM" 2>/dev/null)
    if [ "$ETAT" = "true" ]; then
        echo "[OK] Le conteneur $NOM fonctionne normalement."
    else
        echo "$(date '+%Y-%m-%d %H:%M:%S') [ALERTE] Le conteneur $NOM est arrêté." >> "$LOG"
    fi
done
