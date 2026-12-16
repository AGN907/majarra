{ lib, inputs }:
{
  hostModule = import ./base.nix { inherit lib inputs; };
  hmModule = import ./home-manager.nix { inherit lib; };
}
