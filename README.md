# UbuntuLinuxSetup

POSIX-compliant, idempotent setup and configuration scripts for Ubuntu 26.04 (`resolute`).

## Design Principles

- **POSIX shell (`#!/bin/sh`) with `set -eu`:** Portable scripts that fail fast on unset variables and non-zero exit codes.
- **Minimal footprint:** Uses `apt-get` with `--no-install-recommends` / `APT::Install-Recommends "false"` and avoids unnecessary packages or services.
- **Idempotency:** Safe to re-run without duplicating entries or breaking existing configuration files.

## Scripts

### System Configuration (`CFG001`–`CFG007`)

- `CFG001_grub.sh`: Configures and optimizes GRUB settings.
- `CFG002_fstab.sh`: Idempotently sets `noatime` mount options for `/` and `/home` in `/etc/fstab` and remounts active filesystems.
- `CFG003_hwtuning.sh`: Enables `fstrim.timer` and configures `sysctl` parameters (such as `vm.swappiness = 10` in `/etc/sysctl.d/99-custom.conf`).
- `CFG004_hwacceleration.sh`: Configures hardware acceleration tooling and environment settings.
- `CFG005_services.sh`: Manages systemd services/units (e.g., disabling/masking unused services like CUPS).
- `CFG006_apt.sh`: Configures APT settings (`/etc/apt/apt.conf.d/99custom`), modernizes legacy sources where present, and verifies package state.
- `CFG007_icons.sh`: Configures and refreshes icon themes and caches.

### Installation Modules (`INS001`–`INS008`)

- `INS001_tuxedo.sh`: Configures TUXEDO-specific packages and repositories.
- `INS002_googlechrome.sh`: Configures Google Chrome repository and installs Google Chrome.
- `INS003_devtools.sh`: Installs development tools.
- `INS004_vscode.sh`: Installs and configures Visual Studio Code.
- `INS005_systools.sh`: Installs system utilities.
- `INS006_officemedia.sh`: Installs office and media applications.
- `INS007_codecs.sh`: Installs multimedia codecs.
- `INS008_compression.sh`: Installs archive and compression utilities.
