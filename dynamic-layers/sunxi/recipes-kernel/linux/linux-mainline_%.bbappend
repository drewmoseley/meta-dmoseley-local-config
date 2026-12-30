# meta-sunxi's mainline defconfig has none of what the image's services need: zram-swap,
# nfs-server (proc-fs-nfsd.mount) and docker (netfilter NAT for its bridge) all failed at boot.
FILESEXTRAPATHS:prepend := "${THISDIR}/files:${DMOSELEY_FILES_DIR}:"

SRC_URI:append:orange-pi-zero = " \
    file://zram.cfg \
    file://nfsd.cfg \
    file://docker.cfg \
    file://usb-gadget.cfg \
    file://0001-orange-pi-zero-free-the-otg-phy-for-gadget-mode.patch \
"
