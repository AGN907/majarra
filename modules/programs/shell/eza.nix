{
  flake.modules.nixos.shell = {
    home-manager.sharedModules = [
      {
        programs.eza = {
          enable = true;
          enableFishIntegration = true;
          git = true;
          colors = "always";
          icons = "always";
        };

        programs.fish.shellAbbrs = {
          ls = "eza";
          la = "eza -a";
          lla = "eza -la";
          tree = "eza --tree";
        };
      }
    ];
  };
}
