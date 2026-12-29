{
  flake.modules.nixos.greeter =
    {
      config,
      pkgs,
      lib,
      primaryUser,
      ...
    }:
    let
      colors = config.lib.stylix.colors.withHashtag;
      theme = lib.concatStringsSep ";" [
        "border=${colors.base0D}"
        "text=${colors.base05}"
        "prompt=${colors.base0D}"
        "action=${colors.base0C}"
        "button=${colors.base0D}"
        "container=${colors.base00}"
        "input=${colors.base02}"
      ];

      tuigreet-launch = pkgs.writeShellScript "tuigreet-launch" ''
        exec ${pkgs.tuigreet}/bin/tuigreet 
          --time \
          --time-format '%H:%M %A %d %B' \
          --remember \
          --remember-user-session \
          --asterisks \
          --gretting 'Welcome' \
          --container-padding 2 \
          --theme = '${theme}' 
      '';
    in
    {
      services.greetd = {
        enable = true;
        useTextGreeter = true;
        settings = {
          default_session = {
            command = "${tuigreet-launch}";
            user = primaryUser;
          };
        };
      };

      environment.persistence."/persist".directories = [
        "/var/cache/tuigreet"
      ];
    };
}
