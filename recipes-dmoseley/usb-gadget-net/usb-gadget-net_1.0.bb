SUMMARY = "USB serial (gser) and ethernet (ECM) gadget with a DHCP server and login prompt, for boards with no other network"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

SRC_URI = " \
    file://usb-gadget-net.sh \
    file://usb-gadget-net.service \
    file://00-usb-gadget.network \
    file://timesyncd-usb.conf \
"

S = "${UNPACKDIR}"

# gser needs a host-side udev rule (71-milkv-duo-serial.rules, keyed on the manufacturer string);
# acm is claimed by the standard cdc_acm driver. The Duo keeps its tested gser setup.
USB_GADGET_SERIAL ?= "acm"
USB_GADGET_SERIAL:milkv-duo = "gser"
USB_GADGET_MANUFACTURER ?= "dmoseley"
USB_GADGET_MANUFACTURER:milkv-duo = "Milk-V"
PACKAGE_ARCH = "${MACHINE_ARCH}"

inherit systemd

SYSTEMD_SERVICE:${PN} = "usb-gadget-net.service"


do_install() {
    install -d ${D}${libexecdir}
    install -m 0755 ${UNPACKDIR}/usb-gadget-net.sh ${D}${libexecdir}/usb-gadget-net
    sed -i -e "s/@SERIAL@/${USB_GADGET_SERIAL}/g" -e "s/@MANUFACTURER@/${USB_GADGET_MANUFACTURER}/g" ${D}${libexecdir}/usb-gadget-net
    install -d ${D}${systemd_system_unitdir}
    install -m 0644 ${UNPACKDIR}/usb-gadget-net.service ${D}${systemd_system_unitdir}
    install -d ${D}${sysconfdir}/systemd/network
    install -m 0644 ${UNPACKDIR}/00-usb-gadget.network ${D}${sysconfdir}/systemd/network

    # No RTC: sync over the gadget link once the host forwards for us.
    install -d ${D}${sysconfdir}/systemd/timesyncd.conf.d
    install -m 0644 ${UNPACKDIR}/timesyncd-usb.conf ${D}${sysconfdir}/systemd/timesyncd.conf.d

    # Login prompt on the USB serial port.
    install -d ${D}${sysconfdir}/systemd/system/getty.target.wants
    ln -sf ${systemd_system_unitdir}/serial-getty@.service \
        ${D}${sysconfdir}/systemd/system/getty.target.wants/serial-getty@ttyGS0.service
}

RDEPENDS:${PN} = "systemd"
COMPATIBLE_MACHINE = "(milkv-duo|pocketbeagle2|beaglebone|raspberrypi0|raspberrypi0-wifi|raspberrypi0-2w-64|orange-pi-zero)"
