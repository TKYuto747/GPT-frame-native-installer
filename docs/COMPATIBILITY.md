# Validation matrix

Reported on one Steam Frame: ARM64 package extraction, application launch, desktop shortcut.
Not yet validated: clean-device installation, independent key authentication, login, voice, reboot, updates, rollback and uninstall.
Do not run pacman -Syu or disable SteamOS read-only protection for this installer.
The earlier manual installation may have left system repository and keyring changes; this tool does not remove them.

## 2026-12-03 automated hardware test

PASS (one previously configured Steam Frame): zero-argument install as normal user, isolated GPG keyring, package and database signature verification, deployment, and application launch (tester reported success). Package version 26.1123.92249. Clean factory device, login, voice, reboot, desktop-menu launch, update, rollback and uninstall remain unverified. Independent upstream signing-pin authentication remains pending.
