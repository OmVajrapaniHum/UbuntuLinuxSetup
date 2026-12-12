#!/bin/sh
set -eu

export DEBIAN_FRONTEND=noninteractive
APT_OPTS="-o DPkg::Lock::Timeout=60 -o Debug::pkgAcquire::Verbose=true"

sudo apt-get $APT_OPTS -y update
sudo apt-get $APT_OPTS install -y --no-install-recommends --reinstall adwaita-icon-theme yaru-theme-icon

for d in /usr/share/icons/hicolor /usr/share/icons/Yaru; do
    if [ -d "$d" ]; then
        sudo gtk-update-icon-cache -v -f -t "$d"
    fi
done

user="${SUDO_USER:-${USER:-}}"
uid="$(id -u "$user" 2>/dev/null || true)"
bus="/run/user/$uid/bus"

if [ -n "$uid" ] && [ -S "$bus" ] && command -v gsettings >/dev/null 2>&1; then
    sudo -u "$user" \
        DBUS_SESSION_BUS_ADDRESS="unix:path=$bus" \
        XDG_RUNTIME_DIR="/run/user/$uid" \
        gsettings set org.gnome.desktop.interface icon-theme 'Yaru' || true
fi
