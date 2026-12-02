#!/usr/bin/env bash
set -euo pipefail
[[ $EUID != 0 ]] || exit 1
read -r -p "Remove installer-managed versions and launcher? [y/N] " answer
[[ $answer == y || $answer == Y ]] || exit 0
rm -f -- "$HOME/.local/share/applications/frame-chatgpt.desktop"
rm -rf -- "$HOME/.local/share/frame-native-installer"
echo "Removed. ChatGPT profile data and earlier manual installations were retained."
