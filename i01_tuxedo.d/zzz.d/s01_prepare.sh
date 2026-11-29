#!/bin/sh
set -eu

sudo apt-get -y update
sudo apt-get install -y --no-install-recommends wget gpg ca-certificates
