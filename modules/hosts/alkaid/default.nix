{ config, inputs, ... }:
{
  nixosHosts.alkaid = {
    unstable = true;

    modules = with config.flake.modules.nixos; [
      inputs.disko.nixosModules.disko
      audio
      avahi
      fish
      grimmory
      nectarlink
      noctalia
      printer
      scanner
      umbriel
      vicinae
      yazi
      {
        imports = [ ./_disks.nix ];

        hardware.facter.reportPath = ./facter.json;

        boot.loader = {
          limine = {
            enable = true;
            efiSupport = true;
            secureBoot.enable = false;
            maxGenerations = 10;
          };
          efi.canTouchEfiVariables = true;
        };

        time.timeZone = "Asia/Riyadh";
        i18n.defaultLocale = "en_GB.UTF-8";

        environment.pathsToLink = [
          "/share/applications"
          "/share/xdg-desktop-portal"
        ];
        system.stateVersion = "26.05";

      }
    ];

    hmModules = with config.flake.modules.homeManager; [
      atuin
      btop
      core
      fish
      git
      nectarlink
      noctalia
      shell
      starship
      tldr
      umbriel
      vicinae
      wayland
      wezterm
      yazi
      zathura
      zellij
      zen-browser
      zk
      {
        home.stateVersion = "26.05";
      }
    ];
  };

}
