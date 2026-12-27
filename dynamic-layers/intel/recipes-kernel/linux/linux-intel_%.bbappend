FILESEXTRAPATHS:prepend := "${THISDIR}/files:${DMOSELEY_FILES_DIR}:"

LOGO_PREFIX = "Max_Jojo"
LOGO = "${LOGO_PREFIX}_${DMOSELEY_DISPLAY_RESOLUTION}.ppm"

SRC_URI += " \
    file://wifi.cfg \
    file://zram.cfg \
    file://nfsd.cfg \
    file://${LOGO} \
    file://enable_splash.cfg \
    ${@bb.utils.contains('DMOSELEY_FEATURES','dmoseley-fastboot','file://fastboot.cfg','',d)} \
"

SERIAL:dmoseley-fastboot = ""
CMDLINE:append = " ${@bb.utils.contains('DMOSELEY_FEATURES','dmoseley-fastboot','quiet vt.global_cursor_default=0','console=tty1',d)} "

do_compile:prepend() {
    install -m 644 ${UNPACKDIR}/${LOGO} ${S}/drivers/video/logo/logo_linux_clut224.ppm
}
