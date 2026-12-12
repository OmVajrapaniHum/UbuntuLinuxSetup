#!/bin/sh
set -eu

# Nur Units eintragen, die auf diesem System nicht benötigt werden.
# bluetooth.service bleibt aktiv.
disable_units="
cups.service
cups-browsed.service
cups.socket
cups-browsed.path
"

for unit in $disable_units; do
    if systemctl list-unit-files "$unit" >/dev/null 2>&1; then
        sudo systemctl disable --now "$unit" || true
    fi
done
