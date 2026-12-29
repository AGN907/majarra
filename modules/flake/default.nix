{ inputs, ... }:
{
  flake-file.inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    flake-file.url = "github:denful/flake-file";
    wrappers.url = "github:BirdeeHub/nix-wrapper-modules";
    impermanence.url = "github:nix-community/impermanence";
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  systems = [
    "x86_64-linux"
  ];

  imports = [
    inputs.flake-file.flakeModules.dendritic
    inputs.wrappers.flakeModules.wrappers
  ];
}
