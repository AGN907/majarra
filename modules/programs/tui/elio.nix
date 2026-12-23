{
  inputs,
  config,
  ...
}:
let
  inherit (config.flake.lib) mime;
in
{
  flake-file.inputs.elio = {
    url = "github:elio-fm/elio/main";
  };

  flake.modules.nixos.elio =
    { config, pkgs, ... }:
    let
      colors = config.lib.stylix.colors.withHashtag;

      elio = inputs.elio.packages.${pkgs.stdenv.hostPlatform.system}.elio;

      elioPortal =
        let
          service = pkgs.writeShellScript "elio-portal-service" ''
            exec ${elio}/bin/elio --portal-service
          '';
        in
        pkgs.runCommandLocal "elio-portal" { } ''
          mkdir -p $out/share/xdg-desktop-portal/portals $out/share/dbus-1/services
          cat > $out/share/xdg-desktop-portal/portals/elio.portal <<EOF
          [portal]
          DBusName=io.github.elio_fm.elio.Portal
          Interfaces=org.freedesktop.impl.portal.FileChooser;
          EOF
          cat > $out/share/dbus-1/services/io.github.elio_fm.elio.Portal.service <<EOF
          [D-BUS Service]
          Name=io.github.elio_fm.elio.Portal
          Exec=${service}
          EOF
        '';
    in
    {
      xdg.portal = {
        enable = true;
        config.common."org.freedesktop.impl.portal.FileChooser" = [ "elio" ];
        extraPortals = [ elioPortal ];
      };

      home-manager.sharedModules = [
        {
          home.packages = with pkgs; [
            elio
            _7zz
            poppler-utils
            ffmpeg-headless
            resvg
          ];

          xdg.mimeApps = mime.defaultFor "elio.desktop" (mime.types.directory ++ mime.types.archive);

          xdg.configFile."elio/config.toml".text = ''
            [places]
            show_devices = false
            entries = [
              "home",
              "documents",
              "downloads",
              "pictures",
              { title = "Notes", path = "~/Notes" },
              { title = "Projects", path = "~/Projects" },
              "trash",
            ]

            [goto]
            entries = [
              "top",
              { builtin = "downloads", key = "D" },
              "home",
              "trash",
              { title = "tmp", path = "/tmp", key = "T" },
              { title = "notes", path = "~/Notes", key = "n" },
              { title = "projects", path = "~/Projects", key = "p" },
              { title = "repo root", command = "git rev-parse --show-toplevel", key = "r" },
            ]

            [portal]
            terminal = "wezterm"
          '';

          xdg.configFile."elio/theme.toml".text = ''
            [palette]
            bg = "${colors.base00}"
            chrome = "${colors.base01}"
            chrome_alt = "${colors.base01}"
            chip_text = "${colors.base00}"
            panel = "${colors.base00}"
            panel_alt = "${colors.base00}"
            surface = "${colors.base02}"
            elevated = "${colors.base02}"
            border = "${colors.base03}"
            text = "${colors.base05}"
            muted = "${colors.base04}"
            accent = "${colors.base0D}"
            accent_soft = "${colors.base02}"
            accent_text = "${colors.base06}"
            selected_bg = "${colors.base02}"
            selected_border = "${colors.base0D}"
            selection_bar = "${colors.base09}"
            yank_bar = "${colors.base0B}"
            cut_bar = "${colors.base08}"
            progress_bar = "${colors.base0D}"
            sidebar_active = "${colors.base02}"
            button_bg = "${colors.base01}"
            button_disabled_bg = "${colors.base01}"
            path_bg = "${colors.base00}"
            trash_bar = "${colors.base12}"
            restore_bar = "${colors.base16}"

            [preview.code]
            fg = "${colors.base05}"
            bg = "${colors.base01}"
            selection_bg = "${colors.base02}"
            selection_fg = "${colors.base06}"
            caret = "${colors.base0C}"
            line_highlight = "${colors.base01}"
            line_number = "${colors.base03}"
            comment = "${colors.base03}"
            string = "${colors.base0B}"
            constant = "${colors.base09}"
            keyword = "${colors.base0E}"
            function = "${colors.base0D}"
            type = "${colors.base0A}"
            parameter = "${colors.base08}"
            tag = "${colors.base0C}"
            operator = "${colors.base0C}"
            macro = "${colors.base0F}"
            invalid = "${colors.base08}"

            [classes.directory]
            color = "${colors.base0D}"

            [classes.symlink_directory]
            color = "${colors.base16}"

            [classes.broken_symlink]
            color = "${colors.base08}"

            [classes.code]
            color = "${colors.base0C}"

            [classes.config]
            color = "${colors.base0E}"

            [classes.document]
            color = "${colors.base0B}"

            [classes.license]
            color = "${colors.base0A}"

            [classes.image]
            color = "${colors.base15}"

            [classes.audio]
            color = "${colors.base09}"

            [classes.video]
            color = "${colors.base17}"

            [classes.archive]
            color = "${colors.base12}"

            [classes.font]
            color = "${colors.base13}"

            [classes.data]
            color = "${colors.base14}"

            [classes.file]
            color = "${colors.base05}"
          '';

        }
      ];
    };
}
