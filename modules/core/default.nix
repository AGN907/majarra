{ config, inputs, ... }:
{
  flake-file.inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  flake.modules.nixos.core = {
    imports = [
      inputs.home-manager.nixosModules.home-manager
      config.flake.modules.nixos.keyboard
    ];

    environment.variables = {
      EDITOR = "nvim";
      MANPAGER = "nvim +Man!";
    };
  };

  flake.modules.homeManager.core = {
    imports = [
      config.flake.modules.homeManager.neovim
      config.flake.modules.homeManager.dev
    ];
  };
}
