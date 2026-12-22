# Entry point, inherited by the distro (INHERIT += "dmoseley-setup").
# The settings live in the dmoseley-* classes it pulls in.

# Gate for this layer's bbappends: they only apply when this class is inherited
# (the distro and the kas riscv overlay do so).  A build that merely lists the
# layer in BBLAYERS stays unchanged.
OVERRIDES =. "dmoseley-setup:"
OVERRIDES:prepend = "${@'dmoseley-qemu:' if d.getVar('MACHINE',True).startswith('qemu') else ''}"
DISTRO_FEATURES:remove:dmoseley-qemu = " wifi "

inherit dmoseley-features dmoseley-hardware dmoseley-image dmoseley-users
