#!/bin/sh
set -eu

export DEBIAN_FRONTEND=noninteractive

has_list=0
for src in /etc/apt/sources.list /etc/apt/sources.list.d/*.list; do
    [ -e "$src" ] || continue
    has_list=1
    break
done

if [ "$has_list" -eq 1 ]; then
    yes | sudo apt modernize-sources
else
    echo "No legacy .list files found; skipping apt modernize-sources."
fi

sudo apt-get -y update

# Verify no active .list source files remain while keeping .bak backups
for src in /etc/apt/sources.list /etc/apt/sources.list.d/*.list; do
    if [ -e "$src" ]; then
        echo "Error: legacy source still present: $src" >&2
        exit 1
    fi
done

ls -la /etc/apt/sources.list.d/*.sources
ls -la /etc/apt/sources.list.bak /etc/apt/sources.list.d/*.list.bak 2>/dev/null || true
