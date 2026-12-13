#!/bin/sh
set -eu

set_gsetting() {
    if gsettings list-schemas | grep -qx "$1" && gsettings list-keys "$1" | grep -qx "$2"; then
        gsettings set "$1" "$2" "$3"
    fi
}

set_gsetting 'org.gnome.desktop.interface' 'enable-animations' 'false'
set_gsetting 'org.gnome.desktop.interface' 'enable-hot-corners' 'false'
set_gsetting 'org.gnome.desktop.interface' 'color-scheme' "'prefer-dark'"
set_gsetting 'org.gnome.desktop.privacy' 'remember-recent-files' 'false'
set_gsetting 'org.gnome.mutter' 'edge-tiling' 'false'
set_gsetting 'org.gnome.mutter' 'dynamic-workspaces' 'false'
set_gsetting 'org.gnome.desktop.background' 'picture-options' "'none'"
set_gsetting 'org.gnome.desktop.background' 'picture-uri' "''"
set_gsetting 'org.gnome.desktop.background' 'picture-uri-dark' "''"
set_gsetting 'org.gnome.desktop.background' 'color-shading-type' "'solid'"
set_gsetting 'org.gnome.desktop.background' 'primary-color' "'#2c2d30'"
