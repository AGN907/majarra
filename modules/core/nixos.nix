{
  aspects,
  inputs,
  lib,
  config,
  self,
  ...
}:
let
  inherit (lib) types mkOption;
  inherit (import ./_utils { inherit lib inputs; }) hostModule hmModule;
in
{
  options = {
    nixosHosts =
      let
        hostType = types.submodule [
          hostModule
          hmModule
          (
            { name, ... }:
            {
              system = lib.mkDefault "x86_64-linux";
              finalPackage = self.nixosConfigurations.${name}.config.system.build.toplevel;

              modules = [
                aspects.base
                {
                  networking.hostName = name;
                }
                inputs.impermanence.nixosModules.impermanence
                {
                  environment.persistence."/persist".enable = lib.mkDefault false;
                }
              ];
            }
          )
        ];
      in
      mkOption {
        type = types.attrsOf hostType;
        default = { };
      };
  };

  config = {
    flake.nixosConfigurations =
      let
        mkHost =
          _hostname: options:
          options.nixpkgs.lib.nixosSystem {
            inherit (options) system modules specialArgs;
          };
      in
      lib.mapAttrs mkHost config.nixosHosts;
  };

}
