#!/bin/sh
set -eu

export DEBIAN_FRONTEND=noninteractive
APT_OPTS="-o DPkg::Lock::Timeout=60 -o Debug::pkgAcquire::Verbose=true"

dropin_dir="/etc/default/grub.d"
conf_file="$dropin_dir/99-custom.cfg"
tmp_file="$(mktemp)"
trap 'rm -rvf "$tmp_file"' EXIT

cat <<'EOF' >"$tmp_file"
GRUB_TIMEOUT=0
GRUB_TIMEOUT_STYLE=hidden
GRUB_RECORDFAIL_TIMEOUT=5
GRUB_DISABLE_OS_PROBER=true
GRUB_CMDLINE_LINUX_DEFAULT="plymouth.enable=0 psmouse.proto=bare"
EOF

sudo install -v -d -m 0755 -o root -g root "$dropin_dir"
sudo install -v -m 0644 -o root -g root "$tmp_file" "$conf_file"

for script in \
    /etc/grub.d/10_linux_zfs \
    /etc/grub.d/20_linux_xen \
    /etc/grub.d/20_memtest86+ \
    /etc/grub.d/30_os-prober \
    /etc/grub.d/30_uefi-firmware \
    /etc/grub.d/35_fwupd; do
    if [ -e "$script" ]; then
        sudo chmod -v -x "$script"
    fi
done

sudo grub-mkconfig -o /boot/grub/grub.cfg
