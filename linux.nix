{
  home-manager,
  nixpkgs,
  nixpkgs-stable,
  flox,
  ...
}:
{
  # ---- amd64 ----
  main = home-manager.lib.homeManagerConfiguration {
    pkgs = import nixpkgs { system = "x86_64-linux"; };
    modules = [
      ./hosts/linux/main/home.nix
      {
        home = {
          username = "kahnwong";
          homeDirectory = "/home/kahnwong";
        };
      }
    ];
    extraSpecialArgs = {
      pkgs-stable = import nixpkgs-stable { system = "x86_64-linux"; };
      inherit flox;
    };
  };
  lite = home-manager.lib.homeManagerConfiguration {
    pkgs = import nixpkgs { system = "x86_64-linux"; };
    modules = [
      ./hosts/linux/lite/home.nix
      {
        home = {
          username = "kahnwong";
          homeDirectory = "/home/kahnwong";
        };
      }
    ];
    extraSpecialArgs = {
      pkgs-stable = import nixpkgs-stable { system = "x86_64-linux"; };
    };
  };
  # ---- amd64: servers ----
  main-server = home-manager.lib.homeManagerConfiguration {
    pkgs = import nixpkgs { system = "x86_64-linux"; };
    modules = [
      ./hosts/linux/main/home.nix
      {
        home = {
          username = "ubuntu";
          homeDirectory = "/home/ubuntu";
        };
      }
    ];
    extraSpecialArgs = {
      pkgs-stable = import nixpkgs-stable { system = "x86_64-linux"; };
      inherit flox;
    };
  };
  # ---- aarch64 ----
  main-arm = home-manager.lib.homeManagerConfiguration {
    pkgs = import nixpkgs { system = "aarch64-linux"; };
    modules = [
      ./hosts/linux/main/home.nix
      {
        home = {
          username = "kahnwong";
          homeDirectory = "/home/kahnwong";
        };
      }
    ];
    extraSpecialArgs = {
      pkgs-stable = import nixpkgs-stable {
        system = "aarch64-linux";
      };
      inherit flox;
    };
  };
  lite-arm = home-manager.lib.homeManagerConfiguration {
    pkgs = import nixpkgs { system = "aarch64-linux"; };
    modules = [
      ./hosts/linux/lite/home.nix
      {
        home = {
          username = "kahnwong";
          homeDirectory = "/home/kahnwong";
        };
      }
    ];
    extraSpecialArgs = {
      pkgs-stable = import nixpkgs-stable {
        system = "aarch64-linux";
      };
    };
  };
}
