{ inputs, ... }:
{
  flake-file.inputs.nix-index-database = {
    url = "github:nix-community/nix-index-database";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  flake.modules.nixos.nix-index = {
    imports = [ inputs.nix-index-database.nixosModules.default ];

    programs.nix-index = {
      enable = true;
      enableFishIntegration = true;

    };
    programs.nix-index-database.comma.enable = true;

  };
}
