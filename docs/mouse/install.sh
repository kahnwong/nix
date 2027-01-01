#!/bin/sh
set -eu
cd "$(dirname "$0")"

sudo install -Dm644 g502_debounce.py /usr/local/libexec/g502_debounce.py
sudo install -Dm644 g502-debounce.service /etc/systemd/system/g502-debounce.service

# start service
sudo systemctl status g502-debounce.service
sudo systemctl start g502-debounce.service
sudo systemctl status g502-debounce.service
