{
  flake.modules.nixos.audio = { pkgs, ... }: {
    environment.systemPackages = [
      pkgs.playerctl
    ];

    services.pulseaudio.enable = false;
    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      pulse.enable = true;
    };
  };
}
