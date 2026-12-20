{ inputs, ... }:
let
  sops_config = {
    defaultSopsFile = ../../secrets.yaml;
    defaultSopsFormat = "yaml";
    age.keyFile = "/home/agn/.config/sops/age/keys.txt";

    secrets.rclone = { };
  };
in
{
  flake-file.inputs.sops-nix = {
    url = "github:Mic92/sops-nix";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  flake.modules.nixos.secrets = { pkgs, ... }: {
    imports = [ inputs.sops-nix.nixosModules.sops ];

    sops = sops_config;

    home-manager.sharedModules = [
      {
        imports = [ inputs.sops-nix.homeManagerModules.sops ];

        sops = sops_config;

        home.packages = [
          pkgs.sops
          pkgs.age
          pkgs.pinentry-qt
        ];
        home.sessionVariables = {
          SOPS_AGE_KEY_FILE = sops_config.age.keyFile;
          SSH_AUTH_SOCK = "$XDG_RUNTIME_DIR/rbw/ssh-agent-socket";
        };

        programs.rbw.enable = true;
      }
    ];
  };
}
