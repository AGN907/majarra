{
  flake.modules.nixos.scanner = { pkgs, primaryUser, ... }: {
    environment.systemPackages = [ pkgs.simple-scan ];

    hardware.sane = {
      enable = true;
      openFirewall = true;
      extraBackends = [ pkgs.sane-airscan ];
    };

    users.users.${primaryUser}.extraGroups = [
      "scanner"
    ];
  };
}
