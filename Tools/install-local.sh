#!/bin/zsh
set -euo pipefail
cd "$(dirname "$0")/.."

git switch main

app="/Applications/Vorssaint.app"
binary="$app/Contents/MacOS/Vorssaint"
# Quit the running copy first, so the relaunch below starts the new build.
if pgrep -f "$binary" >/dev/null; then
    osascript -e 'quit app id "com.vorssaint.utils"' || true
    for _ in {1..40}; do
        pgrep -f "$binary" >/dev/null || break
        sleep 0.25
    done
    if pgrep -f "$binary" >/dev/null; then
        echo "Vorssaint did not quit; quit it and run this again." >&2
        exit 1
    fi
fi

./build.sh --install
stage="$PWD/build/stage/Vorssaint.app"
if [[ -d "$stage" ]]; then
    /System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister -u "$stage" || true
    /usr/bin/trash "$stage"
fi
open "$app"
