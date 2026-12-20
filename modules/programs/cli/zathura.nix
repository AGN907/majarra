{
  flake.modules.nixos.zathura = {
    home-manager.sharedModules = [
      {

        programs.zathura = {
          enable = true;
          options = {
            window-title-home-tilde = true;
            window-title-basename = true;
          };
        };

        xdg.mimeApps.defaultApplications = {
          "application/pdf" = "org.pwmt.zathura.desktop";
        };
      }
    ];
  };
}
