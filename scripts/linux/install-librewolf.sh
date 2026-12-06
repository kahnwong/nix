#!/bin/bash

if command -v apt >/dev/null 2>&1; then
	sudo apt update && sudo apt install extrepo -y
	sudo extrepo enable librewolf && sudo extrepo update librewolf
	sudo apt update && sudo apt install librewolf -y

elif command -v dnf >/dev/null 2>&1; then
	sudo dnf config-manager addrepo --from-repofile=https://repo.librewolf.net/librewolf.repo
	sudo dnf install librewolf -y
fi
