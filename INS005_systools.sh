#!/bin/sh
set -eu

export DEBIAN_FRONTEND=noninteractive

sudo apt-get -y update
sudo apt-get install -y --no-install-recommends \
    inxi tree btop ncdu mc yt-dlp jq ripgrep fd-find fzf \
    rsync 7zip lsof pciutils usbutils lm-sensors
