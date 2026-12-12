#!/bin/sh
set -eu

export DEBIAN_FRONTEND=noninteractive
APT_OPTS="-o DPkg::Lock::Timeout=60 -o Debug::pkgAcquire::Verbose=true"

sysctl_file="/etc/sysctl.d/99-custom.conf"
tmp_file="$(mktemp)"
trap 'rm -rvf "$tmp_file"' EXIT

if systemctl list-unit-files fstrim.timer >/dev/null 2>&1; then
    sudo systemctl enable --now --verbose fstrim.timer
fi

cat <<'INNER_EOF' >"$tmp_file"
vm.swappiness = 10
INNER_EOF

sudo install -v -d -m 0755 -o root -g root /etc/sysctl.d
sudo install -v -m 0644 -o root -g root "$tmp_file" "$sysctl_file"
sudo sysctl --system
