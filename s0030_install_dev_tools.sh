#!/bin/sh
set -eu

export DEBIAN_FRONTEND=noninteractive

sudo apt-get -y update

# C / C++ development toolchain, build systems, debuggers & analysis
sudo apt-get install -y --no-install-recommends \
    build-essential \
    gdb \
    clang \
    clangd \
    clang-format \
    clang-tidy \
    cppcheck \
    cmake \
    ninja-build \
    pkg-config \
    valgrind \
    strace

# Python development tools, linters, formatters & testing
sudo apt-get install -y --no-install-recommends \
    python3-full \
    python3-dev \
    python3-pip \
    black \
    mypy \
    python3-pytest \
    python3-coverage

# Shell scripting linters, formatters & testing
sudo apt-get install -y --no-install-recommends \
    shellcheck \
    shfmt \
    bats

# Configure global C/C++ clang-format defaults (only if not already present)
if [ ! -f "$HOME/.clang-format" ]; then
    cat <<'EOF' >"$HOME/.clang-format"
BasedOnStyle: LLVM
IndentWidth: 4
TabWidth: 4
UseTab: Never
AlignAfterOpenBracket: Align
AlignOperands: Align
ColumnLimit: 100
EOF
fi

# Configure GDB history and disable pagination (only if not already present)
if [ ! -f "$HOME/.gdbinit" ]; then
    cat <<'EOF' >"$HOME/.gdbinit"
set pagination off
set history save on
set history size 10000
set history filename ~/.gdb_history
EOF
fi

# Verify configuration files exist and are non-empty
for cfg in "$HOME/.clang-format" "$HOME/.gdbinit"; do
    test -s "$cfg"
    ls -la "$cfg"
done
