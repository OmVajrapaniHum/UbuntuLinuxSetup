#!/bin/sh
set -eu

if [ -f /etc/gdm3/custom.conf ]; then
    sudo sed -i '/^AutomaticLoginEnable=/d; /^AutomaticLogin=/d; /^TimedLoginEnable=/d; /^TimedLogin=/d; /^DisableUserList=/d' /etc/gdm3/custom.conf
fi

sudo mkdir -vp /etc/dconf/profile /etc/dconf/db/gdm.d

sudo tee /etc/dconf/profile/gdm >/dev/null <<'EOF'
user-db:user
system-db:gdm
file-db:/usr/share/gdm/greeter-dconf-defaults
EOF

sudo tee /etc/dconf/db/gdm.d/01-custom-gdm >/dev/null <<'EOF'
[org/gnome/desktop/session]
idle-delay=uint32 120

[org/gnome/desktop/peripherals/touchpad]
tap-to-click=true
EOF

sudo dconf update
