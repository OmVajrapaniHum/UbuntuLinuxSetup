#!/bin/sh
set -eu

export DEBIAN_FRONTEND=noninteractive

tmp_dir="$(mktemp -d)"
trap 'rm -rf "$tmp_dir"' EXIT

key_gpg="/usr/share/keyrings/microsoft.gpg"
sources_file="/etc/apt/sources.list.d/vscode.sources"

sudo rm -f "$sources_file" /etc/apt/sources.list.d/vscode.list

sudo apt-get -y update
sudo apt-get install -y --no-install-recommends wget gpg ca-certificates git

wget --tries=3 --timeout=15 -qO "$tmp_dir/microsoft.asc" "https://packages.microsoft.com/keys/microsoft.asc"
sudo gpg --yes --dearmor -o "$key_gpg" "$tmp_dir/microsoft.asc"
sudo chmod 644 "$key_gpg"

sudo tee "$sources_file" >/dev/null <<EOF
Types: deb
URIs: https://packages.microsoft.com/repos/code
Suites: stable
Components: main
Architectures: amd64
Signed-By: $key_gpg
EOF
sudo chmod 644 "$sources_file"

sudo apt-get -y update
sudo apt-get install -y --no-install-recommends code
