SUMMARY = "The dmoseley user and its ssh authorized_keys"
DESCRIPTION = "Creates the dmoseley user (uid 1000) and installs the authorized_keys file from this layer.  Host dotfiles are in dmoseley-homefiles."
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

inherit useradd

# Nothing to unpack as source; the only SRC_URI file is installed directly.
S = "${UNPACKDIR}"

USERADD_PACKAGES = "${PN}"
USERADD_PARAM:${PN} = "-u 1000 -g 1000 -m -d /home/dmoseley dmoseley"
GROUPADD_PARAM:${PN} = "-g 1000 dmoseley"

SRC_URI = " \
    file://authorized_keys \
    "

do_install() {
	install -d -m 700 ${D}/home/dmoseley/.ssh
	install -m 600 ${UNPACKDIR}/authorized_keys ${D}/home/dmoseley/.ssh/authorized_keys
	chown -R 1000:1000 ${D}/home/dmoseley
}

FILES:${PN} = "/home/dmoseley"
