{ inputs, ... }:
{
  flake-file.inputs.nix-index-database = {
    url = "github:nix-community/nix-index-database";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  flake.modules.nixos.core = {
    imports = [ inputs.nix-index-database.nixosModules.default ];

    nix = {
      settings = {
        experimental-features = [
          "nix-command"
          "flakes"
        ];
        substituters = [
          "https://cache.nixos.org"
          "https://nix-community.cachix.org"
        ];
        trusted-public-keys = [
          "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        ];
        trusted-users = [
          "@wheel"
          "root"
        ];
        auto-optimise-store = true;
        warn-dirty = false;
      };
    };

    programs = {
      nix-ld.enable = true;
      direnv = {
        enable = true;
        enableFishIntegration = true;
        nix-direnv.enable = true;
        silent = true;
        settings.global.warn_timeout = 0;
      };
      nh = {
        clean = {
          dates = "05:00";
          enable = true;
          extraArgs = "--keep 5 --keep-since 8d";
        };
        enable = true;
        flake = "/home/agn/majarra";
      };
      nix-index = {
        enable = true;
      };
      nix-index-database = {
        comma = {
          enable = true;
        };
      };
    };

    xdg.directories.enable = true;
  };
}
