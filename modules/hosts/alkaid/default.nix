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
      grimmory
      immich
      nectarlink
      paperless-ngx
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

        system.stateVersion = "26.05";
      }
    ];

    hmModules = [ { home.stateVersion = "26.05"; } ];
  };

}
