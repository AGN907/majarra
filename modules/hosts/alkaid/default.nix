{
  aspects,
  inputs,
  ...
}:
{
  nixosHosts.alkaid = {
    unstable = true;

    modules = with aspects; [
      inputs.disko.nixosModules.disko
      # Profiles
      gui
      terminal

      # Standalone aspects
      avahi
      # grimmory
      # immich
      impermanence
      # nectarlink
      # paperless-ngx
      printer
      scanner
      syncthing
      vlc

      ./_disks.nix
      {
        hardware.facter.reportPath = ./facter.json;

        boot.loader = {
          systemd-boot = {
            enable = true;
            configurationLimit = 10;
          };
          efi.canTouchEfiVariables = true;
        };
        boot.initrd.systemd = {
          services.rollback = {
            description = "Rollback BTRFS /root subvolume to blank snapshot";
            wantedBy = [ "initrd.target" ];
            requires = [ "systemd-cryptsetup@crypted.service" ];
            after = [ "systemd-cryptsetup@crypted.service" ];
            before = [ "sysroot.mount" ];
            unitConfig.DefaultDependencies = "no";
            serviceConfig = {
              Type = "oneshot";
              RemainAfterExit = true;
            };
            script = ''
              set -euo pipefail

              mkdir -p /mnt
              mount -o subvol=/,compress=zstd,noatime /dev/mapper/crypted /mnt

              delete_subvolume_recursively() {
                local subvol="$1"
                [ -e "$subvol" ] || return 0
                local child
                while IFS= read -r -d "" child; do
                  delete_subvolume_recursively "$child"
                done < <(find "$subvol" -xdev -mindepth 1 -maxdepth 1 -print0)
                btrfs subvolume delete "$subvol" 2>/dev/null || rm -rf "$subvol"
              }

              if [ -e /mnt/root ]; then
                mkdir -p /mnt/old_roots
                timestamp=$(date --date="@$(stat -c %Y /mnt/root)" "+%Y-%m-%d_%H:%M:%S")
                mv /mnt/root "/mnt/old_roots/$timestamp"
              fi

              # Prune old roots older than 30 days so /dev/vda doesn't fill up
              if [ -d /mnt/old_roots ]; then
                while IFS= read -r -d "" old; do
                  delete_subvolume_recursively "$old"
                done < <(find /mnt/old_roots -maxdepth 1 -mindepth 1 -mtime +30 -print0)
              fi

              if [ ! -e /mnt/root-blank ]; then
                echo "ERROR: /mnt/root-blank missing; creating empty /root subvolume instead." >&2
                btrfs subvolume create /mnt/root
              else
                btrfs subvolume snapshot /mnt/root-blank /mnt/root
              fi

              umount /mnt
            '';
          };
        };
        system.stateVersion = "26.05";
      }
    ];

    hmModules = [ { home.stateVersion = "26.05"; } ];
  };

}
