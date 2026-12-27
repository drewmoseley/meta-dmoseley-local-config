FILESEXTRAPATHS:prepend:dmoseley-setup := "${THISDIR}/files:"

inherit systemd

SRC_URI:append:dmoseley-setup = " \
    ${@bb.utils.contains('DMOSELEY_FEATURES','dmoseley-networkd','file://eth.network', '', d)} \
    ${@bb.utils.contains('DMOSELEY_FEATURES','dmoseley-networkd','file://en.network', '', d)} \
    ${@bb.utils.contains('DMOSELEY_FEATURES','dmoseley-networkd','file://wl.network', '', d)} \
"

FILES:${PN}:append:dmoseley-setup = " \
    ${@bb.utils.contains('DMOSELEY_FEATURES','dmoseley-networkd','${sysconfdir}/systemd/network/eth.network', '', d)} \
    ${@bb.utils.contains('DMOSELEY_FEATURES','dmoseley-networkd','${sysconfdir}/systemd/network/en.network', '', d)} \
    ${@bb.utils.contains('DMOSELEY_FEATURES','dmoseley-networkd','${sysconfdir}/systemd/network/wl.network', '', d)} \
"


do_install:append:dmoseley-setup () {
    if ${@bb.utils.contains('DMOSELEY_FEATURES','dmoseley-networkd','true','false',d)}; then
        install -d ${D}${sysconfdir}/systemd/network
        install -m 0644 ${UNPACKDIR}/eth.network ${D}${sysconfdir}/systemd/network
        install -m 0644 ${UNPACKDIR}/en.network ${D}${sysconfdir}/systemd/network
        install -m 0644 ${UNPACKDIR}/wl.network ${D}${sysconfdir}/systemd/network
    fi
}

# Milk-V Duo: fixed Ethernet MAC (the on-chip MAC has none).
SRC_URI:append:milkv-duo = " file://10-duo-eth.link"
FILES:${PN}:append:milkv-duo = " ${sysconfdir}/systemd/network/10-duo-eth.link"
do_install:append:milkv-duo () {
    install -d ${D}${sysconfdir}/systemd/network
    install -m 0644 ${UNPACKDIR}/10-duo-eth.link ${D}${sysconfdir}/systemd/network
}
