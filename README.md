# UbuntuLinuxSetup

POSIX-compliant, idempotent setup and configuration scripts for Ubuntu 26.04 (`resolute`).

## Design Principles

- **POSIX shell (`#!/bin/sh`) with `set -eu`:** Portable scripts that fail fast on unset variables and non-zero exit codes.
- **Minimal footprint:** Uses `apt-get` with `--no-install-recommends` / `APT::Install-Recommends "false"` and avoids unnecessary background services and visual bloat.
- **Idempotency:** Safe to re-run without duplicating entries or breaking existing configuration files.

## Scripts

### System & Desktop Configuration (`CFG000`–`CFG009`)

- `CFG000_boot.sh`: Configures boot parameters and disables unnecessary startup overhead.
- `CFG001_grub.sh`: Configures and optimizes GRUB settings.
- `CFG002_fstab.sh`: Idempotently sets `noatime` mount options for `/` and `/home` in `/etc/fstab` and remounts active filesystems.
- `CFG003_hwtuning.sh`: Enables `fstrim.timer` and configures `sysctl` parameters (such as `vm.swappiness` in `/etc/sysctl.d`).
- `CFG004_hwacceleration.sh`: Configures hardware acceleration tooling and environment settings.
- `CFG005_services.sh`: Manages systemd services/units (e.g., disabling/masking unused services).
- `CFG006_apt.sh`: Configures APT settings (`/etc/apt/apt.conf.d/99custom`) and modernizes sources where present.
- `CFG007_icons.sh`: Configures and refreshes icon themes and icon caches.
- `CFG008_gdm.sh`: Configures GDM (`/etc/gdm3/custom.conf`) and `dconf` settings for the `gdm` profile.
- `CFG009_gnome.sh`: Configures GNOME desktop behavior (e.g., animations, hot corners, privacy, background) and terminal settings.

### Installation Scripts (`INS001`–`INS008`)

- `INS001_tuxedo.sh`: Installs/configures TUXEDO support packages and utilities.
- `INS002_googlechrome.sh`: Installs Google Chrome.
- `INS003_devtools.sh`: Installs developer tools and build/language dependencies.
- `INS004_vscode.sh`: Installs Visual Studio Code.
- `INS005_systools.sh`: Installs system and diagnostic utilities.
- `INS006_officemedia.sh`: Installs office and media applications.
- `INS007_codecs.sh`: Installs multimedia codecs.
- `INS008_compression.sh`: Installs archive and compression utilities.
