{
  flake.modules.nixos.immich =
    { config, ... }:
    {
      sops.secrets."restic/immich" = { };

      services.restic.backups.immich = {
        initialize = true;

        repository = "rclone:gdrive-immich:immich-backups";

        passwordFile = config.sops.secrets."restic/immich".path;
        rcloneConfigFile = config.sops.secrets.rclone.path;

        paths = [
          config.services.immich.mediaLocation
        ];

        exclude = [
          "${config.services.immich.mediaLocation}/thumbs/**"
          "${config.services.immich.mediaLocation}/encoded-video/**"
        ];

        pruneOpts = [
          "--keep-daily 7"
          "--keep-weekly 4"
          "--keep-monthly 3"
        ];
        extraBackupArgs = [ "--compression max" ];
      };

      services.immich = {
        enable = true;
        host = "0.0.0.0";
        port = 2283;
        openFirewall = true;
        mediaLocation = "/srv/immich";
      };

      systemd.tmpfiles.rules = [
        "d ${config.services.immich.mediaLocation} 2750 ${config.services.immich.user} ${config.services.immich.group} - -"
      ];

      environment.persistence."/persist".directories = [
        "/srv/immich"
        "/var/lib/postgresql/"
      ];
    };
}
