#!/bin/bash

# <https://mullvad.net/en/download/vpn/linux>

if command -v apt >/dev/null 2>&1; then
	sudo curl -fsSLo /usr/share/keyrings/mullvad-keyring.asc https://repository.mullvad.net/deb/mullvad-keyring.asc
	echo "deb [signed-by=/usr/share/keyrings/mullvad-keyring.asc arch=$(dpkg --print-architecture)] https://repository.mullvad.net/deb/stable stable main" | sudo tee /etc/apt/sources.list.d/mullvad.list

	sudo apt update
	sudo apt install mullvad-vpn
elif command -v dnf >/dev/null 2>&1; then
	sudo dnf config-manager addrepo --from-repofile=https://repository.mullvad.net/rpm/stable/mullvad.repo
	sudo dnf config-manager --add-repo https://repository.mullvad.net/rpm/stable/mullvad.repo

	sudo dnf install mullvad-vpn
fi
