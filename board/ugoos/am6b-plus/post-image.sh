#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-2.0-only
#
# Post-image hook for Ugoos AM6B+ Buildroot target.
# Compiles board/ugoos/am6b-plus/cfgload.cmd into a U-Boot 2015.01 legacy
# script image and builds an MBR FAT32 (/boot) + ext4 (BR_ROOT) sdcard.img
# that boots via stock eMMC U-Boot without touching eMMC.

set -euo pipefail

BOARD_DIR=$(dirname -- "$0")

"${HOST_DIR}/bin/mkimage" \
    -A arm64 -O linux -T script -C none \
    -n "Ugoos AM6B+ Buildroot cfgload" \
    -d "${BOARD_DIR}/cfgload.cmd" \
    "${BINARIES_DIR}/cfgload"

exec support/scripts/genimage.sh -c "${BOARD_DIR}/genimage.cfg"
