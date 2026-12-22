FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI += " \
    file://daemon.json \
    "

do_install:append() {
    install -m 0744 -d ${D}${sysconfdir}/docker
    install -m 0644 ${UNPACKDIR}/daemon.json ${D}${sysconfdir}/docker
    sed -i -e "s/@DMOSELEY_LAB_SERVER@/${DMOSELEY_LAB_SERVER}/g" ${D}${sysconfdir}/docker/daemon.json
}
