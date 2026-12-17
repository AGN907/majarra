# Majarra - Agn's Nix galaxy

A modular Nix flake using [flake-parts](https://flake.parts), [flake-file](https://flake-file.denful.dev), and the [dendritic pattern](https://github.com/mightyiam/dendritic).

---

## Installation

```console
git clone https://github.com/agn907/majarra ~/majarra
cd ~/majarra
sudo nixos-rebuild switch --flake .#<host>
direnv allow
```

---
## Adding a new host
1. Create a new directory under `modules/hosts`
```console
mkdir modules/hosts/<host>
```

2. Inside `modules/hosts/default.nix` define the `nixosHosts.<host>`. It should look something like this:
```nix
{ config, inputs, ... }:
{
  nixosHosts.<host> = {
    unstable = true;

    modules = with config.flake.modules.nixos; [
      audio
      fish
      noctalia
      printer
      scanner
      umbriel
      vicinae
      yazi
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

        system.stateVersion = "26.05";

      }
    ];

    hmModules = with config.flake.modules.homeManager; [
      core
      fish
      git
      noctalia
      starship
      umbriel
      vicinae
      wayland
      wezterm
      yazi
      zen-browser
      {
        home.stateVersion = "26.05";
      }
    ];
  };

}
```

3. Generate the `facter.json` for the machine using:
```console
sudo nix run --option experimental-features "nix-command flakes" nixpkgs#nixos-facter -- -o modules/hosts/<host>/facter.json
```

4. Optionally include a [disko](https://github.com/nix-community/disko) configuration and import the [disko](https://github.com/nix-community/disko) NixOS module inside the host for a declarative disk management.
5. Build your host with:
```console
sudo nixos-rebuild switch --flake .#<host>
```

---
## Hosts

| Host | Platform | Users | 
| ---- | -------- | ----- |
| alkaid | NixOS | agn |

---

## Packages
| Package | Description |
| ---- | ---- |
| neovim | Neovim configured using Nix & lze |

---

## Everyday Usage

```console
just switch  # Switch to the host configuration matching the current hostname
just update  # Update all flake inputs
just write   # Regenerate flake files/inputs
```

Other useful commands defined in the [justfile](justfile)
