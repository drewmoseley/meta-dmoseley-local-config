FILESEXTRAPATHS:prepend := "${THISDIR}/files:${DMOSELEY_FILES_DIR}:"

SRC_URI:append:dmoseley-fastboot = " \
     file://0001-u-boot-Disable-serial-and-video-console-for-RpI.patch \
     file://bootdelay-0.cfg \
"
