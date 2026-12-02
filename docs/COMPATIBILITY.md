# Validation matrix

Reported on one Steam Frame: ARM64 package extraction, application launch, desktop shortcut.
Not yet validated: clean-device installation, independent key authentication, login, voice, reboot, updates, rollback and uninstall.
Do not run pacman -Syu or disable SteamOS read-only protection for this installer.
The earlier manual installation may have left system repository and keyring changes; this tool does not remove them.

## 2026-12-03 automated hardware test

PASS (one previously configured Steam Frame): zero-argument install as normal user, isolated GPG keyring, package and database signature verification, deployment, and application launch (tester reported success). Package version 26.1123.92249. Clean factory device, login, voice, reboot, desktop-menu launch, update, rollback and uninstall remain unverified. Independent upstream signing-pin authentication remains pending.

## TEST 002 — 2026-12-03

Tester-reported results on the same previously configured Steam Frame:

- PASS: uninstall.
- PASS: installer-managed deployment directory removed.
- PASS: SteamOS read-only protection enabled.
- PASS: package redownload and signature verification.
- PASS: reinstall.
- PASS: native application relaunch.

This supersedes the earlier unverified uninstall status. Application-level reinstall is validated on one device; factory-clean device compatibility, reboot, login, voice, update, rollback and independent signing-pin authentication remain pending.

## TEST 003 — 2026-12-03

Tester reported all normal after the requested reboot, application-menu launch, login and conversation checks. This is a general tester report, not independently instrumented verification. Voice, update, rollback, factory-clean device compatibility and independent signing-pin authentication remain pending.
