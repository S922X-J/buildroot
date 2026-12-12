# Ugoos AM6B+ stock eMMC U-Boot 2015.01 non-persistent USB/SD boot script.
# Loads mainline ARM64 Image and DTB safely above secmon/ramoops without
# writing mainline U-Boot over MBR or mutating eMMC U-Boot environment.

setenv kaddr 0x08080000
setenv fdtaddr 0x10000000
setenv bootargs "root=LABEL=BR_ROOT rootwait rw console=ttyAML0,115200n8 console=tty0 net.ifnames=0 pstore.backend=ramoops"

setenv boot_br 'if fatload ${devtype} ${devnum} ${kaddr} Image; then if fatload ${devtype} ${devnum} ${fdtaddr} meson-g12b-ugoos-am6b-plus.dtb; then fdt addr ${fdtaddr}; booti ${kaddr} - ${fdtaddr}; fi; fi'

setenv devtype mmc
setenv devnum 0
run boot_br

setenv devtype usb
for devnum in 0 1 2 3; do run boot_br; done
