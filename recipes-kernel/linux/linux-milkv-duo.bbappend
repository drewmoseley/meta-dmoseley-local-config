# Milk-V Duo (meta-riscv mainline kernel).
FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

# 6.17 has no USB controller or PHY node for the CV1800B; 6.19 does. Use 6.19.y.
LINUX_VERSION = "6.19.14"
BRANCH = "linux-6.19.y"
SRCREV = "v6.19.14"

# meta-riscv's OpenSBI memory patch does not apply to 6.19; ours does the same there.
SRC_URI:remove = "file://dts-exclude-memory-occupied-by-opensbi.patch"
SRC_URI:append = " \
    file://0001-dts-milkv-duo-exclude-opensbi-memory.patch \
    file://0002-dts-milkv-duo-usb-peripheral.patch \
    file://0003-phy-cv1800-usb2-default-to-device-mode.patch \
    file://0004-dts-milkv-duo-enable-ethernet.patch \
    file://0005-riscv-sparsemem-32-bit-physmem-for-milkv-duo.patch \
    file://zram.cfg \
    file://usb-gadget.cfg \
"
