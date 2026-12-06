#!/usr/bin/env bash
# Ubuntu/Debian: run as a normal user with sudo access. Rerun after kernel upgrades.
set -euo pipefail

if ! grep -q '^PCI_ID=14E4:1570$' /sys/bus/pci/devices/*/uevent; then
	echo 'Broadcom FaceTime HD camera (14e4:1570) not found.' >&2
	exit 1
fi

sudo apt-get update
sudo apt-get install -y build-essential git curl xz-utils cpio kmod "linux-headers-$(uname -r)"

work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
git clone --depth 1 https://github.com/patjak/facetimehd.git "$work/driver"
git clone --depth 1 https://github.com/patjak/facetimehd-firmware.git "$work/firmware"
make -C "$work/driver"
make -C "$work/firmware"
test -s "$work/firmware/firmware.bin"
sudo make -C "$work/firmware" install
sudo make -C "$work/driver" install
sudo depmod -a
sudo modprobe facetimehd

for device in /sys/bus/pci/drivers/facetimehd/*; do
	if [[ -d "$device/video4linux" ]]; then
		printf '%s\n' facetimehd | sudo tee /etc/modules-load.d/facetimehd.conf >/dev/null
		echo 'FaceTime HD camera registered and configured to load at boot.'
		exit 0
	fi
done
echo 'Module loaded, but no camera registered. Check sudo dmesg for facetimehd errors or another driver bound to the camera (lspci -nnk -d 14e4:1570).' >&2
exit 1
