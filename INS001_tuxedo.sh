#!/bin/sh
set -eu

export DEBIAN_FRONTEND=noninteractive
APT_OPTS="-o DPkg::Lock::Timeout=60 -o Debug::pkgAcquire::Verbose=true"

key_url="https://deb.tuxedocomputers.com/0x54840598.pub.asc"
key_gpg="/usr/share/keyrings/tuxedo-archive-keyring.gpg"
sources_file="/etc/apt/sources.list.d/tuxedo.sources"

tmp_dir="$(mktemp -d)"
trap 'rm -rvf "$tmp_dir"' EXIT

tmp_key="$tmp_dir/tuxedo-archive-keyring.gpg"
tmp_sources="$tmp_dir/tuxedo.sources"

sudo apt-get $APT_OPTS -y update
sudo apt-get $APT_OPTS install -y --no-install-recommends wget gpg ca-certificates

wget --tries=3 --timeout=15 -v -O "$tmp_dir/tuxedo.pub.asc" "$key_url"
gpg --yes --dearmor -v -o "$tmp_key" "$tmp_dir/tuxedo.pub.asc"

sudo install -v -d -m 0755 -o root -g root /usr/share/keyrings
sudo install -v -m 0644 -o root -g root "$tmp_key" "$key_gpg"

sudo rm -vf /etc/apt/sources.list.d/tuxedo-computers.sources

cat <<EOF >"$tmp_sources"
Types: deb
URIs: https://deb.tuxedocomputers.com/ubuntu
Suites: resolute
Components: main
Signed-By: $key_gpg
EOF

sudo install -v -d -m 0755 -o root -g root /etc/apt/sources.list.d
sudo install -v -m 0644 -o root -g root "$tmp_sources" "$sources_file"

sudo apt-get $APT_OPTS -y update
apt-cache policy tuxedo-control-center
