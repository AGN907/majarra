{
  flake.modules.homeManager.wayland = { pkgs, ... }: {
    home.packages = [ pkgs.wl-clipboard-rs ];
  };
}
