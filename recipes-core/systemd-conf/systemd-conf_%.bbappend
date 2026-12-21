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

    if ${@bb.utils.contains('DMOSELEY_FEATURES','dmoseley-persistent-logs','true','false',d)}; then
        #
        # Setup persistent systemd journaling.
        #
        for conffile in ${D}${systemd_unitdir}/journald.conf.d/00-${PN}.conf; do
            sed -i -e 's/.*ForwardToSyslog.*/ForwardToSyslog=no/' \
                   -e 's/.*RuntimeMaxUse.*/RuntimeMaxUse=64M/' $conffile
            echo "SystemMaxUse=64M" >> $conffile
            echo "Storage=persistent" >> $conffile
            echo "Compress=yes" >> $conffile
        done
    fi
}
