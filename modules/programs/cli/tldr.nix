{
  flake.modules.nixos.tldr = {
    home-manager.sharedModules = [
      {
        programs.tealdeer = {
          enable = true;
          settings.updates.auto_update = true;
        };
      }
    ];
  };
}
