{ lib, config, ... }:
{
  options.custom.autostart = lib.mkOption {
    type = lib.types.listOf (
      lib.types.submodule {
        options = {
          name = lib.mkOption {
            type = lib.types.str;
            description = "Unique identifier for the systemd user unit.";
          };
          command = lib.mkOption {
            type = lib.types.str;
            description = "Full executable path and arguments.";
          };
        };
      }
    );
    default = [ ];
    description = "Commands to autostart in any graphical session.";
  };

  config.flake.modules.homeManager.core = {
    systemd.user.services = lib.listToAttrs (
      map (app: {
        name = "autostart-${app.name}";
        value = {
          Unit = {
            Description = "Autostart ${app.name}";
            After = [ "graphical-session.target" ];
            PartOf = [ "graphical-session.target" ];
          };
          Service = {
            ExecStart = app.command;
            Restart = "on-failure";
          };
          Install = {
            WantedBy = [ "graphical-session.target" ];
          };
        };
      }) config.custom.autostart
    );
  };
}
