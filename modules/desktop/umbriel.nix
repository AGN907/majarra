{ inputs, ... }: {
  flake-file.inputs.umbriel.url = "git+https://github.com/noctalia-dev/umbriel";

  flake.modules.nixos.umbriel =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      theme = config.stylix;
      colors = config.lib.stylix.colors;
    in
    {
      imports = [ inputs.umbriel.nixosModules.default ];

      environment.systemPackages = [ pkgs.wl-clipboard-rs ];

      programs.umbriel.enable = true;

      home-manager.sharedModules = [
        {
          imports = [ inputs.umbriel.homeModules.default ];
          programs.umbriel = {
            enable = true;
            settings = {
              general = {
                autostart = [
                  "noctalia"
                  "nectarlink-desktop"
                ];
                mod_key = "Super";
                show_cheatsheet = false;
              };
              environment = {
                GTK_THEME = "adw-gtk3";
                QT_QPA_PLATFORMTHEME = "qt6ct";
              };
              appearance = {
                prefer_no_csd = true;
                drag_opacity = 0.75;
                border_width = 1;
                blur = {
                  enabled = true;
                  optimized = true;
                  passes = 3;
                  radius = 3;
                  noise = 0.02;
                  brightness = 0.9;
                  contrast = 0.9;
                  saturation = 1.1;
                };
              };
              colors = with colors.withHashtag; {
                border = {
                  focused = base0D;
                  unfocused = base03;
                };
                background = base00;
                text_primary = base05;
                text_muted = base05;
                accent_primary = base0C;
                accent_secondary = base0E;
                warning = base0A;
                error = base08;
              };
              animation = {
                enabled = true;
                duration_ms = 250;
                curve = "easeout";

                windows_in = {
                  enabled = true;
                  curve = "spring:1,1900";
                  style = "popin";
                  scale = 0.85;
                };
                windows_out = {
                  enabled = true;
                  curve = "spring:1,900";
                  style = "fade";
                  scale = 0.8;
                };
                windows_move = {
                  enabled = true;
                  curve = "spring:1,4400";
                };
                workspaces = {
                  enabled = true;
                  curve = "spring:1,800";
                };
                overview = {
                  enabled = true;
                  curve = "spring:1,800";
                  workspace_curve = "spring:1,1000";
                };
                border = {
                  enabled = true;
                  curve = "spring:1,600";
                };
              };
              layout = {
                mode = "scrolling";
                gap = 5;
                extent_presets = [
                  0.25
                  0.50
                  0.75
                  1
                ];
              };
              input = {
                keyboard = {
                  layout = "us,ara";
                  options = "grp:alt_shift_toggle";
                };
                cursor = {
                  theme = theme.cursor.name;
                  size = theme.cursor.size;
                  hardware_cursor = false;
                  follows_focus = true;
                };
              };
              keybinds =
                let
                  termExec = cmd: "spawn wezterm ${cmd}";
                in
                {
                  # Session
                  "Mod+Q" = "window-close";
                  "Alt+F4" = "session-quit";

                  # Noctalia
                  "Mod+Comma" = "spawn noctalia msg settings-toggle";
                  "Mod+S" = "spawn noctalia msg screenshot-region";
                  "Mod+Shift+S" = "spawn noctalia msg screenshot-fullscreen";
                  "Mod+N" = "spawn noctalia msg panel-toggle control-center notifications";
                  "Mod+Shift+N" = "spawn noctalia msg notification-dnd-toggle";
                  "Mod+Escape" = "spawn noctalia msg panel-toggle session";
                  "Mod+Apostrophe" = "spawn noctalia msg panel-toggle wallpaper";
                  "Mod+Shift+Apostrophe" = "spawn noctalia msg panel-toggle noctalia/wallhaven:browser";

                  # Apps
                  "Mod" = "spawn vicinae toggle";
                  "Mod+Return" = "spawn wezterm";
                  "Mod+E" = "spawn ${termExec "yazi"}";
                  "Mod+V" = "spawn vicinae vicinae://launch/clipboard/history";
                  "Mod+W" = "spawn zen-beta";

                  # Windows and workspaces
                  "Mod+H" = "window-focus-left";
                  "Mod+K" = "window-focus-or-workspace-up";
                  "Mod+J" = "window-focus-or-workspace-down";
                  "Mod+L" = "window-focus-right";

                  "Mod+Shift+H" = "column-move-left";
                  "Mod+Shift+K" = "window-move-up";
                  "Mod+Shift+J" = "window-move-down";
                  "Mod+Shift+L" = "column-move-right";

                  "Mod+T" = {
                    action = "window-toggle-floating";
                    repeat = false;
                  };
                  "Mod+Shift+T" = {
                    action = "window-focus-switch-floating";
                    repeat = false;
                  };
                  "Mod+P" = {
                    action = "window-toggle-pinned";
                    repeat = false;
                  };
                  "Mod+M" = {
                    action = "window-toggle-maximize-to-edges";
                    repeat = false;
                  };
                  "Mod+R" = "window-cycle-primary-extent";
                  "Mod+Shift+R" = "window-cycle-secondary-extent";
                  "Mod+O" = "overview-toggle";
                  "Mod+C" = "column-center";
                  "Mod+Shift+C" = "window-center";
                  "Mod+F" = "window-toggle-maximize";
                  "Mod+Ctrl+F" = "window-toggle-fullscreen";
                  "Mod+Alt+F" = "window-toggle-windowed-fullscreen";
                  "Mod+Minus" = "window-modify-primary-extent -0.02";
                  "Mod+Equal" = "window-modify-primary-extent +0.02";
                  "Mod+BracketLeft" = "window-consume-left";
                  "Mod+BracketRight" = "window-consume-right";

                  # Volume
                  "XF86AudioRaiseVolume" = "spawn noctalia msg volume-up";
                  "XF86AudioLowerVolume" = "spawn noctalia msg volume-down";
                  "Mod+XF86AudioMute" = "spawn noctalia msg volume-mute";

                  # Media playback
                  "XF86AudioPlay" = "spawn noctalia msg media toggle";
                  "XF86AudioNext" = "spawn noctalia msg media next";
                  "XF86AudioPrev" = "spawn noctalia msg media previous";

                  # Brightness
                  "XF86MonBrightnessUp" = "spawn noctalia msg brightness-up";
                  "XF86MonBrightnessDown" = "spawn noctalia msg brightness-down";

                  "Mod+WheelDown" = "window-focus-or-workspace-down";
                  "Mod+WheelUp" = "window-focus-or-workspace-up";
                }
                # Numeric Workspace Navigation
                // builtins.foldl' (acc: elem: acc // elem) { } (
                  map (i: {
                    "Mod+${toString i}" = "workspace-switch --index ${toString i}";
                    "Mod+Shift+${toString i}" = "window-move-to-workspace --index ${toString i}";
                  }) (lib.genList (x: x + 1) 9)
                );
              window_rule = [
                {
                  blur = true;
                  blur_optimized = true;
                }
                {
                  match.app_id = "^(org.wezfurlong.wezterm)$";
                  default_scrolling_extent = 0.50;
                }
                {
                  match.app_id = "^(zen-beta)$";
                  default_scrolling_extent = 0.75;
                }
                {
                  match.app_id = "^(xdg-desktop-portal|org\\.pulseaudio\\.pavucontrol|localsend_app)$";
                  default_floating = true;
                }
                {
                  match.title = "^(Open File|Select|Choose a wallpaper|Open Folder|Save As|Library|Choose Where to Download|File Operation Progress|Rename|Copy Files|Move Files|Search Files|Settings)";
                  default_floating = true;
                }
                {
                  match.app_id = "^dev.noctalia.Noctalia$";
                  default_floating = true;
                  default_floating_size_px = {
                    width = 1020;
                    height = 900;
                  };
                  blur_popups = false;
                }
                {
                  match.app_id = "^dev.noctalia.UmbrielSharePicker$";
                  default_floating = true;
                  default_floating_size_px = {
                    width = 800;
                    height = 600;
                  };
                }
                {
                  match.title = "^(vi|vim)$";
                  opacity = 0.97;
                }
                {
                  match.is_focused = false;
                  opacity = 0.85;
                }
                {
                  match.is_alone = true;
                  default_maximize = true;
                }
              ];
              layer_rule = [
                {
                  match.namespace = "^noctalia-(bar-[^\"]+|notification|dock|panel|attached-panel|osd|desktop-widget-[^\"]*)$";
                  blur = true;
                  blur_ignore_alpha = 0.5;
                  blur_popups = true;
                }
              ];
            };
          };
        }
      ];
    };
}
