#!/bin/sh
set -eu

export DEBIAN_FRONTEND=noninteractive

sudo apt-get -y update
sudo apt-get install -y --no-install-recommends \
    libreoffice-writer libreoffice-calc libreoffice-impress \
    inkscape gimp
