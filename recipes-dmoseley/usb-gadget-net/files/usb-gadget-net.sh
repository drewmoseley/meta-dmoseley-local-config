#!/bin/sh
# Create a USB serial (gser) plus ethernet (ECM) gadget through configfs and bind it to the first UDC.
set -e
G=/sys/kernel/config/usb_gadget/g1

# Already configured (service restart): nothing to do.
[ -d "$G" ] && exit 0

UDC=$(ls /sys/class/udc 2>/dev/null | head -n 1)
if [ -z "$UDC" ]; then
    echo "usb-gadget-net: no UDC found" >&2
    exit 1
fi

mkdir -p "$G"
echo 0x1d6b > "$G/idVendor"     # Linux Foundation
echo 0x0104 > "$G/idProduct"    # Multifunction Composite Gadget
echo 0x0200 > "$G/bcdUSB"
# Composite device with interface association descriptors.
echo 0xEF > "$G/bDeviceClass"
echo 0x02 > "$G/bDeviceSubClass"
echo 0x01 > "$G/bDeviceProtocol"

mkdir -p "$G/strings/0x409"
HOST=$(cat /etc/hostname 2>/dev/null || echo board)
echo "$HOST"   > "$G/strings/0x409/serialnumber"
# The host udev rule for the Duo (gser) matches the manufacturer string, so it comes from the recipe.
echo "@MANUFACTURER@" > "$G/strings/0x409/manufacturer"
echo "$HOST USB serial + ethernet" > "$G/strings/0x409/product"

mkdir -p "$G/configs/c.1/strings/0x409"
echo "serial+ECM" > "$G/configs/c.1/strings/0x409/configuration"

# Serial console: /dev/ttyGS0 here; on the host /dev/ttyUSBx for gser (Duo, needs its udev rule) or
# /dev/ttyACMx for acm (cdc_acm binds it, no rule). Linked first and, on the Duo, as plain gser (no
# interrupt endpoint) as an experiment: ECM first plus ACM received frames but barely transmitted,
# possibly because of the Duo's small dwc2 TX FIFOs. If Ethernet stalls again, drop this.
mkdir -p "$G/functions/@SERIAL@.GS0"
ln -s "$G/functions/@SERIAL@.GS0" "$G/configs/c.1/"

# Fixed locally-administered MAC (the same on every board: connect one board per host at a time) addresses so interface names stay stable.
mkdir -p "$G/functions/ecm.usb0"
echo "02:11:22:33:44:01" > "$G/functions/ecm.usb0/dev_addr"
echo "02:11:22:33:44:02" > "$G/functions/ecm.usb0/host_addr"
ln -s "$G/functions/ecm.usb0" "$G/configs/c.1/"

echo "$UDC" > "$G/UDC"
