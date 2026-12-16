{ lib }:
{ config, ... }:
{
  options.hmModules = lib.mkOption {
    type = with lib.types; listOf deferredModule;
    default = [ ];
  };

  config = {
    modules = [
      (
        { primaryUser, ... }:
        lib.optionalAttrs (config.hmModules != [ ]) {
          home-manager.users.${primaryUser}.imports = config.hmModules;
        }
      )
    ];
  };
}
