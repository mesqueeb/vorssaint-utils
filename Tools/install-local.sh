#!/bin/zsh
set -euo pipefail
cd "$(dirname "$0")/.."

git switch main
./build.sh --install
open /Applications/Vorssaint.app
