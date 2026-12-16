{ lib, inputs }:
let
  inherit (lib) mkOption types;
in
{ config, ... }:
{
  options = {
    system = mkOption {
      type = types.str;
    };

    unstable = mkOption {
      type = types.bool;
    };

    modules = mkOption {
      type = with types; listOf deferredModule;
      default = [ ];
    };

    tags = mkOption {
      type = with types; listOf str;
      default = [ ];
    };

    primaryUser = mkOption {
      type = types.str;
      default = "agn";
    };

    specialArgs = mkOption {
      type = with types; attrsOf anything;
      default = { };
    };

    nixpkgs = mkOption {
      type = types.pathInStore;
    };

    finalPackage = mkOption {
      type = types.package;
    };
  };

  config = {
    nixpkgs = if config.unstable then inputs.nixpkgs else inputs.nixpkgs-stable;
    specialArgs = {
      inherit inputs;
      inherit (config) primaryUser;
    };
  };
}
