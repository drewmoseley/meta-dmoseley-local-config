# Milk-V Duo (meta-riscv mainline kernel): enable zram so the zram-swap service works.
FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
SRC_URI:append = " file://zram.cfg"
