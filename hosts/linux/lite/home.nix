{
  pkgs,
  ...
}:
{
  imports = [
    ../../../programs/fish/fish-generic.nix
    ../../../programs/helix/helix.nix
    ../../../programs/pgconn/pgconn.nix
    ../../../programs/repo-switcher/repo-switcher.nix
    ../../../programs/scripts/scripts.nix
    ../../../programs/terraform/terraform.nix
    ../../../programs/zed/zed.nix
    ../../apps.nix
    ../../common-linux-desktop.nix
    ../../common.nix
  ];

  programs.mise = {
    enable = true;

    globalConfig = {
      tools = {
        "go" = "latest";
        "nodejs" = "lts";
        "opentofu" = "latest";
        "rust" = "latest";
        "terraform" = "latest";
        "uv" = "latest";
      };
    };
  };

  home.packages = with pkgs; [
    caddy
    direnv
    go_1_27
    zola
  ];
}
