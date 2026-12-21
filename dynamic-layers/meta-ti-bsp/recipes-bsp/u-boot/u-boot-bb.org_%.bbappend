FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI:append:dmoseley-fastboot = " \
     file://0001-Force-BOOTDELAY-to-be-0.patch \
"

SRC_URI:append = " \
    file://enable-ums-command.cfg \
    "
