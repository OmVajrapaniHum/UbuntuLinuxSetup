#!/bin/sh
set -eu

script_dir="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
# shellcheck source=./zzz.d/zzz.src
. "$script_dir/zzz.d/zzz.src"

trap 'rm -rf "$TMP_DIR"' EXIT

for s in "$script_dir"/zzz.d/s*.sh; do
    chmod 750 "$s"
    "$s"
done
