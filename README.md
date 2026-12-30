# TuffOS

Linux distribution based on Arch Linux / CachyOS with a graphical installer.

## Project structure

- `iso/profile/` — Archiso profile (airootfs, package lists, bootloaders, pacman.conf)
- `packages/` — custom `calamares` package and local `tuffos-local` repository
- `branding/` — installer and system branding
- `build.sh` — ISO build script

## Technologies

- Archiso (mkarchiso) — Live-ISO build
- Calamares 3.4.2-2 — graphical installer
- KDE Plasma — Live session desktop environment
- systemd, SDDM, NetworkManager
- pacman, CachyOS repositories (v3 architecture)

## Build dependencies

- `archiso` (provides `mkarchiso`)
- `pacman`
- Root privileges to run `mkarchiso` (uses chroot)

## Building ISO

```bash
./build.sh
```

The script:
1. Determines the project root from its own location
2. Substitutes the `packages/repo` path into a temporary `pacman.conf` (placeholder `@TUFFOS_REPO_DIR@` in `iso/profile/pacman.conf`)
3. Runs `mkarchiso -w <work> -o <out> -C <pacman.conf> iso/profile`

Working and output directories are configured via environment variables `TUFFOS_WORK_DIR` and `TUFFOS_OUT_DIR` (defaults `./work` and `./out`).

## QEMU (UEFI) verification

Verified manually by the user: `build.sh` builds the ISO, installation in QEMU with UEFI succeeds, `liveuser` is removed, `sudo` and `pacman` work.

## Structure

```
iso/profile/
  pacman.conf         — package configuration for build (with repository placeholder)
  profiledef.sh       — Archiso profile parameters
  packages.x86_64     — Live-ISO package list
  airootfs/           — Live session filesystem
  syslinux/           — BIOS bootloader
  efiboot/            — UEFI bootloader (systemd-boot)
```

## Post-installation features

- **CachyOS Hardware Detection (`chwd`)** — the package is installed into the target system during Calamares installation. Hardware detection and driver installation are performed manually by the user with the command:

  ```bash
  tuffos-hardware
  ```

  or via the menu item "Hardware Driver Configuration" in KDE (Category: System / System Settings / Hardware Configuration). The script requires administrator privileges (elevation via polkit/pkexec with a separate policy `io.tuffos.hardware`, administrator authentication required), logs to `/var/log/tuffos/chwd.log`, and returns the real exit code of `chwd`.

- Automatic `chwd -a` startup during Calamares installation is **disabled** (safe solution: no risk of installation interruption due to DKMS build failure, no internet, or Nouveau conflict).

- Secure Boot and NVIDIA kernel module signing require separate configuration (sbctl / MOK) — `chwd` does not handle this.

## Limitations

- The local `tuffos-local` repository in `pacman.conf` uses placeholder `@TUFFOS_REPO_DIR@`, which `build.sh` substitutes before running `mkarchiso`.
- Building and running `mkarchiso` is performed only manually by the user (see CLAUDE.md).

## License and Copyright

Copyright (C) 2026 shyboy

TuffOS is free software: you can redistribute it and/or modify it
under the terms of the GNU General Public License as published by
the Free Software Foundation, either version 3 of the License, or
(at your option) any later version.

See the [LICENSE](LICENSE) file for the full license text.

Project repository: https://github.com/shyboychik/TuffOS
