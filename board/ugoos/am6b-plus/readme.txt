Ugoos AM6B+ (Amlogic S922X-J / G12B)
====================================

Minimal mainline Linux v7.2.11+ Buildroot appliance image for the Ugoos AM6B+,
featuring Panfrost Mali-G52, patched FFmpeg 9.1 V4L2-M2M DRM_PRIME + Amlogic
AM21C10/AM21C zero-copy decode (zero userspace Dolby Vision code), stock mpv,
PipeWire/WirePlumber with the UGOOS-AM6B-PLUS ALSA UCM2 profile, HDMI-CEC, and
non-destructive USB/microSD boot via stock eMMC U-Boot (/cfgload).

How to Build
------------

    make ugoos_am6b_plus_defconfig
    make

The flashable MBR image is generated at:

    output/images/sdcard.img

Flashing & Headless SSH First Boot
----------------------------------

No SSH keys are baked into this image.

1. Write output/images/sdcard.img to a USB stick or microSD card.
2. Mount the FAT32 BOOT partition and copy your SSH public key(s) into
   authorized_keys at the root of the BOOT partition.
3. Boot the Ugoos AM6B+ from USB/microSD. Stock eMMC U-Boot executes /cfgload
   without modifying eMMC, and am6b-boot-ssh-key.service imports
   /boot/authorized_keys into /root/.ssh/authorized_keys before sshd starts.

Optional proprietary firmware blobs (such as meson/vdec/g12a_hevc_mmu.bin or
brcm/brcmfmac43752-sdio.*) are NOT bundled in public images; copy them into
/lib/firmware on the BR_ROOT partition as needed.
