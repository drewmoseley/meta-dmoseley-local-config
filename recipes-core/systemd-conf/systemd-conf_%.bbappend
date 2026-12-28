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
    ${@bb.utils.contains('DMOSELEY_FEATURES','dmoseley-networkd','${sysconfdir}/systemd/system/systemd-networkd-wait-online.service.d/any.conf', '', d)} \
"


do_install:append:dmoseley-setup () {
    if ${@bb.utils.contains('DMOSELEY_FEATURES','dmoseley-networkd','true','false',d)}; then
        install -d ${D}${sysconfdir}/systemd/network
        install -m 0644 ${UNPACKDIR}/eth.network ${D}${sysconfdir}/systemd/network
        install -m 0644 ${UNPACKDIR}/en.network ${D}${sysconfdir}/systemd/network
        install -m 0644 ${UNPACKDIR}/wl.network ${D}${sysconfdir}/systemd/network

        # Online as soon as any link is: boards carry optional links (a wifi dongle without
        # credentials, the kernel dummy0) that never configure, and waiting for all of them
        # costs the full 120 s timeout and a failed unit.
        install -d ${D}${sysconfdir}/systemd/system/systemd-networkd-wait-online.service.d
        printf '[Service]\nExecStart=\nExecStart=/usr/lib/systemd/systemd-networkd-wait-online --any\n' > ${D}${sysconfdir}/systemd/system/systemd-networkd-wait-online.service.d/any.conf
    fi
}

# Milk-V Duo: fixed Ethernet MAC (the on-chip MAC has none).
SRC_URI:append:milkv-duo = " file://10-duo-eth.link"
FILES:${PN}:append:milkv-duo = " ${sysconfdir}/systemd/network/10-duo-eth.link"
do_install:append:milkv-duo () {
    install -d ${D}${sysconfdir}/systemd/network
    install -m 0644 ${UNPACKDIR}/10-duo-eth.link ${D}${sysconfdir}/systemd/network
}
