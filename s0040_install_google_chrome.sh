#!/bin/sh
set -eu

export DEBIAN_FRONTEND=noninteractive

sudo apt-get -y update
sudo apt-get install -y --no-install-recommends wget ca-certificates

tmp_dir="$(mktemp -d)"
trap 'rm -rf "$tmp_dir"' EXIT

deb_file="$tmp_dir/google-chrome-stable_current_amd64.deb"
wget --tries=3 --timeout=15 -O "$deb_file" \
    "https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb"

if ! sudo dpkg -i "$deb_file"; then
    sudo apt-get install -y --no-install-recommends -f
fi

for repo_file in /etc/apt/sources.list.d/google-chrome*; do
    [ -e "$repo_file" ] || continue
    ls -l "$repo_file"
    cat "$repo_file"
done

sudo apt-get -y update

# Verify installation status and version automatically
dpkg-query -W -f='${Status}\t${Version}\n' google-chrome-stable | grep -q '^install ok installed\t'
dpkg-query -W -f='${Package} ${Version} (${Status})\n' google-chrome-stable
