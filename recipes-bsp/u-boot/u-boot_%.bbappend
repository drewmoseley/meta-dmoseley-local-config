FILESEXTRAPATHS:prepend := "${THISDIR}/files:${DMOSELEY_FILES_DIR}:"

SRC_URI:append:dmoseley-fastboot = " \
     file://0001-u-boot-Disable-serial-and-video-console-for-RpI.patch \
     file://bootdelay-0.cfg \
"

# raspberrypi0 and raspberrypi0-wifi (ARMv6) load an 8.8 MiB uImage: "Image too large: increase CONFIG_SYS_BOOTM_LEN".
SRC_URI:append:raspberrypi0 = " file://bootm-len.cfg"
SRC_URI:append:raspberrypi0-wifi = " file://bootm-len.cfg"
