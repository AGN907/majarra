{ lib, ... }:
{
  flake.modules.nixos.xdg = {
    xdg.directories.enable = true;

    home-manager.sharedModules = [
      ({ config, pkgs, ... }: {
        xdg = {
          enable = true;
          userDirs = {
            enable = true;
            createDirectories = true;
            setSessionVariables = true;
            extraConfig.SCREENSHOTS = "${config.home.homeDirectory}/Pictures/Screeshots";
          }
          // (lib.mapAttrs (_: folderName: "${config.home.homeDirectory}/${folderName}") {
            desktop = "Desktop";
            documents = "Documents";
            download = "Downloads";
            music = "Music";
            pictures = "Pictures";
            publicShare = "Public";
            templates = "Templates";
            videos = "Videos";
          });
          mimeApps.enable = pkgs.stdenv.hostPlatform.isLinux;
        };
      })
    ];
  };
}
