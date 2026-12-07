#!/bin/zsh
set -euo pipefail
cd "$(dirname "$0")/.."

git switch main
./build.sh --install
stage="$PWD/build/stage/Vorssaint.app"
if [[ -d "$stage" ]]; then
    /System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister -u "$stage" || true
    /usr/bin/trash "$stage"
fi
open /Applications/Vorssaint.app
