{ inputs, ... }:
{
  flake-file.inputs = {
    flake-file.url = "github:denful/flake-file";
    wrappers.url = "github:BirdeeHub/nix-wrapper-modules";
  };

  systems = [
    "x86_64-linux"
  ];

  imports = [
    inputs.flake-file.flakeModules.dendritic
    inputs.wrappers.flakeModules.wrappers
  ];
}
