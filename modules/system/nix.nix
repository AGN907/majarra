{
  flake.modules.nixos.nix = {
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
      nh = {
        enable = true;
        flake = "/home/agn/majarra";
        clean = {
          enable = true;
          dates = "weekly";
          extraArgs = "--keep 5 --keep-since 8d";
        };
      };
    };
  };
}
