#!/bin/sh
set -eu

export DEBIAN_FRONTEND=noninteractive

env_file="/etc/environment"
tmp_dir="$(mktemp -d)"
trap 'rm -rf "$tmp_dir"' EXIT

sudo apt-get -y update
sudo apt-get install -y --no-install-recommends \
    vainfo \
    intel-media-va-driver-non-free \
    mesa-va-drivers \
    libva-drm2 \
    libva-x11-2

tmp_env="$tmp_dir/environment.new"
cp "$env_file" "$tmp_env"

for entry in "LIBVA_DRIVER_NAME=iHD" "VDPAU_DRIVER=va_gl"; do
    key="${entry%%=*}"
    next_env="$tmp_dir/environment.next"

    awk -v k="$key" -v line="$entry" '
        BEGIN { replaced = 0 }
        $0 ~ ("^" k "=") {
            if (!replaced) {
                print line
                replaced = 1
            }
            next
        }
        { print }
        END {
            if (!replaced) {
                print line
            }
        }
    ' "$tmp_env" >"$next_env"

    mv "$next_env" "$tmp_env"
done

sudo install -m 0644 -o root -g root "$tmp_env" "$env_file"

vainfo || true
