#!/usr/bin/env sh
set -eu

SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)
cd "$SCRIPT_DIR/.."

sh "$SCRIPT_DIR/build-lib.sh"
sh "$SCRIPT_DIR/build-docs.sh"
cp synapses/readme.md readme.md
