{
  aspects,
  inputs,
  ...
}:
{
  nixosHosts.alkaid = {
    unstable = true;

    modules = with aspects; [
      inputs.disko.nixosModules.disko
      atuin
      audio
      avahi
      btop
      cli-base
      fish
      fonts
      git
      greeter
      grimmory
      home-manager
      keyboard
      neovim
      nectarlink
      network
      nix
      nix-index
      noctalia
      printer
      scanner
      secrets
      shell
      ssh
      theme
      tldr
      umbriel
      users
      vicinae
      wezterm
      xdg
      yazi
      zathura
      zellij
      zen-browser
      zk
      ./_disks.nix
      {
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

    hmModules = [
      {
        home.stateVersion = "26.05";
      }
    ];
  };

}
