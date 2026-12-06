#!/bin/bash

# for browser install, just in case
if command -v apt >/dev/null 2>&1; then
	sudo apt install -y gnome-browser-connector gnome-shell-extension-manager
elif command -v dnf >/dev/null 2>&1; then
	sudo dnf install -y gnome-browser-connector gnome-shell-extension-manager
fi

# cli installer
uv tool install gnome-extensions-cli

# extension UUID is easier to obtain if you install via browser then run `gext` to list installed extensions
gext install \
	Bluetooth-Battery-Meter@maniacx.github.com \
	Vitals@CoreCoding.com \
	auto-move-windows@gnome-shell-extensions.gcampax.github.com \
	batime@martin.zurowietz.de \
	drive-menu@gnome-shell-extensions.gcampax.github.com \
	hotedge@jonathan.jdoda.ca \
	just-perfection-desktop@just-perfection \
	quick-sound-switcher@dustin-hawkins \
	unredirect@vaina.lt

# laptop only
if [[ $(uname -n) != 'sailfish' ]]; then
	gext install touchpad-gesture-customization@coooolapps.com
fi
