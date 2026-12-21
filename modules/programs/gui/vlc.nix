{ config, ... }:
let
  inherit (config.flake.lib) mime;
in
{
  flake.modules.nixos.vlc = {
    home-manager.sharedModules = [
      ({ pkgs, ... }: {
        home.packages = [ pkgs.vlc ];

        xdg.mimeApps = mime.defaultFor "org.videolan.VLC.desktop" (mime.types.video ++ mime.types.audio);
      })
    ];
  };
}
