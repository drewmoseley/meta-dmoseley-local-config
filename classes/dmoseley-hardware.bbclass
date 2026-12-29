# Per-machine settings: wifi firmware, RPi, Intel console, splash and boot files.

DISTRO_FEATURES:append = " wifi "
# Add wifi for beaglebone since we will use either a bbb wireless or a USB dongle
MACHINE_FEATURES:append:beaglebone = " wifi "
IMAGE_INSTALL:append = " \
    ${@bb.utils.contains('MACHINE', 'beaglebone', 'wl18xx-fw wlconf linux-firmware-wlcommon linux-firmware-mt76x2 linux-firmware-ralink linux-firmware-mt7601u linux-firmware-rtl8188 linux-firmware-rtl8192ce linux-firmware-rtl8192cu linux-firmware-rtl8192su', '', d)} \
    ${@bb.utils.contains('MACHINE', 'beagleplay', 'wl18xx-fw wlconf', '', d)} \
    ${@bb.utils.contains('MACHINE', 'pocketbeagle2', 'linux-firmware-ralink', '', d)} \
    ${@bb.utils.contains('MACHINE', 'raspberrypi0', 'linux-firmware-ralink linux-firmware-rtl8188 linux-firmware-rtl8821', '', d)} \
    ${@bb.utils.contains('MACHINE', 'intel-corei7-64', 'kernel-module-rtl8xxxu linux-firmware-rtl8188', '', d)} \
    ${@bb.utils.contains('MACHINE', 'raspberrypi2', 'linux-firmware-rtl8192cu', '', d)} \
    ${@bb.utils.contains('MACHINE', 'orange-pi-zero', 'xradio-firmware xradio', '', d)} \
"


WIFI_IFACE ?= "wlan0"
# RPI specifics
RPI_USE_U_BOOT:rpi = "1"
ENABLE_UART:rpi = "1"
DISABLE_OVERSCAN:rpi = "1"
DISABLE_SPLASH:rpi = "1"
BOOT_DELAY:rpi = "0"
BOOT_DELAY_MS:rpi = "0"
WKS_FILE:rpi = "sdimage-raspberrypi-dmoseley.wks"
DISABLE_RPI_BOOT_LOGO:rpi:dmoseley-fastboot = "1"
RPI_EXTRA_CONFIG:rpi:append = " \nlcd_rotate=2\n "
# Zeros: USB OTG port in device mode for the usb-gadget-net service.
RPI_EXTRA_CONFIG:append:raspberrypi0 = " \ndtoverlay=dwc2,dr_mode=peripheral\n "
RPI_EXTRA_CONFIG:append:raspberrypi0-wifi = " \ndtoverlay=dwc2,dr_mode=peripheral\n "
RPI_EXTRA_CONFIG:append:raspberrypi0-2w-64 = " \ndtoverlay=dwc2,dr_mode=peripheral\n "
VIDEO_CAMERA:rpi = "1"
IMAGE_INSTALL:append:rpi = " libcamera-apps "
SDIMG_ROOTFS_TYPE:rpi = "ext4"
LICENSE_FLAGS_ACCEPTED:append:rpi = " synaptics-killswitch "
# intel-corei7-64 Board extra settings
SERIAL_CONSOLE:append:intel-corei7-64 = " ttyUSB0 "
SERIAL_CONSOLES:append:intel-corei7-64 = " 115200;ttyUSB0 "
KERNEL_CONSOLE:intel-corei7-64 = "ttyUSB0"
IMAGE_FEATURES:append:intel-corei7-64 = " hwcodecs "

# Disable console on VT/FB
USE_VT:dmoseley-fastboot = "0"
GRUB_SPLASH_IMAGE_FILE ?= "Max.tga"

# I'm not sure why this cannot be calculated using bitbake variable inline python syntax
# but when I do it that way, and SB is not enabled then the expansion is not done and the
# shell eventually chokes on the unknown syntax.
python () {
    splashfile = d.getVar("GRUB_SPLASH_IMAGE_FILE")
    extension = d.getVar("SB_FILE_EXT")
    if extension is not None and extension != "":
        d.setVar("EFI_SECUREBOOT_BOOT_FILES", "%s%s unifont.pf2%s:EFI/BOOT/fonts/unifont.pf2%s" % (splashfile, extension, extension, extension))
    else:
        d.setVar("EFI_SECUREBOOT_BOOT_FILES", "")
}
IMAGE_BOOT_FILES:append:intel-corei7-64 = " \
    ${GRUB_SPLASH_IMAGE_FILE} \
    unifont.pf2;EFI/BOOT/fonts/unifont.pf2 \
    ${EFI_SECUREBOOT_BOOT_FILES} \
"

# Default for HDMI
DMOSELEY_DISPLAY_RESOLUTION ?= "1920x1080"
DMOSELEY_DISPLAY_RESOLUTION:rpi ?= "800x480"
DMOSELEY_DISPLAY_RESOLUTION:intel-corei7-64 ?= "800x600"

# Enable splash screen (psplash)
IMAGE_FEATURES:append:dmoseley-fastboot = " splash "
QB_KERNEL_CMDLINE_APPEND:dmoseley-fastboot = " quiet vt.global_cursor_default=0 "
APPEND:append:dmoseley-fastboot = " quiet vt.global_cursor_default=0 "
QB_KERNEL_CMDLINE_APPEND:append = " net.ifnames=0 "
APPEND:append = " net.ifnames=0 "
