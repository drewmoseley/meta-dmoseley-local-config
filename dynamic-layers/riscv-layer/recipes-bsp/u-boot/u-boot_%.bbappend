# Milk-V Duo: the vendor U-Boot loads uImage.fit at 0x81400000, which overlaps the
# area the kernel decompresses into (0x80200000+) and corrupts the FIT.
# Load it at 0x82000000 instead.  Edit the unpacked env files in place so we do
# not carry copies of meta-riscv's files.  (do_patch is a Python task, so use do_configure.)
do_configure:prepend:milkv-duo() {
    sed -i 's/^loadaddr=.*/loadaddr=0x82000000/' \
        ${UNPACKDIR}/uEnv-milkv-duo.txt ${UNPACKDIR}/uboot-milkv-duo.env
}
