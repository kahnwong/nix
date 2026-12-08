#!/bin/bash

# system
if [ -f /etc/os-release ]; then
	# shellcheck disable=SC1091
	source /etc/os-release
	if command -v apt >/dev/null 2>&1; then
		sudo apt install libfuse2t64 -y
		sudo apt install flatpak -y
		flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
	elif command -v dnf >/dev/null 2>&1; then
		sudo dnf install 'libgexiv2.so.2()(64bit)'
	fi
fi

# drivers
if [ -f /etc/os-release ]; then
	# shellcheck disable=SC1091
	source /etc/os-release
	if [[ "$ID" == debian ]]; then
		sudo sed -i 's/main$/main contrib non-free non-free-firmware/' /etc/apt/sources.list

		sudo apt update && sudo apt install -y firmware-linux isenkram-cli
		sudo isenkram-autoinstall-firmware
	fi
fi

# applications
packages=(
	file-roller
	gnome-tweaks
	gparted
	mpv
	wl-clipboard
	papers
)
apt_packages=()
dnf_packages=()

if command -v apt >/dev/null 2>&1; then
	sudo apt install -y "${packages[@]}" "${apt_packages[@]}"
elif command -v dnf >/dev/null 2>&1; then
	sudo dnf install -y "${packages[@]}" "${dnf_packages[@]}"
fi
