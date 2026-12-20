{
  inputs,
  ...
}:
{
  flake-file.inputs.yazi.url = "github:sxyazi/yazi";

  flake.modules.nixos.yazi =
    { pkgs, ... }:
    {
      nixpkgs.overlays = [ inputs.yazi.overlays.default ];
      nix.settings = {
        substituters = [ "https://yazi.cachix.org" ];
        trusted-public-keys = [ "yazi.cachix.org-1:Dcdz63NZKfvUCbDGngQDAZq6kOroIrFoyO064uvLh8k=" ];
      };

      home-manager.sharedModules = [
        {
          home.packages = with pkgs; [
            file
            trash-cli
            ouch
            mediainfo
          ];

          programs.yazi = {
            enable = true;
            package = pkgs.yazi;
            enableFishIntegration = true;
            shellWrapperName = "y";
            initLua = ''
              require("recycle-bin"):setup()
            '';
            plugins = with pkgs.yaziPlugins; {
              inherit
                ouch
                mediainfo
                smart-paste
                recycle-bin
                ;
            };
            settings = {
              mgr.mouse_events = [ ];
              plugin = {
                prepend_loaders = [
                  {
                    mime = "{audio,video,image/*}";
                    run = "mediainfo";
                  }
                ];
                prepend_previewers = [
                  {
                    mime = "application/{*zip,tar,bzip2,7z*,rar,xz,zstd,java-archive}";
                    run = "ouch --show-file-icons";
                  }
                  {
                    mime = "{audio,video,image/*}";
                    run = "mediainfo";
                  }
                ];
              };
              tasks.image_alloc = 1073741824; # 1G
            };
            keymap = {
              mgr = {
                prepend_keymap = [
                  {
                    on = [
                      "R"
                      "b"
                    ];
                    run = "plugin recycle-bin";
                    desc = "Open Recycle Bin menu";
                  }
                  {
                    on = "!";
                    run = ''shell "$SHELL" --block'';
                    desc = "Open shell here";
                  }
                  {
                    on = [ "C" ];
                    run = "plugin ouch";
                    desc = "Compress with ouch";
                  }
                  {
                    on = "p";
                    run = "plugin smart-paste";
                    desc = "Paste into the hovered directory or CWD";
                  }
                ];
              };
              input.prepend_keymap = [
                {
                  on = "<Esc>";
                  run = "close";
                  desc = "Cancel input";
                }
              ];
            };
          };
        }
      ];
    };
}
