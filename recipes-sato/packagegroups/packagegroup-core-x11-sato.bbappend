# Default to systemd; connman or networkmanager override
NETWORK_MANAGER = "systemd"
NETWORK_MANAGER:dmoseley-connman = "connman-gnome"
NETWORK_MANAGER:dmoseley-networkmanager = "networkmanager"

# Extra multimedia stuff
RDEPENDS:${PN}:append = " mpv vlc "
