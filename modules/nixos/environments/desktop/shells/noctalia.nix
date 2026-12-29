# Desktop Shell
{ config, lib, ... }: {
  options = {
    modules.environments.desktop.shells.noctalia.enable = lib.mkEnableOption "the Noctalia desktop shell";
  };

  config = lib.mkIf config.modules.environments.desktop.shells.noctalia.enable {
    programs.noctalia = {
      enable = true;
      recommendedServices.enable = true; # UPower, power-profiles-daemon, NetworkManager, and BlueZ
    };

    home-manager.users.lysan.modules.environments.desktop.shells.noctalia.enable = true; # Home Manager Module
  };
}
