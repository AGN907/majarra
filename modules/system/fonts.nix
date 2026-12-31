{
  flake.modules.nixos.fonts = { pkgs, ... }: {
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

    home-manager.sharedModules = [
      {
        home.packages = with pkgs; [
          maple-mono.NF
        ];
      }
    ];
  };
}
