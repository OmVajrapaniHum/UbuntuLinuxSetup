# UbuntuLinuxSetup

POSIX-compliant, idempotent setup and configuration scripts for Ubuntu 26.04 (`resolute`), focused on minimal dependencies and reproducible system state.

## Design Principles

- **POSIX shell (`#!/bin/sh`) with `set -eu`:** Portable scripts that fail fast on unset variables or command errors.
- **Minimal footprint:** Uses `apt-get` with `--no-install-recommends` and avoids unnecessary background bloat.
- **Idempotency:** Safe to re-run without duplicating entries or breaking existing configuration files.

## Scripts

### Fixes & System Tuning

- `FIX001_apt.sh`: Modernizes APT sources to DEB822 (`.sources`), configures `/etc/apt/apt.conf.d/99custom` (`APT::Install-Recommends "false"`, `APT::Install-Suggests "false"`, `DPkg::Lock::Timeout "60"`), and verifies package state.
- `FIX002_icons.sh`: Repairs and refreshes icon themes and icon caches.
- `FIX003_hwacceleration.sh`: Installs VA-API drivers and tooling (`vainfo`, `intel-media-va-driver-non-free`, `mesa-va-drivers`, `libva-drm2`, `libva-x11-2`) and idempotently sets environment variables in `/etc/environment`.

### Installation Modules

- `INS001_tuxedo.sh`: Configures TUXEDO-specific packages and repositories.
- `INS002_googlechrome.sh`: Configures Google Chrome's repository and installs the browser.
- `INS003_devtools.sh`: Installs developer tools and build/language utilities.
- `INS004_vscode.sh`: Configures Visual Studio Code and related tooling.
- `INS005_systools.sh`: Installs core system and CLI utilities.
- `INS006_officemedia.sh`: Installs office and media applications.
- `INS007_codecs.sh`: Installs multimedia codecs (e.g., FFmpeg / GStreamer packages).
- `INS008_compression.sh`: Installs archive and compression utilities.

## Usage

Run scripts individually from the repository root after reviewing them:

```sh
./FIX001_apt.sh
./FIX002_icons.sh
./FIX003_hwacceleration.sh
