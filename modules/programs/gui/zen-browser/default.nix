{
  inputs,
  config,
  ...
}:
let
  inherit (config.flake.lib) mime;
in
{
  flake-file.inputs.zen-browser = {
    url = "github:0xc000022070/zen-browser-flake";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  flake.modules.nixos.zen-browser =
    {
      pkgs,
      ...
    }:
    {
      home-manager.sharedModules = [
        {
          imports = [
            inputs.zen-browser.homeModules.beta
          ];
          stylix.targets.zen-browser.profileNames = [ "default" ];

          programs.zen-browser = {
            enable = true;
            setAsDefaultBrowser = true;
            enablePrivateDesktopEntry = true;
            env = {
              GTK_THEME = "adw-gtk3-dark";
            };
            policies = import ./_polices.nix;
            profiles.default = import ./_profile-default.nix { inherit pkgs; };
          };

          xdg.mimeApps = mime.defaultFor "zen-beta.desktop" mime.types.browser;

          persist.directories = [
            ".config/zen/default"
          ];
        }
      ];
    };

}
