#!/bin/sh
set -eu

export DEBIAN_FRONTEND=noninteractive
APT_OPTS="-o DPkg::Lock::Timeout=60 -o Debug::pkgAcquire::Verbose=true"

tmp_dir="$(mktemp -d)"
trap 'rm -rvf "$tmp_dir"' EXIT

key_gpg="/usr/share/keyrings/microsoft.gpg"
sources_file="/etc/apt/sources.list.d/vscode.sources"
tmp_key="$tmp_dir/microsoft.gpg"
tmp_sources="$tmp_dir/vscode.sources"

sudo rm -vf "$sources_file" /etc/apt/sources.list.d/vscode.list

sudo apt-get $APT_OPTS -y update
sudo apt-get $APT_OPTS install -y --no-install-recommends wget gpg ca-certificates git

wget --tries=3 --timeout=15 -v -O "$tmp_dir/microsoft.asc" "https://packages.microsoft.com/keys/microsoft.asc"
gpg --yes --dearmor -v -o "$tmp_key" "$tmp_dir/microsoft.asc"

sudo install -v -d -m 0755 -o root -g root /usr/share/keyrings
sudo install -v -m 0644 -o root -g root "$tmp_key" "$key_gpg"

cat <<EOF >"$tmp_sources"
Types: deb
URIs: https://packages.microsoft.com/repos/code
Suites: stable
Components: main
Architectures: amd64
Signed-By: $key_gpg
EOF

sudo install -v -d -m 0755 -o root -g root /etc/apt/sources.list.d
sudo install -v -m 0644 -o root -g root "$tmp_sources" "$sources_file"

sudo apt-get $APT_OPTS -y update
sudo apt-get $APT_OPTS install -y --no-install-recommends code

dpkg -l code
