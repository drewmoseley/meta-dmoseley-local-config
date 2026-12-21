PACKAGECONFIG:append[vdpau] = "--enable-vdpau, --disable-vdpau,libvdpau libxext libxrandr"

PACKAGECONFIG:append = " drm "
PACKAGECONFIG:remove = "lua"