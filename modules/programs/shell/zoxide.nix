{
  flake.modules.homeManager.shell = {
    programs.zoxide = {
      enable = true;
      enableFishIntegration = true;
    };
    programs.fish.shellAbbrs = {
      cd = "z";
      cdi = "zi";
    };
  };
}
