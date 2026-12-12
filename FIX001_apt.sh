#!/bin/sh
set -eu

export DEBIAN_FRONTEND=noninteractive

for src in /etc/apt/sources.list /etc/apt/sources.list.d/*.list; do
    [ -e "$src" ] || continue
    sudo apt modernize-sources -y
    break
done

sudo apt-get -y update

for src in /etc/apt/sources.list /etc/apt/sources.list.d/*.list; do
    if [ -e "$src" ]; then
        echo "Error: legacy source still present: $src" >&2
        exit 1
    fi
done

for f in /etc/apt/sources.list.d/*.sources /etc/apt/sources.list.bak /etc/apt/sources.list.d/*.list.bak; do
    [ -e "$f" ] && ls -ld "$f"
done
