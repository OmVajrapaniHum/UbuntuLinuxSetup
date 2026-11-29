#!/bin/sh
set -eu

export DEBIAN_FRONTEND=noninteractive

sudo apt-get -y update
sudo apt-get install -y --no-install-recommends --reinstall adwaita-icon-theme yaru-theme-icon

sudo gtk-update-icon-cache -f -t /usr/share/icons/hicolor/
sudo gtk-update-icon-cache -f -t /usr/share/icons/Yaru/

target_user="${SUDO_USER:-$USER}"
target_uid="$(id -u "$target_user")"
bus_path="/run/user/$target_uid/bus"

if command -v gsettings >/dev/null 2>&1 && [ -S "$bus_path" ]; then
    sudo -u "$target_user" DBUS_SESSION_BUS_ADDRESS="unix:path=$bus_path" \
        gsettings set org.gnome.desktop.interface icon-theme 'Yaru'
fi
