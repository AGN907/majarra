{
  flake.modules.nixos.zellij =
    {
      pkgs,
      config,
      lib,
      ...
    }:
    let
      sesh = pkgs.writeScriptBin "sesh" ''
        #! /usr/bin/env sh

        # select a directory using zoxide
        ZOXIDE_RESULT=$(zoxide query --interactive)
        # checks whether a directory has been selected
        if [[ -z "$ZOXIDE_RESULT" ]]; then
          # if there was no directory, select returns without executing
          exit 0
        fi
        # extracts the directory name from the absolute path
        SESSION_TITLE=$(echo "$ZOXIDE_RESULT" | sed 's#.*/##')

        # get the list of sessions
        SESSION_LIST=$(zellij list-sessions -n | awk '{print $1}')

        # checks if SESSION_TITLE is in the session list
        if echo "$SESSION_LIST" | grep -q "^$SESSION_TITLE$"; then
          # if so, attach to existing session
          zellij attach "$SESSION_TITLE"
        else
          # if not, create a new session 
          LAYOUT=$(${lib.getExe pkgs.gum} choose "default" "dev" --header "Choose a layout for new session:")

          if [[ -z "$LAYOUT" ]]; then
            echo "No layout selected, aborting"
            exit 0
          fi

          cd "$ZOXIDE_RESULT"
          zellij --layout "$LAYOUT" attach -c "$SESSION_TITLE"
        fi
      '';

      statusbar = with config.lib.stylix; {
        default_tab_template = {
          _children = [
            {
              pane = {
                _props = {
                  size = 2;
                  borderless = true;
                };
                _children = [
                  {
                    plugin = {
                      _props = {
                        location = "zjstatus";
                      };
                      format_left = "{mode} #[fg=#${colors.base01}]| #[fg=#${colors.base04}]  {session}";
                      format_center = "{tabs}";
                      format_right = "{command_git_branch}";

                      format_space = "";
                      format_hide_on_overlength = "true";
                      format_precedence = "crl";

                      border_enabled = "true";
                      border_char = "─";
                      border_format = "#[fg=#${colors.base03}]{char}";
                      border_position = "bottom";

                      mode_locked = "#[fg=#${colors.base03},bold]LOCKED ";
                      mode_normal = "#[fg=#${colors.base0B},bold]NORMAL";
                      mode_resize = "#[fg=#${colors.base08},bold]RESIZE";
                      mode_pane = "#[fg=#${colors.base0D},bold]PANE";
                      mode_rename_pane = "#[fg=#${colors.base0D},bold]RENAME-PANE";
                      mode_tab = "#[fg=#${colors.base0C},bold]TAB";
                      mode_rename_tab = "#[fg=#${colors.base0C},bold]RENAME-TAB";
                      mode_scroll = "#[fg=#${colors.base0A},bold]SCROLL";
                      mode_enter_search = "#[fg=#${colors.base06},bold]ENT-SEARCH";
                      mode_search = "#[fg=#${colors.base06},bold]SEARCHARCH";
                      mode_session = "#[fg=#${colors.base0E},bold]SESSION";
                      mode_move = "#[fg=#${colors.base0F},bold]MOVE";
                      mode_prompt = "#[fg=#${colors.base0D},bold]PROMPT";
                      mode_tmux = "#[fg=#${colors.base09},bold]TMUX";

                      tab_normal = "#[fg=#${colors.base07}] {index}: {name}{fullscreen_indicator}{sync_indicator}{floating_indicator} ";
                      tab_active = "#[bg=#${colors.base01},fg=#${colors.base07}] {index}: {name}{fullscreen_indicator}{sync_indicator}{floating_indicator} ";

                      tab_fullscreen_indicator = " 󰊓";
                      tab_sync_indicator = " ";
                      tab_floating_indicator = " 󰉈";

                      tab_separator = "#[fg=#${colors.base01}] | ";

                      command_git_branch_command = "git rev-parse --abbrev-ref HEAD";
                      command_git_branch_format = "#[fg=#${colors.base0D}]  {stdout}";
                      command_git_branch_interval = "10";
                      command_git_branch_rendermode = "static";
                    };
                  }
                ];
              };
            }
            {
              children = { };
            }
          ];
        };

      };

      bind = key: actions: {
        bind = {
          _args = [ key ];
          _children = actions;
        };
      };

      launchPlugin = name: [
        {
          LaunchOrFocusPlugin = {
            _args = [ name ];
            floating = true;
            move_to_focused_tab = true;
          };
        }
        { SwitchToMode = "normal"; }
      ];
    in
    {
      home-manager.sharedModules = [
        {
          home.packages = [
            sesh
          ];

          programs.zellij = {
            enable = true;
            settings = {
              copy_command = "wl-copy";
              copy_on_select = true;
              session_serialization = true;
              show_startup_tips = false;
              pane_frames = false;
              keybinds = {
                _props = {
                  clear-defaults = true;
                  preset = "unlock-first";
                };

                _children = [
                  {
                    locked._children = [
                      (bind "Ctrl g" [ { SwitchToMode = "normal"; } ])
                    ];
                  }
                  {
                    pane._children = [
                      (bind "left" [ { MoveFocus = "left"; } ])
                      (bind "down" [ { MoveFocus = "down"; } ])
                      (bind "up" [ { MoveFocus = "up"; } ])
                      (bind "right" [ { MoveFocus = "right"; } ])
                      (bind "c" [
                        { SwitchToMode = "renamepane"; }
                        { PaneNameInput = 0; }
                      ])
                      (bind "d" [
                        { NewPane = "down"; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "e" [
                        { TogglePaneEmbedOrFloating = { }; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "f" [
                        { ToggleFocusFullscreen = { }; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "h" [ { MoveFocus = "left"; } ])
                      (bind "i" [
                        { TogglePanePinned = { }; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "j" [ { MoveFocus = "down"; } ])
                      (bind "k" [ { MoveFocus = "up"; } ])
                      (bind "l" [ { MoveFocus = "right"; } ])
                      (bind "n" [
                        { NewPane = { }; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "p" [ { SwitchFocus = { }; } ])
                      (bind "Ctrl p" [ { SwitchToMode = "normal"; } ])
                      (bind "r" [
                        { NewPane = "right"; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "s" [
                        { NewPane = "stacked"; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "w" [
                        { ToggleFloatingPanes = { }; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "z" [
                        { TogglePaneFrames = { }; }
                        { SwitchToMode = "normal"; }
                      ])
                    ];
                  }
                  {
                    tab._children = [
                      (bind "left" [ { GoToPreviousTab = { }; } ])
                      (bind "down" [ { GoToNextTab = { }; } ])
                      (bind "up" [ { GoToPreviousTab = { }; } ])
                      (bind "right" [ { GoToNextTab = { }; } ])
                      (bind "1" [
                        { GoToTab = 1; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "2" [
                        { GoToTab = 2; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "3" [
                        { GoToTab = 3; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "4" [
                        { GoToTab = 4; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "5" [
                        { GoToTab = 5; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "6" [
                        { GoToTab = 6; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "7" [
                        { GoToTab = 7; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "8" [
                        { GoToTab = 8; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "9" [
                        { GoToTab = 9; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "[" [
                        { BreakPaneLeft = { }; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "]" [
                        { BreakPaneRight = { }; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "b" [
                        { BreakPane = { }; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "h" [ { GoToPreviousTab = { }; } ])
                      (bind "j" [ { GoToNextTab = { }; } ])
                      (bind "k" [ { GoToPreviousTab = { }; } ])
                      (bind "l" [ { GoToNextTab = { }; } ])
                      (bind "n" [
                        { NewTab = { }; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "r" [
                        { SwitchToMode = "renametab"; }
                        { TabNameInput = 0; }
                      ])
                      (bind "s" [
                        { ToggleActiveSyncTab = { }; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "Ctrl t" [ { SwitchToMode = "normal"; } ])
                      (bind "x" [
                        { CloseTab = { }; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "tab" [ { ToggleTab = { }; } ])
                    ];
                  }
                  {
                    resize._children = [
                      (bind "left" [ { Resize = "Increase left"; } ])
                      (bind "down" [ { Resize = "Increase down"; } ])
                      (bind "up" [ { Resize = "Increase up"; } ])
                      (bind "right" [ { Resize = "Increase right"; } ])
                      (bind "+" [ { Resize = "Increase"; } ])
                      (bind "-" [ { Resize = "Decrease"; } ])
                      (bind "=" [ { Resize = "Increase"; } ])
                      (bind "H" [ { Resize = "Decrease left"; } ])
                      (bind "J" [ { Resize = "Decrease down"; } ])
                      (bind "K" [ { Resize = "Decrease up"; } ])
                      (bind "L" [ { Resize = "Decrease right"; } ])
                      (bind "h" [ { Resize = "Increase left"; } ])
                      (bind "j" [ { Resize = "Increase down"; } ])
                      (bind "k" [ { Resize = "Increase up"; } ])
                      (bind "l" [ { Resize = "Increase right"; } ])
                      (bind "Ctrl n" [ { SwitchToMode = "normal"; } ])
                    ];
                  }
                  {
                    move._children = [
                      (bind "left" [ { MovePane = "left"; } ])
                      (bind "down" [ { MovePane = "down"; } ])
                      (bind "up" [ { MovePane = "up"; } ])
                      (bind "right" [ { MovePane = "right"; } ])
                      (bind "h" [ { MovePane = "left"; } ])
                      (bind "Ctrl h" [ { SwitchToMode = "normal"; } ])
                      (bind "j" [ { MovePane = "down"; } ])
                      (bind "k" [ { MovePane = "up"; } ])
                      (bind "l" [ { MovePane = "right"; } ])
                      (bind "n" [ { MovePane = { }; } ])
                      (bind "p" [ { MovePaneBackwards = { }; } ])
                      (bind "tab" [ { MovePane = { }; } ])
                    ];
                  }
                  {
                    scroll._children = [
                      (bind "Alt left" [
                        { MoveFocusOrTab = "left"; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "Alt down" [
                        { MoveFocus = "down"; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "Alt up" [
                        { MoveFocus = "up"; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "Alt right" [
                        { MoveFocusOrTab = "right"; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "e" [
                        { EditScrollback = { }; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "Alt h" [
                        { MoveFocusOrTab = "left"; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "Alt j" [
                        { MoveFocus = "down"; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "Alt k" [
                        { MoveFocus = "up"; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "Alt l" [
                        { MoveFocusOrTab = "right"; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "s" [
                        { SwitchToMode = "entersearch"; }
                        { SearchInput = 0; }
                      ])
                    ];
                  }
                  {
                    search._children = [
                      (bind "c" [ { SearchToggleOption = "CaseSensitivity"; } ])
                      (bind "n" [ { Search = "down"; } ])
                      (bind "o" [ { SearchToggleOption = "WholeWord"; } ])
                      (bind "p" [ { Search = "up"; } ])
                      (bind "w" [ { SearchToggleOption = "Wrap"; } ])
                    ];
                  }
                  {
                    session._children = [
                      (bind "a" (launchPlugin "zellij:about"))
                      (bind "c" (launchPlugin "configuration"))
                      (bind "Ctrl o" [ { SwitchToMode = "normal"; } ])
                      (bind "p" (launchPlugin "plugin-manager"))
                      (bind "s" (launchPlugin "zellij:share"))
                      (bind "w" (launchPlugin "session-manager"))
                    ];
                  }
                  {
                    shared_except = {
                      _args = [ "locked" ];
                      _children = [
                        (bind "Alt +" [ { Resize = "Increase"; } ])
                        (bind "Alt -" [ { Resize = "Decrease"; } ])
                        (bind "Alt =" [ { Resize = "Increase"; } ])
                        (bind "Alt [" [ { PreviousSwapLayout = { }; } ])
                        (bind "Alt ]" [ { NextSwapLayout = { }; } ])
                        (bind "Alt f" [ { ToggleFloatingPanes = { }; } ])
                        (bind "Ctrl g" [ { SwitchToMode = "locked"; } ])
                        (bind "Alt i" [ { MoveTab = "left"; } ])
                        (bind "Alt o" [ { MoveTab = "right"; } ])
                        (bind "Alt n" [ { NewPane = { }; } ])
                        (bind "Alt p" [ { TogglePaneInGroup = { }; } ])
                        (bind "Alt Shift p" [ { ToggleGroupMarking = { }; } ])
                        (bind "Ctrl q" [ { Quit = { }; } ])
                        (bind "Ctrl h" [ { MoveFocusOrTab = "Left"; } ])
                        (bind "Ctrl l" [ { MoveFocusOrTab = "Right"; } ])
                        (bind "Ctrl j" [ { MoveFocus = "Down"; } ])
                        (bind "Ctrl k" [ { MoveFocus = "Up"; } ])
                        (bind "Alt g" [
                          {
                            Run = {
                              _args = [ "lazygit" ];
                              floating = true;
                              close_on_exit = true;
                            };
                          }
                          { Resize = "Increase"; }
                          { SwitchToMode = "Normal"; }
                        ])
                        (bind "Ctrl y" (launchPlugin "room"))
                      ];
                    };
                  }
                  {
                    shared_except = {
                      _args = [
                        "locked"
                        "session"
                      ];
                      _children = [
                        (bind "Ctrl o" [ { SwitchToMode = "session"; } ])
                      ];
                    };
                  }
                  {
                    shared_except = {
                      _args = [
                        "locked"
                        "scroll"
                      ];
                      _children = [
                        (bind "Alt left" [ { MoveFocusOrTab = "left"; } ])
                        (bind "Alt down" [ { MoveFocus = "down"; } ])
                        (bind "Alt up" [ { MoveFocus = "up"; } ])
                        (bind "Alt right" [ { MoveFocusOrTab = "right"; } ])
                        (bind "Alt h" [ { MoveFocusOrTab = "left"; } ])
                        (bind "Alt j" [ { MoveFocus = "down"; } ])
                        (bind "Alt k" [ { MoveFocus = "up"; } ])
                        (bind "Alt l" [ { MoveFocusOrTab = "right"; } ])
                      ];
                    };
                  }
                  {
                    shared_except = {
                      _args = [
                        "locked"
                        "scroll"
                        "search"
                        "tmux"
                      ];
                      _children = [
                        (bind "Ctrl b" [ { SwitchToMode = "tmux"; } ])
                      ];
                    };
                  }
                  {
                    shared_except = {
                      _args = [
                        "locked"
                        "scroll"
                        "search"
                      ];
                      _children = [
                        (bind "Ctrl s" [ { SwitchToMode = "scroll"; } ])
                      ];
                    };
                  }
                  {
                    shared_except = {
                      _args = [
                        "locked"
                        "tab"
                      ];
                      _children = [
                        (bind "Ctrl t" [ { SwitchToMode = "tab"; } ])
                      ];
                    };
                  }
                  {
                    shared_except = {
                      _args = [
                        "locked"
                        "pane"
                      ];
                      _children = [
                        (bind "Ctrl p" [ { SwitchToMode = "pane"; } ])
                      ];
                    };
                  }
                  {
                    shared_except = {
                      _args = [
                        "locked"
                        "resize"
                      ];
                      _children = [
                        (bind "Ctrl n" [ { SwitchToMode = "resize"; } ])
                      ];
                    };
                  }
                  {
                    shared_except = {
                      _args = [
                        "normal"
                        "locked"
                        "entersearch"
                      ];
                      _children = [
                        (bind "enter" [ { SwitchToMode = "normal"; } ])
                      ];
                    };
                  }
                  {
                    shared_except = {
                      _args = [
                        "normal"
                        "locked"
                        "entersearch"
                        "renametab"
                        "renamepane"
                      ];
                      _children = [
                        (bind "esc" [ { SwitchToMode = "normal"; } ])
                      ];
                    };
                  }
                  {
                    shared_among = {
                      _args = [
                        "pane"
                        "tmux"
                      ];
                      _children = [
                        (bind "x" [
                          { CloseFocus = { }; }
                          { SwitchToMode = "normal"; }
                        ])
                      ];
                    };
                  }
                  {
                    shared_among = {
                      _args = [
                        "scroll"
                        "search"
                      ];
                      _children = [
                        (bind "PageDown" [ { PageScrollDown = { }; } ])
                        (bind "PageUp" [ { PageScrollUp = { }; } ])
                        (bind "left" [ { PageScrollUp = { }; } ])
                        (bind "down" [ { ScrollDown = { }; } ])
                        (bind "up" [ { ScrollUp = { }; } ])
                        (bind "right" [ { PageScrollDown = { }; } ])
                        (bind "Ctrl b" [ { PageScrollUp = { }; } ])
                        (bind "Ctrl c" [
                          { ScrollToBottom = { }; }
                          { SwitchToMode = "normal"; }
                        ])
                        (bind "d" [ { HalfPageScrollDown = { }; } ])
                        (bind "Ctrl f" [ { PageScrollDown = { }; } ])
                        (bind "h" [ { PageScrollUp = { }; } ])
                        (bind "j" [ { ScrollDown = { }; } ])
                        (bind "k" [ { ScrollUp = { }; } ])
                        (bind "l" [ { PageScrollDown = { }; } ])
                        (bind "Ctrl s" [ { SwitchToMode = "normal"; } ])
                        (bind "u" [ { HalfPageScrollUp = { }; } ])
                      ];
                    };
                  }
                  {
                    entersearch._children = [
                      (bind "Ctrl c" [ { SwitchToMode = "scroll"; } ])
                      (bind "esc" [ { SwitchToMode = "scroll"; } ])
                      (bind "enter" [ { SwitchToMode = "search"; } ])
                    ];
                  }
                  {
                    renametab._children = [
                      (bind "esc" [
                        { UndoRenameTab = { }; }
                        { SwitchToMode = "tab"; }
                      ])
                    ];
                  }
                  {
                    shared_among = {
                      _args = [
                        "renametab"
                        "renamepane"
                      ];
                      _children = [
                        (bind "Ctrl c" [ { SwitchToMode = "normal"; } ])
                      ];
                    };
                  }
                  {
                    renamepane._children = [
                      (bind "esc" [
                        { UndoRenamePane = { }; }
                        { SwitchToMode = "pane"; }
                      ])
                    ];
                  }
                  {
                    shared_among = {
                      _args = [
                        "session"
                        "tmux"
                      ];
                      _children = [
                        (bind "d" [ { Detach = { }; } ])
                      ];
                    };
                  }
                  {
                    tmux._children = [
                      (bind "left" [
                        { MoveFocus = "left"; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "down" [
                        { MoveFocus = "down"; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "up" [
                        { MoveFocus = "up"; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "right" [
                        { MoveFocus = "right"; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "space" [ { NextSwapLayout = { }; } ])
                      (bind "\"" [
                        { NewPane = "down"; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "%" [
                        { NewPane = "right"; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "," [ { SwitchToMode = "renametab"; } ])
                      (bind "[" [ { SwitchToMode = "scroll"; } ])
                      (bind "Ctrl b" [
                        { Write = 2; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "c" [
                        { NewTab = { }; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "h" [
                        { MoveFocus = "left"; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "j" [
                        { MoveFocus = "down"; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "k" [
                        { MoveFocus = "up"; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "l" [
                        { MoveFocus = "right"; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "n" [
                        { GoToNextTab = { }; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "o" [ { FocusNextPane = { }; } ])
                      (bind "p" [
                        { GoToPreviousTab = { }; }
                        { SwitchToMode = "normal"; }
                      ])
                      (bind "z" [
                        { ToggleFocusFullscreen = { }; }
                        { SwitchToMode = "normal"; }
                      ])
                    ];
                  }
                ];
              };
            };
            plugins = with pkgs.zellijPlugins; [
              room
              zjstatus
            ];
            layouts = {
              default = {
                layout = {
                  _children = [
                    statusbar
                    {
                      tab = {
                        _children = [
                          {
                            pane = { };
                          }
                        ];
                      };
                    }
                  ];
                };
              };

              dev = {
                layout = {
                  _children = [
                    {
                      tab = {
                        _children = [
                          {
                            pane = {
                              command = "nvim";
                            };
                          }
                        ];
                        _props = {
                          focus = true;
                          name = "Project";
                        };
                      };
                    }
                    {
                      tab = {
                        _children = [
                          {
                            pane = {
                              command = "lazygit";
                            };
                          }
                        ];
                        _props = {
                          name = "Git";
                        };
                      };
                    }
                    {
                      tab = {
                        _children = [
                          {
                            pane = {
                              command = "yazi";
                            };
                          }
                        ];
                        _props = {
                          name = "Files";
                        };
                      };
                    }
                    {
                      tab = {
                        _children = [
                          {
                            pane = { };
                          }
                        ];
                        _props = {
                          name = "Shell";
                        };
                      };
                    }
                    statusbar
                  ];
                };
              };
            };
          };
        }
      ];

    };
}
