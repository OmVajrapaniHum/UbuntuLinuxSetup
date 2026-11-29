#!/bin/sh
set -eu

# Remove duplicate source file created from legacy tuxedo-computers.list
sudo rm -f "$LEGACY_SOURCES_FILE"

cat <<EOF >"$SOURCES_TMP"
Types: deb
URIs: https://deb.tuxedocomputers.com/ubuntu
Suites: resolute
Components: main
Signed-By: ${KEY_GPG}
EOF

sudo cp -f "$SOURCES_TMP" "$SOURCES_FILE"
sudo chmod 644 "$SOURCES_FILE"

sudo apt-get -y update >"$UPDATE_LOG" 2>&1
cat "$UPDATE_LOG"
