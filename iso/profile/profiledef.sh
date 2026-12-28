#!/usr/bin/env bash
# shellcheck disable=SC2034

iso_name="tuffos"
iso_label="TUFFOS_$(date --date="@${SOURCE_DATE_EPOCH:-$(date +%s)}" +%Y%m)"
iso_publisher="TuffOS"
iso_application="TuffOS Live Environment"
iso_version="1.0.0"
install_dir="tuffos"
bootmodes=('bios.syslinux'
           'uefi.systemd-boot')
pacman_conf="pacman.conf"
airootfs_image_type="squashfs"
airootfs_image_tool_options=('-comp' 'xz' '-Xbcj' 'x86,arm64' '-b' '1M' '-Xdict-size' '1M')
bootstrap_tarball_compression=('zstd' '-c' '-T0' '--auto-threads=logical' '--long' '-19')
file_permissions=(
  ["/usr/local/bin/tuffos-installer-session"]="0:0:755"
  ["/usr/bin/tuffos-prepare-install-dns"]="0:0:755"
  ["/usr/bin/tuffos-cachyos-bootstrap"]="0:0:755"
  ["/usr/local/bin/tuffos-wallpaper"]="0:0:755"
  ["/etc/shadow"]="0:0:400"
  ["/etc/sudoers.d/10-liveuser"]="0:0:440"
)
