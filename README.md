# GPT Frame Native Installer

**Unofficial, community-maintained, rootless installer for the official ChatGPT Linux ARM64 application on Valve Steam Frame (SteamOS).**

[繁體中文安裝說明](#繁體中文安裝指引) · [English installation guide](#english-installation-guide)

> [!IMPORTANT]
> **Experimental / pre-release.** Tested on **one previously configured Steam Frame**, not on a factory-clean device. This project is **not affiliated with, endorsed by, or supported by OpenAI or Valve**. The scripts install the official application's package from an upstream server; the application's proprietary software is not included in this repository.
>
> The fixed signing-key fingerprint below was transcribed from an upstream installer shown on the test device. **Independent verification of that fingerprint against an authoritative upstream source is still pending.** Do not treat this as a completed security audit.

## 繁體中文安裝指引

### 1. 系統需求

- Valve Steam Frame，運行 SteamOS、**AArch64 / ARM64** 架構。
- 可用的終端機與網路連線；建議預留 **至少 2 GB** 儲存空間（下載約 500 MB 的套件，還需要解壓與暫存空間）。
- 系統必須提供 `bash`、`git`、`curl`、`gpg`、`gpgv`、`awk`、`bsdtar`、`mktemp`、`realpath`。
- **不需要 sudo、解除 SteamOS 唯讀保護，或執行 pacman 系統升級。**

> 目前只驗證過一台已有先前手動部署歷史的 Steam Frame；其他設備或 SteamOS 版本尚未完成測試。若系統缺少依賴工具，安裝器會顯示錯誤並停止，不會自行修改系統安裝依賴。

### 2. 安裝（複製以下三行）

在 Steam Frame 開啟終端機，依序執行：

```bash
cd ~
git clone https://github.com/TKYuto747/GPT-frame-native-installer.git
cd GPT-frame-native-installer
bash install.sh
```

- **請使用一般使用者執行，勿加 `sudo`。**
- 腳本會下載官方公鑰、比對預設的金鑰指紋、驗證套件及套件庫資料庫簽章，再將應用程式解包至使用者目錄。
- 預設使用 **ChatGPT 套件版本 `26.1123.92249`**，並非自動搜尋最新版；官方檔案路徑若變動，安裝可能失敗。
- 安裝完成會顯示 `Installed 26.1123.92249`。
- 若中途中斷，重新執行 `bash install.sh`；暫存檔案會清理，但尚未提供斷點續傳。

安裝路徑：

```text
~/.local/share/frame-native-installer/
├── 26.1123.92249/       # 應用程式套件
└── current -> ...        # 目前使用的版本
```

桌面捷徑：`~/.local/share/applications/frame-chatgpt.desktop`。它在應用程式選單中顯示為 **ChatGPT**。

### 3. 啟動

安裝成功後，可以直接在應用程式選單開啟 **ChatGPT**，或使用：

```bash
~/.local/share/frame-native-installer/current/usr/bin/chatgpt
```

若先前也曾手動安裝，請確認啟動的是上述路徑；舊的 `~/chatgpt` 不會被安裝器修改。

### 4. 更新與指定套件版本

先更新**安裝器原始碼**：

```bash
cd ~/GPT-frame-native-installer
git pull --ff-only
```

目前 **不會自動偵測 ChatGPT 最新版**。如已由可靠來源確認某個版本可用，可手動指定：

```bash
bash install.sh 26.1123.92249
```

也可以使用 `bash update.sh VERSION`；此腳本目前只是轉呼叫 `install.sh`，**不是自動更新服務**。已經安裝的相同版本不能直接重裝，腳本會回報 `Version already installed`；不要直接刪除版本目錄來規避檢查。

### 5. 回退

只有在成功安裝過**兩個不同版本**，且 `previous` 記錄存在時才能回退：

```bash
cd ~/GPT-frame-native-installer
bash rollback.sh
```

請先關閉 ChatGPT，再執行回退並重新啟動。**回退功能尚未完成實機驗證。**

### 6. 解除安裝

先關閉 ChatGPT，然後執行：

```bash
cd ~/GPT-frame-native-installer
bash uninstall.sh
```

輸入 `y` 確認後，工具會刪除其管理的所有版本與 `frame-chatgpt.desktop` 捷徑；**不會刪除**手動安裝的 `~/chatgpt`、登入設定或既有使用者資料，也不會還原先前由其他操作造成的系統金鑰庫／套件庫修改。

### 7. 常見問題

| 訊息或情況 | 處理方法 |
| --- | --- |
| `ARM64 required` | 目前只支援 AArch64；在終端機執行 `uname -m` 確認。 |
| `Missing ...` | 系統缺少必要工具；安裝器不會自動變更 SteamOS。 |
| `Key fingerprint mismatch` 或 `gpgv` 失敗 | **立即停止**；不要略過簽章驗證，可能是金鑰、官方套件或下載來源改變。 |
| HTTP / `curl` 下載錯誤 | 檢查網路、官方來源可用性，再重新執行。 |
| `Version already installed` | 該版本已存在；直接啟動，或先執行解除安裝流程。 |
| 找不到選單捷徑 | 嘗試重新登入桌面，或在 KDE 執行 `kbuildsycoca6` 後再查看。 |
| 執行後閃退 | 先從終端機啟動取得錯誤訊息，並透過 GitHub Issues 回報 SteamOS 版本與錯誤資訊；勿貼出帳號權杖。 |

### 8. 測試結果與限制

2026-12-03，一台已配置過的 Steam Frame 回報完成一鍵安裝、套件及資料庫簽章驗證、解除安裝、重新安裝、原生啟動、桌面選單開啟、登入、文字對話、語音，以及重新開機後啟動。這是**單台設備的使用者回報**，不是跨設備的全面相容性認證。

仍待驗證：全新出廠設備、不同 SteamOS 版本、版本更新與回退、獨立可信來源的金鑰指紋確認，以及完整安全審查。參見 [相容性紀錄](docs/COMPATIBILITY.md)。

[回報問題 / GitHub Issues](https://github.com/TKYuto747/GPT-frame-native-installer/issues)

---

## English installation guide

### Requirements

Valve Steam Frame running SteamOS on **AArch64 / ARM64**, a terminal, Internet access, and preferably **at least 2 GB of free space** for the approximately 500 MB download, extraction and temporary files. The system needs `bash`, `git`, `curl`, `gpg`, `gpgv`, `awk`, `bsdtar`, `mktemp` and `realpath`.

**Do not run with sudo.** Do not disable SteamOS read-only mode or perform a `pacman -Syu` system upgrade for this tool. Missing prerequisites cause the installer to stop; it does not install them automatically.

### Install

Open a terminal on Steam Frame and run:

```bash
cd ~
git clone https://github.com/TKYuto747/GPT-frame-native-installer.git
cd GPT-frame-native-installer
bash install.sh
```

The installer downloads an upstream signing key, checks its pinned fingerprint, verifies both package and repository database signatures, and extracts the package into `~/.local/share/frame-native-installer/`. No root permissions are required by the script. The default package version is **`26.1123.92249`**; this is **not** automatic latest-version discovery. The application launcher is installed at `~/.local/share/applications/frame-chatgpt.desktop` and appears as **ChatGPT**.

### Launch

Choose **ChatGPT** in the app menu, or run:

```bash
~/.local/share/frame-native-installer/current/usr/bin/chatgpt
```

Pre-existing manual installations such as `~/chatgpt` are not modified.

### Update installer / choose a package version

Update the installer source:

```bash
cd ~/GPT-frame-native-installer
git pull --ff-only
```

If you have independently confirmed an upstream package version, use `bash install.sh VERSION` or `bash update.sh VERSION`. **`update.sh` currently forwards to `install.sh`; it does not discover new versions.** Reinstalling an already-installed version is intentionally blocked.

### Roll back

After installing **two different versions**, close the app and run `bash rollback.sh` from the repository directory. A previous version must exist. **Rollback is implemented but has not yet been hardware-tested.**

### Uninstall

Close ChatGPT and run:

```bash
cd ~/GPT-frame-native-installer
bash uninstall.sh
```

Type `y` to remove installer-managed application versions and the desktop entry. It does **not** remove account/profile data, prior manual installations, or system settings altered during earlier manual experiments.

### Troubleshooting & security notes

- `ARM64 required`: verify `uname -m` reports `aarch64`.
- `Missing ...`: prerequisite absent; the installer does not modify system packages.
- Fingerprint mismatch or `gpgv` error: **stop; never bypass verification**.
- Download errors: verify network access and availability of the upstream server, then retry.
- `Version already installed`: use the existing version instead of attempting an overwrite.
- Desktop entry not visible: try `kbuildsycoca6` or log out/in to refresh KDE.
- Launch problems: start in a terminal, collect the error, and open a [GitHub issue](https://github.com/TKYuto747/GPT-frame-native-installer/issues). Never share login tokens.

### Compatibility status

On **December 3, 2026**, the tester reported successful installation, uninstall/reinstall, desktop launch, login, text chat, voice chat and post-reboot launch on **one previously configured Steam Frame**. Factory-clean devices, broader SteamOS compatibility, update/rollback behavior, independent signing-key provenance and a full security audit have **not** been verified. See [compatibility notes](docs/COMPATIBILITY.md).

## License and attribution

The **installer scripts and project documentation** are licensed under the [MIT License](LICENSE). **The ChatGPT application itself is proprietary and is not distributed in this repository.** This is an independent community project, not an OpenAI or Valve product.
