SUMMARY = "USB ethernet gadget (ECM) with a DHCP server, for boards with no other network"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

SRC_URI = " \
    file://usb-gadget-net.sh \
    file://usb-gadget-net.service \
    file://00-usb-gadget.network \
    file://timesyncd-usb.conf \
"

S = "${UNPACKDIR}"

inherit systemd

SYSTEMD_SERVICE:${PN} = "usb-gadget-net.service"


do_install() {
    install -d ${D}${libexecdir}
    install -m 0755 ${UNPACKDIR}/usb-gadget-net.sh ${D}${libexecdir}/usb-gadget-net
    install -d ${D}${systemd_system_unitdir}
    install -m 0644 ${UNPACKDIR}/usb-gadget-net.service ${D}${systemd_system_unitdir}
    install -d ${D}${sysconfdir}/systemd/network
    install -m 0644 ${UNPACKDIR}/00-usb-gadget.network ${D}${sysconfdir}/systemd/network

    # No RTC: sync over the gadget link once the host forwards for us.
    install -d ${D}${sysconfdir}/systemd/timesyncd.conf.d
    install -m 0644 ${UNPACKDIR}/timesyncd-usb.conf ${D}${sysconfdir}/systemd/timesyncd.conf.d
}

RDEPENDS:${PN} = "systemd"
COMPATIBLE_MACHINE = "milkv-duo"
