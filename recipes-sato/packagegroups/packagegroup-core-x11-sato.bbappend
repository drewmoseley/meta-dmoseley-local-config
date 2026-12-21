# Default to systemd; connman or networkmanager override
NETWORK_MANAGER:dmoseley-setup = "systemd"
NETWORK_MANAGER:dmoseley-connman = "connman-gnome"
NETWORK_MANAGER:dmoseley-networkmanager = "networkmanager"

# Extra multimedia stuff
RDEPENDS:${PN}:append:dmoseley-setup = " mpv vlc "
