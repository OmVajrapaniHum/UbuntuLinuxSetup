#!/bin/sh
set -eu

export DEBIAN_FRONTEND=noninteractive

sudo apt-get -y update
sudo apt-get install -y --no-install-recommends \
    tar libarchive-tools cpio binutils \
    bzip2 bzip3 gzip pigz lrzip lz4 lzip lzop xz-utils zstd \
    7zip unrar zip unzip \
    atool unp \
    cabextract par2 sharutils
