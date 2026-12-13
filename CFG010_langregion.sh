#!/bin/sh
set -eu

sudo apt-get update
sudo apt-get install -y \
    locales \
    language-pack-en \
    language-pack-gnome-en \
    language-pack-de \
    language-pack-gnome-de

sudo apt-get purge -y \
    ibus-table \
    ibus-table-cangjie-big \
    ibus-table-cangjie3 \
    ibus-table-cangjie5
sudo apt-get autoremove -y

sudo rm -vf /var/lib/locales/supported.d/*
printf 'en_US.UTF-8 UTF-8\nde_DE.UTF-8 UTF-8\n' | sudo tee /var/lib/locales/supported.d/local >/dev/null

sudo sed -i 's/^[[:space:]]*\([a-zA-Z0-9_@.-]\+[[:space:]]\+UTF-8\)/# \1/' /etc/locale.gen
sudo sed -i 's/^#[[:space:]]*\(en_US\.UTF-8[[:space:]]\+UTF-8\)/\1/; s/^#[[:space:]]*\(de_DE\.UTF-8[[:space:]]\+UTF-8\)/\1/' /etc/locale.gen
sudo locale-gen --purge

sudo localectl set-locale \
    LANG=en_US.UTF-8 \
    LC_MESSAGES=en_US.UTF-8 \
    LC_NUMERIC=de_DE.UTF-8 \
    LC_TIME=de_DE.UTF-8 \
    LC_MONETARY=de_DE.UTF-8 \
    LC_PAPER=de_DE.UTF-8 \
    LC_NAME=de_DE.UTF-8 \
    LC_ADDRESS=de_DE.UTF-8 \
    LC_TELEPHONE=de_DE.UTF-8 \
    LC_MEASUREMENT=de_DE.UTF-8 \
    LC_IDENTIFICATION=de_DE.UTF-8

sudo busctl call org.freedesktop.Accounts "/org/freedesktop/Accounts/User$(id -u)" org.freedesktop.Accounts.User SetLanguage s 'en_US.UTF-8'
sudo busctl call org.freedesktop.Accounts "/org/freedesktop/Accounts/User$(id -u)" org.freedesktop.Accounts.User SetFormatsLocale s 'de_DE.UTF-8'

gsettings set org.gnome.system.locale region "'de_DE.UTF-8'"

im-config -n none
sudo systemctl --global mask org.freedesktop.IBus.session.GNOME.service
mkdir -vp "${HOME}/.config/autostart"
printf '[Desktop Entry]\nType=Application\nName=IBus\nHidden=true\n' >"${HOME}/.config/autostart/org.freedesktop.IBus.session.GNOME.desktop"

sudo sed -i '/^\(GTK_IM_MODULE\|QT_IM_MODULE\|CLUTTER_IM_MODULE\|XMODIFIERS\)=/d' /etc/environment
printf 'GTK_IM_MODULE=none\nQT_IM_MODULE=none\nCLUTTER_IM_MODULE=none\nXMODIFIERS=@im=none\n' | sudo tee -a /etc/environment >/dev/null
