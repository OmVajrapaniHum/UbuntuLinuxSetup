#!/bin/sh
set -eu

export DEBIAN_FRONTEND=noninteractive

sudo apt-get -y update
sudo apt-get install -y --no-install-recommends \
    build-essential gdb clang clangd clang-format clang-tidy cppcheck \
    cmake ninja-build pkg-config valgrind strace \
    python3-full python3-dev python3-pip black mypy python3-pytest python3-coverage \
    shellcheck shfmt bats

[ -f "$HOME/.clang-format" ] || cat <<'EOF' >"$HOME/.clang-format"
BasedOnStyle: LLVM
IndentWidth: 4
TabWidth: 4
UseTab: Never
AlignAfterOpenBracket: Align
AlignOperands: Align
ColumnLimit: 100
EOF

[ -f "$HOME/.gdbinit" ] || cat <<'EOF' >"$HOME/.gdbinit"
set pagination off
set history save on
set history size 10000
set history filename ~/.gdb_history
EOF

test -s "$HOME/.clang-format" && ls -la "$HOME/.clang-format"
test -s "$HOME/.gdbinit" && ls -la "$HOME/.gdbinit"
