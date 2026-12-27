FILESEXTRAPATHS:prepend:dmoseley-setup := "${THISDIR}/files:${DMOSELEY_FILES_DIR}:"

LOGO_PREFIX:dmoseley-setup = "Max_Jojo"
LOGO:dmoseley-setup = "${LOGO_PREFIX}_${DMOSELEY_DISPLAY_RESOLUTION}.ppm"

SRC_URI:append:dmoseley-setup = " \
    file://${LOGO} \
    file://enable_splash.cfg \
    file://led.cfg \
    file://zram.cfg \
    ${@bb.utils.contains('DMOSELEY_FEATURES','dmoseley-fastboot','file://fastboot.cfg','',d)} \
    ${@bb.utils.contains('MACHINE', 'raspberrypi2', 'file://wifi-drivers.cfg file://nfsd.cfg', '', d)} \
"

SERIAL:dmoseley-fastboot = ""
CMDLINE:append:dmoseley-setup = " ${@bb.utils.contains('DMOSELEY_FEATURES','dmoseley-fastboot','quiet vt.global_cursor_default=0','console=tty1',d)} "

do_compile:prepend:dmoseley-setup() {
    install -m 644 ${UNPACKDIR}/${LOGO} ${S}/drivers/video/logo/logo_linux_clut224.ppm
}
