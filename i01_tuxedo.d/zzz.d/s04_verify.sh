#!/bin/sh
set -eu

# Verify keyring, single source definition, and zero duplicate/missing-key notices
test -s "$KEY_GPG"
test -s "$SOURCES_FILE"
test ! -e "$LEGACY_SOURCES_FILE"
test -s "$UPDATE_LOG"

if grep -qE 'configured multiple times|Missing Signed-By' "$UPDATE_LOG"; then
    echo "Error: duplicate or unsigned source detected" >&2
    exit 1
fi
