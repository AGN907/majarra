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
  };

  flake.modules.homeManager.nectarlink = {
    home.packages = [
      inputs.nectarlink.packages."x86_64-linux".default
    ];
  };

  custom.autostart = [
    {
      name = "nectarlink";
      command = "${inputs.nectarlink.packages."x86_64-linux".default}/bin/nectarlink-desktop";
    }
  ];
}
