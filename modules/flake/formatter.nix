{ inputs, ... }:
{
  flake-file.inputs.treefmt-nix.url = "github:numtide/treefmt-nix";

  imports = [
    inputs.treefmt-nix.flakeModule
  ];

  perSystem = {
    treefmt = {
      projectRootFile = ".envrc";
      programs = {
        nixfmt.enable = true;
        deadnix.enable = true;
        nixf-diagnose.enable = true;
      };
      settings.global.excludes = [
        "flake.lock"
        ".envrc"
        "**/.gitignore"
        "*/secrets/*"
      ];
    };
  };
}
