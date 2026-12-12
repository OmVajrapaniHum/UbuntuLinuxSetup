#!/bin/sh
set -eu

export DEBIAN_FRONTEND=noninteractive

boot_disable_units="
kdump-tools.service
NetworkManager-wait-online.service
apport-autoreport.service
apport-autoreport.path
apport-autoreport.timer
apport.service
plymouth-quit-wait.service
plymouth-start.service
plymouth-read-write.service
"

for unit in $boot_disable_units; do
    if systemctl list-unit-files "$unit" >/dev/null 2>&1; then
        sudo systemctl disable --now --verbose "$unit" || true
        sudo systemctl mask --verbose "$unit" || true
    fi
done
