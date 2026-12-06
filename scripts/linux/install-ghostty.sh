#!/bin/bash

if [ -f /etc/os-release ]; then
	# shellcheck disable=SC1091
	source /etc/os-release

	if command -v apt >/dev/null 2>&1; then
		if [ "$ID" = "ubuntu" ]; then
			# <https://github.com/mkasberg/ghostty-ubuntu>
			sudo add-apt-repository ppa:mkasberg/ghostty-ubuntu
			sudo apt update
			sudo apt install ghostty -y
		elif [ "$ID" = "debian" ] || [ "$ID" = "linuxmint" ]; then
			/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/mkasberg/ghostty-ubuntu/HEAD/install.sh)"
		fi

	elif command -v dnf >/dev/null 2>&1; then
		sudo dnf copr enable scottames/ghostty
		sudo dnf install ghostty -y
	fi
fi

# disable welcome message for fish shell on mac
# <https://stackoverflow.com/questions/15769615/remove-last-login-message-for-new-tabs-in-terminal>
if [[ $(uname -s) == 'Darwin' ]]; then
	touch ~/.hushlogin
fi
