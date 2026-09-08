{
  nawa.services._.printing.nixos =
    { pkgs, ... }:
    {
      environment.systemPackages = [ pkgs.simple-scan ];
      services.printing = {
        enable = true;
        drivers = with pkgs; [
          gutenprint
        ];
      };
      services.avahi = {
        enable = true;
        nssmdns4 = true;
        openFirewall = true;
      };
      hardware.sane.enable = true;
      hardware.sane.extraBackends = [ pkgs.sane-airscan ];
      services.udev.packages = [ pkgs.sane-airscan ];

      users.users.agn.extraGroups = [
        "scanner"
        "lp"
      ];
    };
}
