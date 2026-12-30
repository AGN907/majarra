{ inputs, ... }: {
  flake-file.inputs = {
    nectarlink.url = "github:thtbee/nectarlink";
  };

  flake.modules.nixos.nectarlink = {
    networking.firewall.allowedTCPPorts = [
      7718
      5353
      53317
    ];

    home-manager.sharedModules = [
      {
        home.packages = [
          inputs.nectarlink.packages."x86_64-linux".default
        ];

        persist.directories = [
          "/home/agn/.local/share/Nectarlink/"
        ];
      }
    ];
  };
}
