#!/bin/bash

case "$(uname -m)" in
aarch64 | arm64) arch=arm64 ;;
*) arch=x64 ;;
esac

sudo wget -O /usr/local/bin/beeper.AppImage "https://api.beeper.com/desktop/download/linux/${arch}/stable/com.automattic.beeper.desktop"
sudo chmod +x /usr/local/bin/beeper.AppImage
