{
  flake.modules.nixos.fish =
    { primaryUser, pkgs, ... }:

    {

      users.users.${primaryUser}.shell = pkgs.fish;
      programs.fish.enable = true;
      home-manager.sharedModules = [
        {
          home.packages = with pkgs.fishPlugins; [
            colored-man-pages
            plugin-sudope
            fzf-fish
            git-abbr
            fifc

            pkgs.bat
          ];
          home.sessionVariables = {
            PAGER = "bat";
            MANPAGER = "bat -plman";
          };
          programs.fish = {
            enable = true;
            interactiveShellInit = "
            set fish_greeting
            fish_vi_key_bindings

            set -Ux fifc_editor vim
            set -U fifc_keybinding \cx
            ";
            shellAbbrs = {
              vim = "nvim";
              cat = "bat";
              rm = "gomi";
              jc = "just --choose";
              tldrf = ''tldr --list | fzf --preview "tldr {1} --color" --preview-window=right,70% | xargs tldr'';
            };
            functions = {
              fish_command_not_found = ''
                if contains $argv[1] $__command_not_found_confirmed_commands
                  or ${pkgs.gum}/bin/gum confirm --selected.background=2 "Run using comma?"
                  if not contains $argv[1] $__command_not_found_confirmed_commands
                    set -ga __fish_run_with_comma_commands $argv[1]
                  end
                  comma -- $argv
                  return 0
                else
                  __fish_default_command_not_found_handler $argv
                end
              '';
            };
          };
        }
      ];
    };
}
