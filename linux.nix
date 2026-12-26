{
  home-manager,
  nixpkgs,
  nixpkgs-stable,
  flox,
  ...
}:
{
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
