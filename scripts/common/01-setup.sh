#!/bin/bash

####################
# prep mac
####################
if [[ $(uname -s) == 'Darwin' ]]; then
	echo "========== Installing xcode cli development tools =========="
	xcode-select --install

	if [[ $(uname -m) == 'arm64' ]]; then
		echo "========== Installing rosetta =========="
		/usr/sbin/softwareupdate --install-rosetta --agree-to-license
	fi
fi

####################
# prep linux
####################
if [[ $(uname -s) == 'Linux' ]]; then
	echo "========== Installing build tools and other essentials =========="

	if command -v apt >/dev/null 2>&1; then
		# shellcheck disable=SC1091
		if [[ -r /etc/os-release ]] && source /etc/os-release && [[ "$ID" == debian ]]; then
			sudo tee /etc/apt/sources.list.d/debian-backports.sources <<'EOF'
Types: deb
URIs: http://deb.debian.org/debian
Suites: trixie-backports
Components: main contrib non-free non-free-firmware
Signed-By: /usr/share/keyrings/debian-archive-keyring.gpg
EOF
		fi

		sudo apt update
		sudo apt install make curl wget ntfs-3g python3.14-venv \
			-y

		# # disable snap
		# sudo systemctl stop snapd
		# sudo systemctl mask snapd

	elif command -v dnf >/dev/null 2>&1; then
		sudo dnf update
		sudo dnf install make curl wget ntfs-3g python3.12 -y
	fi
fi

####################
# setup nix
####################
# required for pkgs-ubi.nix
echo "Installing ubi. On darwin you need to install homebrew beforehand, then re-run this"
curl --silent --location \
	https://raw.githubusercontent.com/houseabsolute/ubi/master/bootstrap/bootstrap-ubi.sh |
	sudo sh

curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix |
	sh -s -- install

export PATH=$PATH:/nix/var/nix/profiles/default/bin/

# temporary since during init only bash/zsh shell is available
export NIX_PATH=$HOME/.nix-defexpr/channels:/nix/var/nix/profiles/per-user/root/channels${NIX_PATH:+:$NIX_PATH}
export PATH=$PATH:/nix/var/nix/profiles/default/bin/
export PATH=$PATH:$HOME/.nix-profile/bin
# export NIXPKGS_ALLOW_INSECURE=1

chmod +x ./scripts/apply.sh
./scripts/apply.sh

# these stay here because their source config is populated via nix
### fish
curl -Lo ~/.config/fish/functions/fisher.fish --create-dirs https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish
fish -c "fisher install franciscolourenco/done"
fish -c "fisher install jorgebucaran/autopair.fish"
fish -c "fisher install jorgebucaran/fisher"
fish -c "fisher install meaningful-ooo/sponge"
fish -c "fisher install patrickf1/colored_man_pages.fish"
fish -c "fisher install danhper/fish-ssh-agent"

#### save theme variables to file to prevent re-init on every shell startup
fish_config theme save default

### nvim
#nvim --headless +PlugInstall +qall
git clone https://github.com/kahnwong/nvchad-starter.git ~/.config/nvim --depth 1

#### tailscale - install here because on servers only this installation script would be run
if [[ $(uname -s) == 'Linux' ]]; then
	curl -fsSL https://tailscale.com/install.sh | sh
fi
