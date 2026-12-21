FILESEXTRAPATHS:prepend:dmoseley-networkmanager := "${THISDIR}/files:${HOME}/SyncThing/local/:"

SRC_URI:append:dmoseley-labnetworks:dmoseley-networkmanager = " \
    file://caribbean-Lab.nmconnection \
"

SYSTEMD_AUTO_ENABLE:dmoseley-networkmanager = "enable"

PACKAGECONFIG:remove:dmoseley-networkmanager = "dhclient"
EXTRA_OECONF:append:dmoseley-networkmanager = " \
	--with-config-dhcp-default=internal \
	--with-dhclient=no \
	"

FILES:${PN}:append:dmoseley-networkmanager = " \
    ${@bb.utils.contains('PACKAGECONFIG', 'dhclient', '${sysconfdir}/resolv.conf', '', d)} \
"

PACKAGECONFIG:remove:dmoseley-networkmanager = "dnsmasq"

do_install:append:dmoseley-networkmanager() {
    if ${@bb.utils.contains('PACKAGECONFIG', 'dhclient', 'true', 'false', d)}; then
        ln -s ../run/NetworkManager/resolv.conf ${D}${sysconfdir}/resolv.conf
    fi
    if ${@bb.utils.contains('DMOSELEY_FEATURES','dmoseley-networkmanager','true','false',d)}; then
        # Setup my standard connection profiles
        install -d ${D}${sysconfdir}/NetworkManager/system-connections
        install -m 0600 ${UNPACKDIR}/*.nmconnection ${D}${sysconfdir}/NetworkManager/system-connections
    fi
}
