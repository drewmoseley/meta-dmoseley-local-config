# Ensure that wifi is set to auto
#

do_install:append () {
	echo 'auto ${WIFI_IFACE}' >> ${D}${sysconfdir}/network/interfaces
}
