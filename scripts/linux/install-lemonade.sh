#!/bin/bash

if [ -f /etc/os-release ]; then
	# shellcheck disable=SC1091
	source /etc/os-release
	if [[ "$ID" == ubuntu ]]; then
		sudo add-apt-repository ppa:lemonade-team/stable
		sudo apt install -y lemonade-server lemonade-desktop
	elif [[ "$ID" == debian ]]; then
		(
			set -eo pipefail
			tmpdir=$(mktemp -d)
			trap 'rm -rf -- "$tmpdir"' EXIT
			url=$(curl -fsSL https://api.github.com/repos/lemonade-sdk/lemonade/releases/latest |
				python3 -c 'import fnmatch, json, sys
for asset in json.load(sys.stdin)["assets"]:
    if fnmatch.fnmatchcase(asset["name"], "lemonade-server_*-debian13_amd64.deb"):
        print(asset["browser_download_url"])
        break
else:
    sys.exit("No Debian 13 amd64 server package found in the latest Lemonade release.")')
			curl -fL "$url" -o "$tmpdir/lemonade-server.deb"
			sudo apt install -y "$tmpdir/lemonade-server.deb"
		)
		status=$?
		if ((status != 0)); then exit "$status"; fi

		sudo systemctl enable --now lemond
	fi
fi

lemonade backends install llamacpp:vulkan
lemonade pull Bonsai-1.7B-gguf
lemonade pull Gemma-4-E4B-it-GGUF
lemonade pull Qwen3.5-4B-MTP-GGUF

# web app: http://localhost:13305
