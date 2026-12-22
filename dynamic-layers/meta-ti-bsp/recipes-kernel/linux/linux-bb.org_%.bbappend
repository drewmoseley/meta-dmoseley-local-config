FILESEXTRAPATHS:prepend := "${THISDIR}/files:${DMOSELEY_FILES_DIR}:"

SRC_URI:append:beaglebone = " file://wifi-drivers.cfg "