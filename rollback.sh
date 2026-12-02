#!/usr/bin/env bash
set -euo pipefail
base="$HOME/.local/share/frame-native-installer"
[[ -L $base/current && -L $base/previous ]] || { echo "No previous version"; exit 1; }
old=$(readlink "$base/previous")
new=$(readlink "$base/current")
[[ $old == "$base/"* && -x $old/usr/bin/chatgpt ]] || exit 1
ln -sfn "$old" "$base/current"
ln -sfn "$new" "$base/previous"
echo "Rolled back. Restart ChatGPT."
