{
  flake.modules.nixos.atuin = { primaryUser, config, ... }: {
    sops.secrets.atuin_key = {
      owner = primaryUser;
    };

    home-manager.sharedModules = [
      {
        programs.atuin = {
          enable = true;
          flags = [ "--disable-up-arrow" ];
          enableFishIntegration = true;
          forceOverwriteSettings = true;
          settings = {
            dialect = "uk";
            sync_address = "https://api.atuin.sh";
            sync_frequency = "2h";
            enter_accept = true;
            key_path = config.sops.secrets.atuin_key.path;
            keymap-mode = "vim-normal";
            show_help = true;
            stats = {
              common_subcommands = [
                "cargo"
                "composer"
                "docker"
                "git"
                "npm"
                "pnpm"
                "systemctl"
                "zellij"
              ];
              ignored_commands = [
                "cd"
                "z"
                "ls"
                "vi"
              ];
            };
            sync.records = true;
            search.filters = [
              "global"
              "host"
              "session"
              "workspace"
              "directory"
            ];
            dotfiles.enabled = false;
          };
        };

        persist.directories = [
          ".atuin"
        ];
      }
    ];
  };
}
