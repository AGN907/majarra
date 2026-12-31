{ lib, inputs }:
{
  hostModule = import ./base.nix { inherit lib inputs; };
  hmModule = import ./home-modules.nix { inherit lib; };
}
