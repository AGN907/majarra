{
  flake.modules.nixos.cli-base =
    {
      pkgs,
      ...
    }:
    {
      environment.systemPackages = with pkgs; [
        fd
        fx
        dust
        dysk
        git
        gomi
        jq
        ripgrep
        unzip
        wget
        xh
        zip
      ];
    };
}
