{
  flake.modules.nixos.shell = {
    home-manager.sharedModules = [
      {
        programs.fzf = {
          enable = true;
          enableFishIntegration = false;
        };
      }
    ];
  };
}
