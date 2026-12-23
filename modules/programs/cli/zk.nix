{
  flake.modules.nixos.zk = {
    home-manager.sharedModules = [
      ({ config, ... }: {
        programs.zk = {
          enable = true;
          exportNotebookDir = true;
          settings = {
            notebook.dir = "${config.home.homeDirectory}/Notes";
            note = {
              filename = "{{id}}-{{slug titlel}}";
              id-charset = "alphanum";
              id-length = 4;
              id-case = "lower";
            };
            group.journal = {
              paths = [ "journal/daily" ];
              note = {
                filename = "{{format-date now}}";
                template = "daily.md";
              };
            };
            format.markdown = {
              hashtags = true;
              colon-tags = false;
              link-format = "wiki";
            };
            tool = {
              fzf-preview = "bat -p --color always {-1}";
            };
            filter = {
              recents = "--sort created- --created-after 'last two weeks'";
            };
            alias = {
              # Edit the last modified note.
              edlast = "zk edit --limit 1 --sort modified- $argv";
              # Edit the notes selected interactively among the notes created the last two weeks.
              recent = "zk edit --sort created- --created-after 'last two weeks' --interactive";
              # Show a random note.
              lucky = "zk list --quiet --format full --sort random --limit 1";
              journal = "zk new --no-input '$ZK_NOTEBOOK_DIR/journal/daily'";
              ls = "zk list $argv";
              ed = "zk edit $argv";
              n = "zk new $argv";
              nt = "zk new --title '$argv'";
              wc = "zk list --format '{{word-count}}\t{{title}}' --sort word-count $argv";
              bl = "zk list --link-to $argv";
            };
            lsp.completion = {
              note-label = "{{title-or-path}}";
              # Filter out the completion pop-up using the note title or its path.
              note-filter-text = "{{title}} {{path}}";
              # Show the note filename without extension as detail.
              note-detail = "{{filename-stem}}";
            };

            lsp.diagnostics = {
              # Report titles of wiki-links as hints.
              wiki-title = "hint";
              # Warn for dead links between notes.
              dead-link = "error";
              # Warn when notes link here without backlinks.
              missing-backlink = {
                level = "warning";
                position = "bottom";
              };
            };
          };
        };

        xdg.configFile."zk/templates/default.md".text = ''
          ---
          id: {{id}}
          title: {{title}}
          created: {{format-date now "%Y-%m-%d %H:%M"}}
          modified: {{format-date now "%Y-%m-%d %H:%M"}}
          tags:
          - type/note
          - theme/xyz
          source:
          ---

          # {{title}}

          {{content}}

          # References
        '';

        xdg.configFile."zk/templates/daily.md".text = ''
          ---
          tags: 
          - type/journal
          ---

          # {{format-date now "long"}}
        '';
      })
    ];
  };
}
