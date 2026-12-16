#!/usr/bin/env sh
set -eu

SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)
cd "$SCRIPT_DIR/.."

cd synapses
npm ci
cd ..

rm -rf docs

cd synapses
npm run docs
