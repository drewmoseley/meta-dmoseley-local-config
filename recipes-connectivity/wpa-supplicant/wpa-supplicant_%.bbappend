FILESEXTRAPATHS:prepend:dmoseley-setup := "${HOME}/SyncThing/local:"

# Install my custom wpa_supplicant configuration.
SRC_URI:append:dmoseley-labnetworks:dmoseley-networkd = " \
    file://wpa_supplicant-dmoseley-lab.conf \
"

do_install:append:dmoseley-setup () {
    if ${@bb.utils.contains('DMOSELEY_FEATURES', 'dmoseley-networkd', 'true', 'false', d)}; then
        # systemd-networkd

        # Explicitly specify both nl80211 and wext to allow for fallback on older devices
        sed -i 's@\(ExecStart=.*\)@\1 -Dnl80211,wext@' ${D}/${systemd_unitdir}/system/wpa_supplicant@.service

        install -d ${D}${sysconfdir}/wpa_supplicant/
        install -D -m 600 ${UNPACKDIR}/wpa_supplicant-dmoseley-lab.conf ${D}${sysconfdir}/wpa_supplicant/wpa_supplicant-${WIFI_IFACE}.conf
    fi
}

SYSTEMD_AUTO_ENABLE:dmoseley-networkd = "enable"
SYSTEMD_SERVICE:${PN}:append:dmoseley-networkd = " wpa_supplicant@${WIFI_IFACE}.service "
