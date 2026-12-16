{
  flake.modules.homeManager.dev = { pkgs, ... }: {
    programs = {
      zoxide = {
        enable = true;
        enableFishIntegration = true;
      };

      btop = {
        enable = true;
        settings.vim_keys = true;
      };

      imv.enable = true;

      eza = {
        enable = true;
        enableFishIntegration = true;
        git = true;
        colors = "always";
        icons = "always";
      };

      bat = {
        enable = true;
        config = {
          color = "always";
        };
        extraPackages = with pkgs.bat-extras; [
          batdiff
          batgrep
        ];
      };
      fzf = {
        enable = true;
        enableFishIntegration = false;
      };
      tealdeer = {
        enable = true;
        settings.updates.auto_update = true;
      };
    };
  };
}
