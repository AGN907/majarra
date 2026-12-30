{ aspects, ... }:
{
  flake.modules.nixos = with aspects; {
    base.imports = [
      atuin
      audio
      cli-base
      fonts
      home-manager
      locale
      keyboard
      secrets
      ssh
      theme
      network
      nix
      users
      xdg
    ];

    terminal.imports = [
      btop
      elio
      fish
      git
      neovim
      nix-index
      shell
      tldr
      wezterm
      zathura
      zellij
      zk
    ];

    gui.imports = [
      greeter
      imv
      nectarlink
      noctalia
      umbriel
      vicinae
      zen-browser
    ];
  };
}
