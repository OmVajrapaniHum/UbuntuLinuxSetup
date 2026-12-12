#!/bin/sh
set -eu

export DEBIAN_FRONTEND=noninteractive
APT_OPTS="-o DPkg::Lock::Timeout=60 -o Debug::pkgAcquire::Verbose=true"

has_legacy_sources() {
    for src in /etc/apt/sources.list /etc/apt/sources.list.d/*.list; do
        [ -e "$src" ] && return 0
    done
    return 1
}

conf_file="/etc/apt/apt.conf.d/99custom"
tmp_file="$(mktemp)"
trap 'rm -v -f "$tmp_file"' EXIT

cat <<'EOF' >"$tmp_file"
APT::Install-Recommends "false";
APT::Install-Suggests "false";
DPkg::Lock::Timeout "60";
EOF

sudo install -v -d -m 0755 -o root -g root /etc/apt/apt.conf.d
sudo install -v -m 0644 -o root -g root "$tmp_file" "$conf_file"

if has_legacy_sources; then
    sudo apt-get $APT_OPTS modernize-sources -y
fi

if has_legacy_sources; then
    for src in /etc/apt/sources.list /etc/apt/sources.list.d/*.list; do
        [ -e "$src" ] && printf 'Error: legacy source still present: %s\n' "$src" >&2
    done
    exit 1
fi

sudo apt-get $APT_OPTS -y update
sudo apt-get $APT_OPTS check

for f in /etc/apt/sources.list.d/*.sources /etc/apt/sources.list.bak /etc/apt/sources.list.d/*.list.bak; do
    [ -e "$f" ] && ls -ld "$f"
done
