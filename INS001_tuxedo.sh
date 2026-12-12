#!/bin/sh
set -eu

export DEBIAN_FRONTEND=noninteractive

key_url="https://deb.tuxedocomputers.com/0x54840598.pub.asc"
key_gpg="/usr/share/keyrings/tuxedo-archive-keyring.gpg"
sources_file="/etc/apt/sources.list.d/tuxedo.sources"

tmp_dir="$(mktemp -d)"
trap 'rm -rf "$tmp_dir"' EXIT

sudo apt-get -y update
sudo apt-get install -y --no-install-recommends wget gpg ca-certificates

wget --tries=3 --timeout=15 -qO "$tmp_dir/tuxedo.pub.asc" "$key_url"
sudo gpg --yes --dearmor -o "$key_gpg" "$tmp_dir/tuxedo.pub.asc"
sudo chmod 644 "$key_gpg"

sudo rm -f /etc/apt/sources.list.d/tuxedo-computers.sources

sudo tee "$sources_file" >/dev/null <<EOF
Types: deb
URIs: https://deb.tuxedocomputers.com/ubuntu
Suites: resolute
Components: main
Signed-By: $key_gpg
EOF
sudo chmod 644 "$sources_file"

sudo apt-get -y update
apt-cache policy tuxedo-control-center
