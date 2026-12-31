{
  flake.modules.nixos.locale =
    {
      lib,
      ...
    }:
    let
      extraLocale = "ar_SA.UTF-8";
    in
    {
      time.timeZone = lib.mkDefault "Asia/Riyadh";

      i18n = {
        defaultLocale = lib.mkDefault "en_GB.UTF-8";
        extraLocaleSettings = lib.mapAttrs (_: lib.mkDefault) {
          LC_NUMERIC = extraLocale;
          LC_MONETARY = extraLocale;
          LC_MEASUREMENT = extraLocale;
          LC_PAPER = extraLocale;
          LC_ADDRESS = extraLocale;
          LC_IDENTIFICATION = extraLocale;
          LC_NAME = extraLocale;
          LC_TELEPHONE = extraLocale;
        };
      };
    };
}
