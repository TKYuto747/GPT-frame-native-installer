# GPT Frame Native Installer

Unofficial rootless native ChatGPT installer for Valve Steam Frame and SteamOS ARM64.

**Development status: experimental, not released.** Manual package extraction and desktop launch were reported successful on one Steam Frame on December 2, 2026. Clean-device rootless installation, login, audio and reboot compatibility remain to be validated.

## Design requirements

- Official package downloads only; no redistribution of proprietary binaries.
- Detached signature verification against an independently authenticated signing-key fingerprint.
- User-space installation; no sudo, pacman upgrades or changes to read-only protection.
- Desktop launcher and rollback support.

## Roadmap

- [ ] Authenticate official package source and signing key.
- [ ] Implement rootless installer.
- [ ] Test on a clean Steam Frame.
- [ ] Validate updates, rollback and uninstall.
- [ ] Publish v0.1.0-alpha.

## 繁體中文

本專案旨在以使用者目錄部署官方 Linux ARM64 ChatGPT 客戶端。2026 年 12 月 2 日已有一台 Steam Frame 手動解包並成功啟動的回報，桌面捷徑亦已建立。先前測試曾修改系統金鑰及套件庫，因此全新設備的零 root 安裝仍待驗證。

本專案並非 OpenAI 或 Valve 官方專案，不包含官方客戶端。安裝工具與官方客戶端的授權各自獨立。

## Experimental test

Clone this repository and run `bash install.sh` as a normal user. Default package version: 26.1123.92249. The signing pin was transcribed from the upstream installer displayed on the test device; independent upstream retrieval is pending. Both the package and repository database signatures must verify. This script has not yet been tested on hardware. Do not use sudo. Existing ~/chatgpt installations are left in place.
