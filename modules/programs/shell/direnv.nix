{
  flake.modules.nixos.shell = {
    home-manager.sharedModules = [
      {
        programs.direnv = {
          enable = true;
          nix-direnv.enable = true;
          enableFishIntegration = true;
          enableGitIntegration = true;
          silent = true;
          config.global.warn_timeout = 0;
        };

        persist.directories = [
          ".local/share/direnv"
        ];
      }
    ];
  };
}
