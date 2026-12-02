# Milk-V Duo (CV1800B, 64 MB RAM): shrink the mainline kernel so systemd fits.
#
# meta-riscv's linux-mainline-common.inc sets KBUILD_DEFCONFIG, so kernel-yocto
# drops the recipe's milkv-duo_defconfig and builds the generic RISC-V defconfig,
# which is far too big for 64 MB.  Drop the unused defconfig and ship the same
# options as a .cfg fragment, plus trims (SMP, SELinux, DRM, PCI, ...).
FILESEXTRAPATHS:prepend:milkv-duo := "${THISDIR}/files:"

SRC_URI:remove:milkv-duo = "file://milkv-duo_defconfig"
SRC_URI:append:milkv-duo = " file://milkv-duo.cfg"
