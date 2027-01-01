#!/bin/bash

set -euo pipefail

if ! command -v apt >/dev/null || [[ $(dpkg --print-architecture) != amd64 ]]; then
	echo "Unsloth Desktop requires amd64 and apt." >&2
	exit 1
fi

deb=$(mktemp /tmp/unsloth-XXXXXXXX.deb)
trap 'rm -f "$deb"' EXIT
curl -fL -o "$deb" https://github.com/unslothai/unsloth/releases/latest/download/Unsloth-Desktop-Ubuntu.deb
chmod 644 "$deb"

if ((EUID == 0)); then
	apt install -y "$deb"
else
	sudo apt install -y "$deb"
fi
