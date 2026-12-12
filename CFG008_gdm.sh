#!/bin/sh
set -eu

custom_conf="/etc/gdm3/custom.conf"
profile_dir="/etc/dconf/profile"
db_dir="/etc/dconf/db/gdm.d"
tmp_conf="$(mktemp)"
tmp_dconf="$(mktemp)"
trap 'rm -rvf "$tmp_conf" "$tmp_dconf"' EXIT

cat <<'EOF' >"$tmp_conf"
[daemon]
WaylandEnable=true
DisableUserList=false

[security]

[xdmcp]

[chooser]

[debug]
Enable=false
EOF

cat <<'EOF' >"$tmp_dconf"
[org/gnome/desktop/peripherals/touchpad]
tap-to-click=true

[org/gnome/desktop/session]
idle-delay=uint32 120
EOF

sudo install -v -d -m 0755 -o root -g root /etc/gdm3 "$profile_dir" "$db_dir"
sudo install -v -m 0644 -o root -g root "$tmp_conf" "$custom_conf"

printf 'user-db:user\nsystem-db:gdm\n' | sudo tee "$profile_dir/gdm" >/dev/null
sudo chmod 0644 "$profile_dir/gdm"

sudo install -v -m 0644 -o root -g root "$tmp_dconf" "$db_dir/01-custom-gdm"
sudo dconf update
