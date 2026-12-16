{
  flake.modules.nixos.core = {
    services.openssh = {
      enable = true;
      openFirewall = true;
      settings.PasswordAuthentication = false;
    };
    users.users =
      let
        agnKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHOihhPJKc9FqjYxZfodSymca3sWBbDR6PNZo6F45PSw @alioth";
      in
      {
        agn.openssh.authorizedKeys.keys = [
          agnKey
        ];
      };
  };
}
