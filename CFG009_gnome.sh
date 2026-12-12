#!/bin/sh
set -eu

set_gsetting() {
    schema="$1"
    key="$2"
    value="$3"

    if gsettings writable "$schema" "$key" >/dev/null 2>&1; then
        gsettings set "$schema" "$key" "$value"
        printf 'OK: %s %s = %s\n' "$schema" "$key" "$value"
    else
        printf 'SKIP (not writable/present): %s %s\n' "$schema" "$key" >&2
    fi
}

# Schlanke GNOME-Oberflaeche (ohne Animationen / Hot Corners)
set_gsetting org.gnome.desktop.interface enable-animations false
set_gsetting org.gnome.desktop.interface enable-hot-corners false
set_gsetting org.gnome.desktop.privacy remember-recent-files false
set_gsetting org.gnome.mutter edge-tiling true
set_gsetting org.gnome.mutter dynamic-workspaces true

# Einfarbiger anthrazitfarbener Desktophintergrund ohne Bild
set_gsetting org.gnome.desktop.background picture-options "'none'"
set_gsetting org.gnome.desktop.background picture-uri "''"
set_gsetting org.gnome.desktop.background picture-uri-dark "''"
set_gsetting org.gnome.desktop.background color-shading-type "'solid'"
set_gsetting org.gnome.desktop.background primary-color "'#2b2d30'"
