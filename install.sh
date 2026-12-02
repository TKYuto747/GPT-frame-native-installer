#!/usr/bin/env bash
set -euo pipefail
umask 077
die(){ echo "Error: $*" >&2; exit 1; }
[[ $EUID != 0 ]] || die "Do not run as root"
[[ $(uname -m) == aarch64 ]] || die "ARM64 required"
for c in curl gpg gpgv awk bsdtar mktemp realpath; do command -v "$c" >/dev/null || die "Missing $c"; done
[[ $# -le 1 ]] || die "Usage: bash install.sh [VERSION]"
version=${1:-26.1123.92249}
# Fingerprint transcribed from the official installer on the test device.
# Independent upstream retrieval is still pending.
fingerprint=3BFA0E4AE8B8CC16A2D9BA684A3B4A566C4660E4
[[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || die "Invalid version"
[[ $fingerprint =~ ^([0-9A-F]{40}|[0-9A-F]{64})$ ]] || die "Invalid fingerprint"
base="$HOME/.local/share/frame-native-installer"
mkdir -p "$base" "$HOME/.local/share/applications"
work=$(mktemp -d "$base/.stage.XXXXXXXX")
trap 'rm -rf -- "$work"' EXIT
mkdir -m 700 "$work/gnupg"
export GNUPGHOME="$work/gnupg"
root="https://persistent.oaistatic.com/codex-app-prod/linux/arch/$version"
curl --proto '=https' --proto-redir '=https' --http1.1 -fL --retry 3 -o "$work/key.gpg" "$root/repository-signing-key.gpg"
gpg --batch --import "$work/key.gpg"
gpg --batch --with-colons --fingerprint --list-keys | awk -F: -v f="$fingerprint" '$1=="pub"{p=1;next} $1=="fpr"&&p{if($10==f)ok=1;p=0} END{exit !ok}' || die "Key fingerprint mismatch"
gpg --batch --export "$fingerprint" > "$work/trusted.gpg"
pkg="chatgpt-bin-$version-1-aarch64.pkg.tar.zst"
url="https://persistent.oaistatic.com/codex-app-prod/linux/arch/$version/aarch64/$pkg"
for suffix in "" ".sig"; do
 curl --proto '=https' --proto-redir '=https' --http1.1 -fL --retry 3 -o "$work/$pkg$suffix" "$url$suffix"
done
gpgv --keyring "$work/trusted.gpg" "$work/$pkg.sig" "$work/$pkg"
for suffix in "" ".sig"; do
 curl --proto '=https' --proto-redir '=https' --http1.1 -fL --retry 3 -o "$work/openai-chatgpt.db$suffix" "$root/aarch64/openai-chatgpt.db$suffix"
done
gpgv --keyring "$work/trusted.gpg" "$work/openai-chatgpt.db.sig" "$work/openai-chatgpt.db"
mkdir "$work/app"
bsdtar -xf "$work/$pkg" -C "$work/app"
exe="$work/app/usr/bin/chatgpt"
[[ -x $exe ]] || die "Expected launcher missing"
resolved=$(realpath "$exe")
[[ $resolved == "$work/app/"* ]] || die "Launcher escapes package"
dest="$base/$version"
[[ ! -e $dest ]] || die "Version already installed"
mv "$work/app" "$dest"
if [[ -L $base/current ]]; then
 ln -sfn "$(readlink "$base/current")" "$base/previous"
fi
ln -sfn "$dest" "$base/current"
icon="$base/current/usr/share/pixmaps/chatgpt.png"
[[ -f $icon ]] || icon=chatgpt
cat > "$HOME/.local/share/applications/frame-chatgpt.desktop" <<EOF
[Desktop Entry]
Name=ChatGPT (Steam Frame)
Exec="$base/current/usr/bin/chatgpt"
Icon=$icon
Terminal=false
Type=Application
Categories=Network;Utility;
EOF
echo "Installed $version. Launch from the application menu. Runtime compatibility is not guaranteed."
