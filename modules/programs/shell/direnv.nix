{
  flake.modules.nixos.shell = {
    home-manager.sharedModules = [
      {
        programs.direnv = {
          enable = true;
          enableFishIntegration = true;
          nix-direnv.enable = true;
          silent = true;
          config.global.warn_timeout = 0;
        };
      }
    ];
  };
}
