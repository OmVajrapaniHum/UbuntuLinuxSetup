#!/bin/sh
set -eu

export DEBIAN_FRONTEND=noninteractive

sudo apt-get -y update
sudo apt-get install -y --no-install-recommends \
    inxi tree btop glances ncdu mc yt-dlp jq ripgrep fd-find fzf \
    rsync 7zip unzip zip lsof pciutils usbutils lm-sensors

systemctl list-unit-files glances.service >/dev/null 2>&1 &&
    sudo systemctl disable --now glances.service
