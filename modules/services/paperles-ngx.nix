let
  dataDir = "/var/lib/paperless";
  sharedRoot = "/srv/paperless";
  mediaGroup = "media";
in
{
  flake.modules.nixos.paperless-ngx =
    { config, ... }:
    {
      sops.secrets."paperless/admin_password" = {
        owner = "paperless";
      };
      sops.secrets."restic/paperless" = { };

      networking.firewall.allowedTCPPorts = [ 28981 ];

      services.restic.backups.paperless-ngx = {
        initialize = true;

        repository = "rclone:gdrive:paperless-backups";

        passwordFile = config.sops.secrets."restic/paperless".path;
        rcloneConfigFile = config.sops.secrets.rclone.path;

        paths = [ config.services.paperless.exporter.directory ];

        pruneOpts = [
          "--keep-daily 7"
          "--keep-weekly 4"
          "--keep-monthly 3"
        ];
      };

      services.paperless = {
        enable = true;
        address = "0.0.0.0";

        dataDir = dataDir;
        mediaDir = "${sharedRoot}/media";
        consumptionDir = "${sharedRoot}/consume";

        exporter = {
          enable = true;
          directory = "${sharedRoot}/export";
          onCalendar = "20:30:00";
          settings = {
            compare-checksums = true;
            delete = true;
            no-progress-bar = true;
            no-archive = true;
            no-thumbnail = true;
          };
        };
        settings = {
          PAPERLESS_TIME_ZONE = "Asia/Riyadh";
          PAPERLESS_OCR_LANGUAGE = "ara+eng";
          PAPERLESS_CONSUMER_RECURSIVE = true;
          PAPERLESS_CONSUMER_IGNORE_PATTERN = [
            ".DS_STORE/*"
            "desktop.ini"
            "Thumbs.db"
          ];
          PAPERLESS_FILENAME_FORMAT = "{{document_type}}/{{correspondent}}/{{created_year}}/{{created_year}}{{created_month}}{{created_day}}_{{title}}";
        };
      };

      systemd.tmpfiles.rules = [
        # Shared root & directories under /srv/paperless
        "d ${sharedRoot} 2750 ${config.services.paperless.user} ${mediaGroup} -"
        "d ${sharedRoot}/media 2770 ${config.services.paperless.user} ${mediaGroup} -"
        "d ${sharedRoot}/consume 2770 ${config.services.paperless.user} ${mediaGroup} -"
        "d ${sharedRoot}/export 2770 ${config.services.paperless.user} ${mediaGroup} -"

        # State/data directory (DB, index, etc.)
        "d ${dataDir} 0750 ${config.services.paperless.user} ${config.services.paperless.user} -"
      ];

      environment.persistence."/persist".directories = [
        dataDir
        sharedRoot
      ];
    };
}
