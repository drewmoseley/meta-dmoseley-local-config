FILESEXTRAPATHS:prepend := "${THISDIR}/files:${DMOSELEY_FILES_DIR}:"

SRC_URI:append:dmoseley-fastboot = " \
     file://bootdelay-0.cfg \
"

SRC_URI:append = " \
    file://enable-ums-command.cfg \
    "
