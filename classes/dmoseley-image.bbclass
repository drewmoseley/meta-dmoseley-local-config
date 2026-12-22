# Contents common to all images: packages, image types, feeds and release info.

IMAGE_INSTALL:append = " systemd-analyze "
# Cleanup FSTYPES
IMAGE_FSTYPES_APPEND_COMMUNITY = " \
    ext4 tar.xz \
    ${@bb.utils.contains("SOC_FAMILY", "rpi", "wic", "", d)} \
"
IMAGE_FSTYPES_REMOVE_COMMUNITY = " \
    ext3 \
    tar tar.bz2 tar.gz \
    ${@bb.utils.contains("SOC_FAMILY", "rpi", "wic.bz2", "", d)} \
"


# Multimedia licensing
LICENSE_FLAGS_ACCEPTED:append = " commercial "
# Other packages to install in _all_ images
IMAGE_INSTALL:append = " kernel-image kernel-modules kernel-devicetree "
IMAGE_INSTALL:remove:qemuarm = "kernel-devicetree"
IMAGE_INSTALL:remove:qemuarm64 = "kernel-devicetree"
IMAGE_INSTALL:remove:intel-corei7-64 = "kernel-devicetree"
IMAGE_INSTALL:remove:minnowboard = "kernel-devicetree"
IMAGE_INSTALL:remove:riscv32 = "kernel-devicetree"
IMAGE_INSTALL:remove:riscv64 = "kernel-devicetree"
IMAGE_INSTALL:remove:qemux86 = "kernel-devicetree"
IMAGE_INSTALL:remove:qemux86-64 = "kernel-devicetree"
IMAGE_INSTALL:remove:genericarm64 = "kernel-devicetree"
IMAGE_INSTALL:append = " libnss-mdns "
IMAGE_INSTALL:append = " nano "
IMAGE_INSTALL:append = " strace "
IMAGE_INSTALL:append = " parted "
IMAGE_INSTALL:append = " v4l-utils "
IMAGE_INSTALL:append = " lshw "
IMAGE_INSTALL:append = " zram "


EXTRA_IMAGE_FEATURES += "package-management"
EXTRA_IMAGE_FEATURES += "allow-root-login post-install-logging ${@bb.utils.contains('DMOSELEY_FEATURES', 'dmoseley-users', '', 'allow-empty-password empty-root-password', d)}"

PACKAGE_FEED_URIS ?= "http://192.168.17.41:5678"

# Now install all of packagegroup-base which pulls in things from MACHINE_EXTRA_RDEPENDS and
# MACHINE_EXTRA_RRECOMMENDS.  This is not included by default in core-image-minimal and
# core-image-full-cmdline but it has some handy packages so let's include it by default.
# If certain builds are size constrained this (as well as package-management) should be
# removed.
IMAGE_INSTALL:append = " packagegroup-base "
add_dmoseley_data() {
   local buildhost=$(hostname)
   cat > ${IMAGE_ROOTFS}${sysconfdir}/yocto-dmoseley-release <<-EOF
	yocto_image=${IMAGE_BASENAME}
	yocto_buildhost=$buildhost
	EOF
}

ROOTFS_POSTPROCESS_COMMAND += "add_dmoseley_data ; "
DISTRO_FEATURES:append = " egl opengl wayland pam "
PACKAGECONFIG:append:pn-qemu-system-native = " sdl gtk+ virglrenderer epoxy "
PACKAGECONFIG:append:pn-nativesdk-qemu = " sdl gtk+ virglrenderer epoxy "

# Full versions of various utilities
IMAGE_INSTALL:append = " \
    bind-utils \
    coreutils \
    findutils \
    iputils-ping \
    iputils-tracepath \
    traceroute \
    iproute2 \
    iproute2-ss \
    less \
    ncurses-terminfo \
    net-tools \
    procps \
    util-linux \
"
# Set wpebackend
PREFERRED_PROVIDER_virtual/wpebackend = "wpebackend-fdo"
PREFERRED_RPROVIDER_virtual/wpebackend = "wpebackend-fdo"

inherit image-buildinfo

DISTRO_FEATURES:append = " virtualization "
IMAGE_INSTALL:append = " docker ca-certificates "

BB_GENERATE_MIRROR_TARBALLS ?= "0"
BB_GENERATE_SHALLOW_TARBALLS ?= "0"
BB_GIT_SHALLOW ?= "1"
BB_GIT_SHALLOW_DEPTH ?= "1"
