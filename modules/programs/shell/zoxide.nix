{
  flake.modules.nixos.shell = {
    home-manager.sharedModules = [
      {
        programs.zoxide = {
          enable = true;
          enableFishIntegration = true;
        };
        programs.fish.shellAbbrs = {
          cd = "z";
          cdi = "zi";
        };
      }
    ];
  };
}
