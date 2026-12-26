####################
# FISH
####################
# for making escape key work as meta, need to suppress it
set fish_escape_delay_ms 3000

# suppress fish_greeting message
set -g fish_greeting

# clipboard alias
alias copy 'fish_clipboard_copy'
alias paste 'fish_clipboard_paste'

####################
# PATHS
####################
# default
set PATH \
    $HOME/.nix-profile/bin \
    $HOME/.local/bin \
    $HOME/.local/share/JetBrains/Toolbox/apps/intellij-idea/bin \
    $HOME/.cargo/bin \
    $HOME/.krew/bin \
    $HOME/.npm-global/bin \
    $HOME/.pixi/bin \
    /Applications/IntelliJ\ IDEA.app/Contents/MacOS \
    /opt/homebrew/bin \
    /snap/bin \
    /usr/local/bin \
    /usr/local/sbin \
    /usr/bin \
    /usr/sbin \
    /bin \
    /sbin \
    $HOME/scripts

# flatpak on linux
set XDG_DATA_DIRS $HOME/.local/share/flatpak/exports/share:/var/lib/flatpak/exports/share:$XDG_DATA_DIRS

####################
# CONFIG: RUNTIMES
####################
# golang
set GOPATH ~/go
set PATH $PATH:$GOPATH/bin

# nix
set NIX_PATH $HOME/.nix-defexpr/channels
set PATH $PATH:$HOME/.nix-profile/bin
set PATH $PATH:/nix/var/nix/profiles/default/bin/

####################
# CONFIG: SHELL
####################
# editor
set -gx EDITOR hx

# starship
starship init fish | source

# zoxide
zoxide init fish | source

# direnv
direnv hook fish | source

# mise
mise activate fish | source

# fzf
export FZF_DEFAULT_COMMAND='find . \( -name node_modules -o -name .git -o -name cache -o -name dist \) -prune -o -print'

function fcat
    fd $argv | fzf | xargs echo | xargs bat $argv
end

function fvi
    fd $argv | fzf | xargs echo | xargs hx
end

function fcd
    cd $(fd --type d $argv | fzf)
end

function fsops
    fd $argv[2] | grep ".sops" | fzf | xargs echo | xargs sops $argv[1]
end

function fsh
    fd $argv | grep '\.sh$' | fzf | xargs echo | xargs bash
end

# misc
function ls
    eza --icons -1 --group-directories-first $argv
end

function cat
    bat --theme "Monokai Extended" $argv
end

function tere
    set --local result (command tere $argv)
    [ -n "$result" ] && cd -- "$result"
end

alias tmux="zellij"
alias vi="hx"
