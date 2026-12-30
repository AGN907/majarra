let
  dataDir = "/srv/books";
  mediaGroup = "media";
in
{
  flake.modules.nixos.stump = { config, ... }: {
    sops.secrets."restic/stump" = { };

    services.stump = {
      enable = true;
      openFirewall = true;
      ip = "0.0.0.0";
      environment = {
        STUMP_ENABLE_KOREADER_SYNC = "true";
      };
    };

    users.users.stump.extraGroups = [ "media" ];

    services.restic.backups.stump = {
      initialize = true;
      repository = "rclone:gdrive:stump-backups";

      passwordFile = config.sops.secrets."restic/stump".path;
      rcloneConfigFile = config.sops.secrets.rclone.path;

      paths = [
        dataDir
        "/var/lib/stump"
      ];

      exclude = [
        "/var/lib/stump/cache"
        "/var/lib/stump/Stump.log"
      ];

      pruneOpts = [
        "--keep-daily 7"
        "--keep-weekly 4"
        "--keep-monthly 3"
      ];
    };

    systemd.tmpfiles.rules = [
      "d ${dataDir} 2770 ${config.services.stump.user} ${mediaGroup} -"
      "d ${dataDir}/my-books 2770 ${config.services.stump.user} ${mediaGroup} -"
      "d ${dataDir}/manga 2770 ${config.services.stump.user} ${mediaGroup} -"
      "d ${dataDir}/novels 2770 ${config.services.stump.user} ${mediaGroup} -"
      "d ${dataDir}/for-mh 2770 ${config.services.stump.user} ${mediaGroup} -"
    ];

    environment.persistence."/persist".directories = [
      {
        directory = dataDir;
        user = config.services.stump.user;
        group = mediaGroup;
        mode = "2770";
      }
      {
        directory = "/var/lib/stump";
        user = config.services.stump.user;
        group = config.services.stump.group;
        mode = "2770";
      }
    ];
  };
}
