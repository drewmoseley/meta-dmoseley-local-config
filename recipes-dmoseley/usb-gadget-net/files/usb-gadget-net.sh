#!/bin/sh
# Create a USB ethernet (ECM) plus serial (ACM) gadget through configfs and bind it to the first UDC.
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
# Composite device with interface association descriptors (needed for ECM + ACM).
echo 0xEF > "$G/bDeviceClass"
echo 0x02 > "$G/bDeviceSubClass"
echo 0x01 > "$G/bDeviceProtocol"

mkdir -p "$G/strings/0x409"
echo "milkv-duo"  > "$G/strings/0x409/serialnumber"
echo "Milk-V"     > "$G/strings/0x409/manufacturer"
echo "Duo USB ethernet + serial" > "$G/strings/0x409/product"

mkdir -p "$G/configs/c.1/strings/0x409"
echo "ECM+ACM" > "$G/configs/c.1/strings/0x409/configuration"

# Fixed locally-administered MAC addresses so interface names stay stable.
mkdir -p "$G/functions/ecm.usb0"
echo "02:11:22:33:44:01" > "$G/functions/ecm.usb0/dev_addr"
echo "02:11:22:33:44:02" > "$G/functions/ecm.usb0/host_addr"
ln -s "$G/functions/ecm.usb0" "$G/configs/c.1/"

# Serial console: appears as /dev/ttyGS0 here and /dev/ttyACMx on the host.
mkdir -p "$G/functions/acm.GS0"
ln -s "$G/functions/acm.GS0" "$G/configs/c.1/"

echo "$UDC" > "$G/UDC"
