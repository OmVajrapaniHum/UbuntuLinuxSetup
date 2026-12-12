#!/bin/sh
set -eu

export DEBIAN_FRONTEND=noninteractive
APT_OPTS="-o DPkg::Lock::Timeout=60 -o Debug::pkgAcquire::Verbose=true"

disable_units="
cups.service
cups-browsed.service
cups.socket
cups-browsed.path
"

for unit in $disable_units; do
    if systemctl list-unit-files "$unit" >/dev/null 2>&1; then
        sudo systemctl disable --now --verbose "$unit" || true
    fi
done
