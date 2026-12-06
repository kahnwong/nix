#!/bin/bash

# Thai fonts
if [ -f /etc/os-release ]; then
	# shellcheck disable=SC1091
	source /etc/os-release
	if [ "$ID" = "ubuntu" ] || [ "$ID" = "debian" ] || [ "$ID" = "linuxmint" ]; then
		sudo apt-get update
		sudo apt-get install -y curl unzip fontconfig fonts-thai-tlwg
	elif [ "$ID" = "fedora" ]; then
		sudo dnf install -y curl unzip fontconfig thai-scalable-fonts
	else
		printf 'Unsupported OS: %s. Expected ubuntu, debian, linuxmint or fedora.\n' "$ID" >&2
		exit 1
	fi
fi

# Nerd Font
font_dir="${XDG_DATA_HOME:-$HOME/.local/share}/fonts/Meslo"
tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

curl --fail --location --retry 3 \
	https://github.com/ryanoasis/nerd-fonts/releases/latest/download/Meslo.zip \
	--output "$tmp_dir/Meslo.zip"
unzip -q "$tmp_dir/Meslo.zip" -d "$tmp_dir/Meslo"
mkdir -p "$font_dir"
find "$tmp_dir/Meslo" -type f -name '*.ttf' -exec install -m 0644 {} "$font_dir/" \;

fc-cache -fv
