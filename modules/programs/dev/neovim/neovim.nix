{
  self,
  inputs,
  config,
  ...
}:
let
  inherit (config.flake.lib) mime;
  editorTypes = mime.types.text ++ mime.types.code;
in
{
  flake-file.inputs = {
    plugins-lze = {
      url = "github:BirdeeHub/lze";
      flake = false;
    };
    plugins-lzextras = {
      url = "github:BirdeeHub/lzextras";
      flake = false;
    };
    plugins-zellij-vim = {
      url = "github:fresh2dev/zellij.vim";
      flake = false;
    };
    plugins-tiny-code-action = {
      url = "github:rachartier/tiny-code-action.nvim";
      flake = false;
    };
    plugins-mini-statuscolumn = {
      url = "github:nvim-mini/mini.statuscolumn";
      flake = false;
    };
  };

  flake.modules.nixos.neovim =
    {
      pkgs,
      ...
    }:
    {

      environment.sessionVariables.EDITOR = "nvim";

      home-manager.sharedModules = [
        {
          home.packages = [
            self.packages.${pkgs.stdenv.hostPlatform.system}.neovim
          ];

          xdg.mimeApps = mime.defaultFor "nvim.desktop" editorTypes;
        }
      ];
    };

  flake.wrappers.neovim = {
    imports = [
      (import ./_nix inputs)
    ];
  };
}
