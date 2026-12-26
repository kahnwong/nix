{ pkgs, pkgs-stable, ... }:

let
  programImports = [
    ../programs/browsh/browsh.nix
    ../programs/ghostty/ghostty.nix
    ../programs/git/git.nix
    ../programs/starship/starship.nix
    ../programs/zellij/zellij.nix
  ];

  cli = with pkgs; [
    bat
    curl
    eza
    fd
    fzf
    gnutar
    mcfly
    neovim
    ripgrep
    sd
    # tailspin
    tere
    tmux # for stuff that don't support zellij
    tree
    unzip
    yq-go
    zoxide
  ];

  monitoring = with pkgs; [
    bandwhich
    gping
    htop
    procs
    viddy
    watch
    zenith
  ];

  databases = with pkgs; [
    pkgs-stable.pgcli
    sqlite
  ];

  disk = with pkgs; [
    diskus
    dua
    duf
    dust
    ncdu
  ];

  fetch = with pkgs; [
    cpufetch
    fastfetch
    onefetch
  ];

  containers = with pkgs; [
    dive
    lazydocker
    oxker
  ];

  downloaders = with pkgs; [
    aria2
    wget
  ];

  security = with pkgs; [
    age
    sops
  ];

  linuxOnly =
    with pkgs;
    if stdenv.hostPlatform.isLinux then
      [
        iotop
        progress
      ]
    else
      [ ];

in
{
  imports = programImports;

  home = {
    stateVersion = "25.11";
    packages =
      cli
      ++ monitoring
      ++ databases
      ++ disk
      ++ fetch
      ++ containers
      ++ downloaders
      ++ security
      ++ linuxOnly;
  };
}
