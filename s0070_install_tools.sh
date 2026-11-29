#!/bin/sh
set -eu

export DEBIAN_FRONTEND=noninteractive

# Deduplicated CLI diagnostic, filesystem, archive, and hardware tools (APT only)
pkgs="
    inxi
    tree
    btop
    glances
    ncdu
    mc
    yt-dlp
    jq
    ripgrep
    fd-find
    fzf
    rsync
    7zip
    unzip
    zip
    lsof
    pciutils
    usbutils
    lm-sensors
"

sudo apt-get -y update
# shellcheck disable=SC2086
sudo apt-get install -y --no-install-recommends $pkgs

# Disable background glances daemon if present so glances only runs interactively
if systemctl list-unit-files glances.service >/dev/null 2>&1; then
    sudo systemctl disable --now glances.service
    test "$(systemctl is-enabled glances.service 2>/dev/null || true)" = "disabled"
    test "$(systemctl is-active glances.service 2>/dev/null || true)" != "active"
fi

# Verify each requested package is installed
for pkg in $pkgs; do
    dpkg-query -W -f='${Package}\t${Version}\t${Status}\n' "$pkg" | grep -q 'install ok installed$'
done

# Verify key commands in PATH (fd-find provides fdfind on Ubuntu)
for cmd in inxi tree btop glances ncdu mc yt-dlp jq rg fdfind fzf rsync 7z unzip zip lsof lspci lsusb sensors; do
    command -v "$cmd" >/dev/null 2>&1
done

# shellcheck disable=SC2086
dpkg-query -W -f='${Package} ${Version}\n' $pkgs
