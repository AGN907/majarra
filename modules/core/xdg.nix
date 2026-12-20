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
            extraConfig.SCREENSHOTS = "${config.home.homeDirectory}/pictures/Screeshots";
          }
          // (lib.mapAttrs (_: folderName: "${config.home.homeDirectory}/${folderName}") {
            desktop = "desktop";
            documents = "documents";
            download = "downloads";
            music = "music";
            pictures = "pictures";
            publicShare = "public";
            templates = "templates";
            videos = "videos";
          });
          mimeApps.enable = pkgs.stdenv.hostPlatform.isLinux;
        };
      })
    ];
  };
}
