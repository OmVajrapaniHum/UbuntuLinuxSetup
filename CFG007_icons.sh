#!/bin/sh
set -eu

export DEBIAN_FRONTEND=noninteractive

sudo apt-get -y update
sudo apt-get install -y --no-install-recommends --reinstall adwaita-icon-theme yaru-theme-icon

for d in /usr/share/icons/hicolor /usr/share/icons/Yaru; do
    [ -d "$d" ] && sudo gtk-update-icon-cache -f -t "$d"
done

user="${SUDO_USER:-${USER:-}}"
uid="$(id -u "$user" 2>/dev/null || true)"
bus="/run/user/$uid/bus"

[ -n "$uid" ] && [ -S "$bus" ] && command -v gsettings >/dev/null 2>&1 &&
    sudo -u "$user" \
        DBUS_SESSION_BUS_ADDRESS="unix:path=$bus" \
        XDG_RUNTIME_DIR="/run/user/$uid" \
        gsettings set org.gnome.desktop.interface icon-theme 'Yaru' || true
