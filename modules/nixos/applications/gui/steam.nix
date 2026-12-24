# Gaming Platform
{ config, lib, pkgs, ... }: {
  options = {
    modules.applications.gui.steam.enable = lib.mkEnableOption "the Steam gaming platform";
  };

  config = lib.mkIf config.modules.applications.gui.steam.enable {
    nixpkgs.config.allowUnfreePackages = [ "steam" "steam-unwrapped" ];

    programs.steam = {
      enable = true;
      extraCompatPackages = [ pkgs.proton-ge-bin ]; # Compatibility Tools
      extest.enable = true; # Steam Input on Wayland
      localNetworkGameTransfers.openFirewall = true; # TCP 27040
      dedicatedServer.openFirewall = true; # TCP/UDP 27015
      remotePlay.openFirewall = true; # TCP/UDP 27036, UDP 27031-27035
    };

    environment.systemPackages = with pkgs; [
      steam-run # FHS Environment Runner
    ];
  };
}
