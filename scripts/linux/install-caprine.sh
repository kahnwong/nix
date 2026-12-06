#!/bin/bash

if command -v apt >/dev/null 2>&1; then
	wget -q -O- https://raw.githubusercontent.com/bankjaneo/caprine/facebook-migrate/packages/deb/addRepo.sh | sudo bash

elif command -v dnf >/dev/null 2>&1; then
	open https://github.com/bankjaneo/caprine/releases
fi
