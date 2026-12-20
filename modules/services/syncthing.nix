{
  flake.modules.nixos.syncthing =
    { config, ... }:
    let
      host = config.networking.hostName;
      syncthingCertSecret = "syncthing/${host}/cert.pem";
      syncthingKeySecret = "syncthing/${host}/key.pem";
    in
    {
      # Don't create default ~/Sync folder.  See https://wiki.nixos.org/wiki/Syncthing
      systemd.services.syncthing.environment.STNODEFAULTFOLDER = "true";

      home-manager.sharedModules = [
        (
          { config, ... }:
          {
            sops.secrets.${syncthingCertSecret} = { };
            sops.secrets.${syncthingKeySecret} = { };

            services.syncthing = {
              enable = true;
              overrideDevices = true;
              overrideFolders = true;
              cert = config.sops.secrets.${syncthingCertSecret}.path;
              key = config.sops.secrets.${syncthingKeySecret}.path;
              settings = {
                devices = {
                  alioth = {
                    id = "V767LGL-TYBFAHA-GYV3MJ7-KCFWV2F-SJ5DASJ-PZHUCCM-EBQFLER-6V3QKAP";
                    autoAcceptFolders = true;
                  };
                };
                folders = {
                  "${config.xdg.userDirs.documents}/second-brain" = {
                    id = "n2uey-f9lgk";
                    devices = [ "alioth" ];
                    ignorePatterns = [ ".zk" ];
                  };
                  "${config.xdg.userDirs.music}" = {
                    id = "music";
                    devices = [ "alioth" ];
                  };
                };
              };
            };
          }
        )
      ];
    };
}
