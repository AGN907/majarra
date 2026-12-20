{ aspects, ... }:
{
  flake.modules.nixos = with aspects; {
    base.imports = [
      atuin
      audio
      cli-base
      fonts
      home-manager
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
      fish
      git
      neovim
      nix-index
      shell
      tldr
      wezterm
      yazi
      zathura
      zellij
      zk
    ];

    gui.imports = [
      greeter
      noctalia
      umbriel
      vicinae
      zen-browser
    ];
  };
}
