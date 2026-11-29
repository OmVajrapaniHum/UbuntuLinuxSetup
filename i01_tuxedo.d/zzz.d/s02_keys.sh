#!/bin/sh
set -eu

wget --tries=3 --timeout=15 -qO "$KEY_ASC" "$KEY_URL"
test -s "$KEY_ASC"

sudo gpg --yes --dearmor -o "$KEY_GPG" "$KEY_ASC"
sudo chmod 644 "$KEY_GPG"
