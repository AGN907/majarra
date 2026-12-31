{
  flake.modules.nixos.users =
    { primaryUser, config, ... }:
    {
      sops.secrets.agn_password.neededForUsers = true;

      users = {
        mutableUsers = false;
        users = {
          root = {
            isSystemUser = true;
          };
          ${primaryUser} = {
            isNormalUser = true;
            extraGroups = [
              "wheel"
              "networkmanager"
            ];

            hashedPasswordFile = config.sops.secrets.agn_password.path;
          };
        };
        groups = {
          media = {
            members = [ primaryUser ];
          };
        };
      };
    };
}
