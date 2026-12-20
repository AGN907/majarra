{ config, ... }:
let
  inherit (config.flake.lib) mime;
in
{
  flake.modules.nixos.zathura = {
    home-manager.sharedModules = [
      {

        programs.zathura = {
          enable = true;
          options = {
            window-title-home-tilde = true;
            window-title-basename = true;
          };
        };

        xdg.mimeApps = mime.defaultFor "org.pwmt.zathura.desktop" mime.types.pdf;
      }
    ];
  };
}
