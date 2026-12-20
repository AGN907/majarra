{ config, lib, ... }:
{
  config = {
    _module.args.aspects = lib.mapAttrs (name: module: {
      key = "majarra#aspects.${name}";
      imports = [ module ];
    }) config.flake.modules.nixos;
  };
}
