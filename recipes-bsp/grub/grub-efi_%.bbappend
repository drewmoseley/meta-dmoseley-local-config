FILESEXTRAPATHS:prepend:dmoseley-setup := "${THISDIR}/files:"
inherit ${@'dmoseley-grub-efi-impl' if 'dmoseley-setup' in d.getVar('OVERRIDES').split(':') else ''}
