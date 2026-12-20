{
  flake.modules.nixos.wezterm = { lib, ... }: {
    home-manager.sharedModules = [
      {
        programs.wezterm = {
          enable = true;
          settings = {
            font = lib.mkForce (
              lib.generators.mkLuaInline ''
                wezterm.font_with_fallback {
                        { family = "Maple Mono NF",weight = "Regular", italic = true },
                        }''
            );
            default_cursor_style = "BlinkingBar";
            mux_enable_ssh_agent = false;
            cursor_blink_rate = 300;
            force_reverse_video_cursor = true;
            use_resize_increments = true;
            window_decorations = "NONE";
            enable_tab_bar = false;
            bidi_enabled = true;
            window_padding = {
              left = "1cell";
              right = "1cell";
              top = "0.5cell";
              bottom = "0.5cell";
            };
            keys = [
              {
                key = "Enter";
                mods = "ALT";
                action = lib.generators.mkLuaInline "wezterm.action.DisableDefaultAssignment";
              }
            ];
          };
        };

      }
    ];
  };
}
