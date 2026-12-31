{

  flake.modules.nixos.git =
    { primaryUser, config, ... }:
    {
      sops.secrets.git = {
        owner = primaryUser;
      };

      home-manager.sharedModules = [
        {

          programs = {
            git = {
              enable = true;
              includes = [
                { inherit (config.sops.secrets.git) path; }
              ];
              signing = {
                format = "ssh";
                signByDefault = true;
              };
              settings = {
                init.defaultBranch = "main";
                pull.rebase = true;
              };
            };
            delta = {
              enable = true;
              enableGitIntegration = true;
            };
            difftastic = {
              enable = true;
            };
            lazygit = {
              enable = true;
              settings = {
                git = {
                  overrideGpg = true;
                  diffRenderers = [
                    {
                      command = "delta --dark --paging=never";
                    }
                    {
                      command = "difft --color=always";
                      type = "extDiff";
                    }
                  ];
                };
              };
            };
          };

          persist.files = [
            ".local/state/lazygit/state.yml"
          ];
        }
      ];
    };
}
