#!/bin/sh
set -eu

fstab_file="/etc/fstab"
tmp_fstab="$(mktemp)"
trap 'rm -f "$tmp_fstab"' EXIT

awk '
BEGIN { OFS = "\t" }
/^[[:space:]]*#/ || NF < 4 { print; next }
$2 == "/" || $2 == "/home" {
    if ($4 !~ /(^|,)noatime(,|$)/) {
        if ($4 ~ /(^|,)relatime(,|$)/) {
            gsub(/(^|,)relatime(,|$)/, ",", $4)
            gsub(/^,+|,+$/, "", $4)
            gsub(/,,+/, ",", $4)
        }
        $4 = ($4 == "" || $4 == "defaults") ? "noatime" : $4 ",noatime"
    }
}
{ print }
' "$fstab_file" >"$tmp_fstab"

sudo install -v -m 0644 -o root -g root "$tmp_fstab" "$fstab_file"
sudo systemctl daemon-reload
sudo mount -v -o remount /
sudo mount -v -o remount /home

cat -n /etc/fstab
grep -E ' (/|/home) ' /proc/mounts
findmnt -o TARGET,SOURCE,FSTYPE,OPTIONS /
findmnt -n -o TARGET,SOURCE,FSTYPE,OPTIONS /home
