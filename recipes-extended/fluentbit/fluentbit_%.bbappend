FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

FLEET_SERVER_URI ?= "vhost.lab.moseleynet.net"

SRC_URI += " \
    file://input_cpu.conf \
    file://input_disk.conf \
    file://input_klogs.conf \
    file://input_mem.conf \
    file://input_net.conf \
    file://input_osinfo.conf \
    file://input_thermal.conf \
    file://output_logstash.conf \
"

do_install:append() {
    install -d ${D}${sysconfdir}/fluent-bit
    install -m 0644 ${UNPACKDIR}/*.conf ${D}${sysconfdir}/fluent-bit
    sed -i -e 's/@FLEET_SERVER_URI@/${FLEET_SERVER_URI}/g' ${D}${sysconfdir}/fluent-bit/*.conf
    echo '' >> ${D}${sysconfdir}/fluent-bit/fluent-bit.conf
    echo '@INCLUDE input_*.conf' >> ${D}${sysconfdir}/fluent-bit/fluent-bit.conf
    echo '@INCLUDE output_*.conf' >> ${D}${sysconfdir}/fluent-bit/fluent-bit.conf
}

SYSTEMD_AUTO_ENABLE = "enable"
