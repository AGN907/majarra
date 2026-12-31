{
  flake.modules.nixos.ssh = {
    services.openssh = {
      enable = true;
      openFirewall = true;
      settings = {
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
        PermitRootLogin = "no";
        MaxAuthTries = 3;
        PerSourcePenalties = "crash:3600s authfail:3600s max:86400s";
      };
      hostKeys = [
        {
          path = "/persist/etc/ssh/ssh_host_ed25519_key";
          type = "ed25519";
        }
        {
          path = "/persist/etc/ssh/ssh_host_rsa_key";
          type = "rsa";
          bits = 4096;
        }
      ];
    };
    users.users =
      let
        alioth = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHOihhPJKc9FqjYxZfodSymca3sWBbDR6PNZo6F45PSw @alioth";
      in
      {
        agn.openssh.authorizedKeys.keys = [
          alioth
        ];
      };
  };
}
