#!/bin/sh
set -eu

export DEBIAN_FRONTEND=noninteractive

sudo apt-get -y update
sudo apt-get install -y --no-install-recommends wget gpg ca-certificates

tmp_dir="$(mktemp -d)"
trap 'rm -rf "$tmp_dir"' EXIT

key_url="https://deb.tuxedocomputers.com/0x54840598.pub.asc"
key_asc="$tmp_dir/tuxedo.pub.asc"
key_gpg="/usr/share/keyrings/tuxedo-archive-keyring.gpg"
sources_file="/etc/apt/sources.list.d/tuxedo.sources"
sources_tmp="$tmp_dir/tuxedo.sources"

wget --tries=3 --timeout=15 -qO "$key_asc" "$key_url"
test -s "$key_asc"

sudo gpg --yes --dearmor -o "$key_gpg" "$key_asc"
sudo chmod 644 "$key_gpg"

# Remove duplicate source file created from legacy tuxedo-computers.list
sudo rm -f /etc/apt/sources.list.d/tuxedo-computers.sources

cat <<EOF >"$sources_tmp"
Types: deb
URIs: https://deb.tuxedocomputers.com/ubuntu
Suites: resolute
Components: main
Signed-By: ${key_gpg}
EOF

sudo cp -f "$sources_tmp" "$sources_file"
sudo chmod 644 "$sources_file"

update_log="$tmp_dir/apt-update.log"
sudo apt-get -y update >"$update_log" 2>&1
cat "$update_log"

# Verify keyring, single source definition, and zero duplicate/missing-key notices
test -s "$key_gpg"
test -s "$sources_file"
if grep -qE 'configured multiple times|Missing Signed-By' "$update_log"; then
    echo "Error: duplicate or unsigned source detected" >&2
    exit 1
fi

apt-cache policy tuxedo-control-center
