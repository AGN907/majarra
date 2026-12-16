{
  flake.modules.nixos.core =
    {
      pkgs,
      lib,
      primaryUser,
      ...
    }:
    let
      theme = "`border=magenta;text=cyan;prompt=green;time=red;action=blue;button=yellow;container=black;input=red`:";
    in
    {
      services.greetd = {
        enable = true;
        settings = {
          default_session = {
            user = primaryUser;
            command = lib.getExe' pkgs.tuigreet "tuigreet --theme ${theme}";
          };
        };
      };
    };
}
