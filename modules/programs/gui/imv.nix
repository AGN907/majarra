{ config, ... }:
let
  inherit (config.flake.lib) mime;
in
{
  flake.modules.nixos.imv = {
    home-manager.sharedModules = [
      ({ pkgs, ... }: {
        home.packages = [ pkgs.imv ];

        xdg.mimeApps = mime.defaultFor "io.github.imv.desktop" mime.types.image;
      })
    ];
  };
}
