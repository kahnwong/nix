#!/bin/bash

if [[ $(uname -s) == 'Darwin' ]]; then
	nix build '.#homeManagerConfigurations.macbookMain.system'
	sudo ./result/activate

elif [[ $(uname -s) == 'Linux' ]]; then
	case "${HOSTNAME:-$(hostname)}" in
	# ---- lite ----
	steelhead)
		config="lite-arm"
		;;
	ika)
		config="lite"
		;;
		# ---- demo ----
	demo)
		config="demo"
		;;
		# ---- main ----
	pika)
		config="main-server"
		;;
	*)
		config="main"
		;;
	esac

	nix build ".#homeManagerConfigurations.${config}.activationPackage"

	./result/activate
fi
