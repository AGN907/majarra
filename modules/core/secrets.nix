{ inputs, ... }:
{
  flake-file.inputs.sops-nix = {
    url = "github:Mic92/sops-nix";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  flake.modules.nixos.secrets = { pkgs, ... }: {
    imports = [ inputs.sops-nix.nixosModules.sops ];

    sops = {
      defaultSopsFile = ../../secrets.yaml;
      age.sshKeyFile = "/persist/etc/ssh/ssh_host_ed25519_key";

      secrets.rclone = { };
    };

    home-manager.sharedModules =
      let
        ageKeyFile = "/persist/home/agn/.config/sops/age/keys.txt";
      in
      [
        {
          imports = [ inputs.sops-nix.homeManagerModules.sops ];

          sops = {
            defaultSopsFile = ../../secrets.yaml;
            age.keyFile = ageKeyFile;
          };

          home.packages = [
            pkgs.sops
            pkgs.age
            pkgs.pinentry-qt
          ];
          home.sessionVariables = {
            SOPS_AGE_KEY_FILE = ageKeyFile;
            SSH_AUTH_SOCK = "$XDG_RUNTIME_DIR/rbw/ssh-agent-socket";
          };

          programs.rbw.enable = true;
          persist.directories = [
            ".config/rbw"
            ".local/share/rbw"
          ];
        }
      ];
  };
}
