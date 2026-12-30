{
  inputs,
  ...
}:
{
  flake-file.inputs = {
    noctalia.url = "github:noctalia-dev/noctalia-shell";
  };

  flake.modules.nixos.noctalia =
    { ... }:
    {
      nix.settings = {
        substituters = [ "https://noctalia.cachix.org" ];
        trusted-public-keys = [
          "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
        ];
      };

      home-manager.sharedModules = [
        ({ config, ... }: {
          imports = [
            inputs.noctalia.homeModules.default
          ];

          programs.noctalia =
            let
              country = "SA";
              city = "Dammam";
            in
            {
              enable = true;
              settings = {
                shell = {
                  lang = "en";
                  polkit_agent = true;
                  panel = {
                    transparency_mode = "glass";
                  };
                  greeter_sync = {
                    auto_sync = true;
                  };
                  session.actions = [
                    {
                      action = "lock";
                      shortcut = "L";
                    }
                    {
                      action = "logout";
                      shortcut = "E";
                    }
                    {
                      action = "lock_and_suspend";
                      shortcut = "S";
                    }
                    {
                      action = "reboot";
                      shortcut = "R";
                    }
                    {
                      action = "shutdown";
                      shortcut = "D";
                    }
                  ];
                  screenshot = {
                    save_to_file = true;
                    directory = config.home.sessionVariables.XDG_SCREENSHOTS_DIR;
                    filename_pattern = "screenshot_%Y%m%d_%H%M%S";
                  };
                };
                bar = {
                  main = {
                    enabled = true;
                    position = "top";
                    background_opacity = 0.8;
                    capsule_opacity = 0.8;
                    widget_spacing = 6;
                    margin_ends = 80;
                    start = [
                      "clock"
                      "spacer"
                      "active_window"
                    ];
                    center = [
                      "workspaces"
                    ];
                    end = [
                      "media"
                      "spacer"
                      "tray"
                      "group:group1"
                      "spacer"
                      "prayer"
                    ];
                    capsule_group = [
                      {
                        id = "group1";
                        fill = "surface_container";
                        members = [
                          "phone"
                          "wallpaper"
                          "notifications"
                          "printer"
                          "network"
                          "volume"
                          "keyboard_layout"
                        ];
                        padding = 8;
                        opacity = 0.8;
                      }
                    ];
                  };
                };
                audio = {
                  enable_overdrive = true;
                };
                notification = {
                  enable_daemon = true;
                  position = "top_right";
                };
                weather = {
                  enabled = true;
                  unit = "metric";
                };
                location = {
                  address = "${city}, ${country}";
                };
                lockscreen = {
                  blurred_desktop = true;
                  blur_intensity = 0.20;
                };
                lockscreen_widgets = {
                  enabled = true;
                  widget = {
                    lockscreen-loginbox = {
                      box_height = 196.0;
                      box_width = 810.0;
                      cx = 960.0;
                      cy = 898.0;
                      type = "login_box";
                      settings = {
                        show_unlock_hint = false;
                      };
                    };
                    lockscreen-clock = {
                      box_height = 81.3203125;
                      box_width = 269.85546875;
                      cx = 960.0;
                      cy = 524.0;
                      output = "HDMI-A-1";
                      type = "clock";
                    };
                  };
                };
                backdrop = {
                  enabled = true;
                };
                widget = {
                  clock = {
                    format = "{:%H:%M} - {:%b %e %a}";
                  };
                  volume = {
                    show_label = false;
                  };
                  media = {
                    hide_when_no_media = true;
                  };
                  network = {
                    show_label = false;
                  };
                  keyboard_layout = {
                    show_label = false;
                  };
                  prayer = {
                    type = "ycf/mawaqit:bar";
                    showElapsed = true;
                    hidePrayerName = true;
                  };
                  printer = {
                    type = "andrewdems/printers:printer";
                  };
                  tray = {
                    capsule = true;
                    capsule_opacity = 0.80;
                    capsule_padding = 8;
                  };
                  phone = {
                    type = "vladikchi/nectarlink:phone";
                  };
                };
                plugins = {
                  enabled = [
                    "ycf/mawaqit"
                    "noctalia/wallhaven"
                    "andrewdems/printers"
                    "vladikchi/nectarlink"
                  ];
                };
                plugin_settings = {
                  "ycf/mawaqit" = {
                    country = country;
                    city = city;
                    method = "4";
                  };
                  "andrewdems/printers" = {
                    show_when_idle = true;
                  };
                  "vladikchi/nectarlink" = {
                    show_charging = false;
                    show_percentge = false;
                  };
                };
              };
            };

          persist.files = [
            ".local/state/noctalia/.setup-complete"
            ".local/state/noctalia/settings.toml"
          ];
        })
      ];
    };
}
