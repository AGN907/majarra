{
  flake.modules.nixos.printer =
    { pkgs, primaryUser, ... }:
    {
      services.printing = {
        drivers = with pkgs; [
          gutenprint
        ];
        enable = true;
      };

      users.users.${primaryUser}.extraGroups = [
        "lp"
      ];

      environment.persistence."/persist".directories = [
        "/var/cache/cups"
      ];
    };
}
