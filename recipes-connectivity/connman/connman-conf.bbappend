FILESEXTRAPATHS:prepend := "${THISDIR}/files:${HOME}/SyncThing/local:"

SRC_URI:append = " file://settings file://main-ethernet-first.conf "
SRC_URI:append = " file://caribbean-Lab.config "
FILES:${PN}:append = " /var/lib/connman/settings "
FILES:${PN}:append = " /var/lib/connman/caribbean-Lab.config "

do_install:append() {
	install -d -m 0755 ${D}${sysconfdir}/connman
	install -m 0644 ${UNPACKDIR}/main-ethernet-first.conf ${D}${sysconfdir}/connman/main.conf
	install -d -m 0755 ${D}/var/lib/connman
	install -m 0600 ${S}/settings ${S}/*.config ${D}/var/lib/connman/
}
