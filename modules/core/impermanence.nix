{
  flake.modules.nixos.impermanence =
    { config, lib, ... }:
    let
      users = lib.filterAttrs (
        _: u: (u ? persist) && ((u.persist.directories or [ ]) != [ ] || (u.persist.files or [ ]) != [ ])
      ) config.home-manager.users;
    in
    {
      environment.persistence."/persist" = {
        enable = true;
        hideMounts = true;

        directories = [
          "/var/log"
          "/var/lib/nixos"
          "/var/lib/systemd/coredump"
          "/var/lib/systemd/timers"

          "/var/db/sudo/lectured"
        ];

        files = [
          "/etc/machine-id"

          "/etc/ssh/ssh_host_ed25519_key"
          "/etc/ssh/ssh_host_ed25519_key.pub"
          "/etc/ssh/ssh_host_rsa_key"
          "/etc/ssh/ssh_host_rsa_key.pub"
        ];
      };

      home-manager.sharedModules = [
        {
          options = {
            persist = {
              directories = lib.mkOption {
                type = lib.types.listOf lib.types.str;
                default = [ ];
                description = "Directories (relative to $HOME) to keep across reboots";
              };
              files = lib.mkOption {
                type = lib.types.listOf lib.types.str;
                default = [ ];
                description = "Files (relative to $HOME) to keep across reboots";
              };
            };
          };
        }
        {

          persist = {
            directories = [
              "majarra" # This flake
              "Notes"
              "Projects"
              "Documents"
              "Downloads"
              "Pictures"
              "Music"
              "Videos"
            ];
            files = [
              ".config/sops/age/keys.txt"
              ".ssh/known_hosts"
            ];
          };
        }
      ];

      environment.persistence."/persist".users = lib.mapAttrs (_: u: {
        directories = u.persist.directories or [ ];
        files = u.persist.files or [ ];
      }) users;
    };
}
