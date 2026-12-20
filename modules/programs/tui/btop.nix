{
  flake.modules.nixos.btop = {
    home-manager.sharedModules = [
      {
        programs.btop = {
          enable = true;
          settings.vim_keys = true;
        };
      }
    ];
  };
}
