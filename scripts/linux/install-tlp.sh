#!/bin/bash

if [ -f /etc/os-release ]; then
	# shellcheck disable=SC1091
	source /etc/os-release

	if command -v apt >/dev/null 2>&1; then
		if [ "$ID" = "ubuntu" ]; then
			sudo add-apt-repository ppa:linrunner/tlp
			sudo apt update
		fi

		sudo apt install tlp -y

		case "$(uname -n)" in
		redfin | inu | ika)
			sudo cp "./programs/tlp/tlp.$(uname -n).conf" /etc/tlp.conf
			;;
		esac

		sudo tlp start
	fi
fi

# not required on arm devices
