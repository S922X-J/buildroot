#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-2.0-only
#
# Post-build hook for Ugoos AM6B+ Buildroot target.
# Ensures FAT32 /boot mount entry and headless SSH + /boot/authorized_keys
# first-boot pickup are cleanly configured (zero baked SSH keys).

set -euo pipefail

TARGET_DIR="$1"

mkdir -p "${TARGET_DIR}/boot"
if [ -f "${TARGET_DIR}/etc/fstab" ]; then
    if ! grep -qE '^LABEL=BOOT[[:space:]]+/boot[[:space:]]' "${TARGET_DIR}/etc/fstab"; then
        printf 'LABEL=BOOT\t/boot\tvfat\tdefaults,nofail\t0\t2\n' >> "${TARGET_DIR}/etc/fstab"
    fi
fi

if [ -f "${TARGET_DIR}/usr/local/sbin/am6b-import-boot-ssh-keys.sh" ]; then
    chmod 0755 "${TARGET_DIR}/usr/local/sbin/am6b-import-boot-ssh-keys.sh"
fi

# Enable /boot/authorized_keys importer and OpenSSH under systemd.
WANTS_DIR="${TARGET_DIR}/etc/systemd/system/multi-user.target.wants"
mkdir -p "${WANTS_DIR}"
if [ -f "${TARGET_DIR}/etc/systemd/system/am6b-boot-ssh-key.service" ]; then
    ln -sf /etc/systemd/system/am6b-boot-ssh-key.service \
        "${WANTS_DIR}/am6b-boot-ssh-key.service"
fi
if [ -f "${TARGET_DIR}/usr/lib/systemd/system/sshd.service" ]; then
    ln -sf /usr/lib/systemd/system/sshd.service "${WANTS_DIR}/sshd.service"
fi
