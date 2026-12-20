{ lib, ... }:
{
  flake.modules.nixos.xdg = {
    xdg.directories.enable = true;

    home-manager.sharedModules = [
      (
        { config, pkgs, ... }:
        let
          home = config.home.homeDirectory;
        in
        {

          xdg = {
            enable = true;
            userDirs = {
              enable = true;
              createDirectories = true;
              setSessionVariables = true;
              extraConfig = {
                SCREENSHOTS = "${home}/Pictures/Screeshots";
                NOTES = "${home}/Notes";
                CODE = "${home}/Code";
              };
            }
            // (lib.mapAttrs (_: folderName: "${home}/${folderName}") {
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
        }
      )
    ];
  };
}
