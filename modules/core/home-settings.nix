{ lib, ... }:
{
  flake.modules.homeManager.core =
    {
      config,
      pkgs,
      ...
    }:
    {
      programs.home-manager.enable = true;

      home.sessionVariables = {
        XDG_SCREENSHOTS_DIR = "${config.home.homeDirectory}/pictures/Screeshots";
      };

      xdg = {
        enable = true;
        userDirs = {
          enable = true;
          createDirectories = true;
          setSessionVariables = true;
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
    };
}
