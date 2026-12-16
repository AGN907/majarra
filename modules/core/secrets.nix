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

  flake.modules.nixos.core = {
    imports = [ inputs.sops-nix.nixosModules.sops ];

    sops = sops_config;
  };

  flake.modules.homeManager.core = { pkgs, ... }: {
    imports = [ inputs.sops-nix.homeManagerModules.sops ];

    home.sessionVariables = {
      SSH_AUTH_SOCK = "$XDG_RUNTIME_DIR/rbw/ssh-agent-socket";
    };

    sops = sops_config;

    home.sessionVariables.SOPS_AGE_KEY_FILE = sops_config.age.keyFile;

    home.packages = [
      pkgs.sops
      pkgs.age
      pkgs.pinentry-qt
    ];

    programs.rbw.enable = true;
  };
}
