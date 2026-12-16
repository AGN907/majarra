{
  flake.modules.homeManager.core = { pkgs, ... }: {
    home.packages = with pkgs; [
      maple-mono.NF
    ];
  };

  flake.modules.nixos.core = { pkgs, ... }: {
    fonts = {
      packages = with pkgs; [
        dejavu_fonts
        noto-fonts-color-emoji
      ];
    };
    console = {
      earlySetup = true;
      font = "ter-u32n";
      packages = [ pkgs.terminus_font ];
    };
  };
}
