#!/bin/bash

if [ -f /etc/os-release ]; then
	# shellcheck disable=SC1091
	source /etc/os-release

	if [ "$ID" = "ubuntu" ] || [ "$ID" = "debian" ] || [ "$ID" = "linuxmint" ]; then
		if [ "$ID" = "ubuntu" ]; then
			sudo add-apt-repository ppa:linrunner/tlp
		fi
		sudo apt update

		if [ "$ID" = "ubuntu" ]; then
			sudo apt install cpufrequtils tlp tlp-pd tlp-rdw -y
		else
			sudo apt install tlp -y
		fi

		case "$(uname -n)" in
		redfin | inu | ika)
			sudo cp "./programs/tlp/tlp.$(uname -n).conf" /etc/tlp.conf
			;;
		esac

		if [ "$ID" = "ubuntu" ]; then
			sudo systemctl enable --now tlp-pd.service
		fi
		sudo tlp start
	fi
fi

# not required on arm devices
