# Desktop Shell
{ config, lib, ... }: {
  options = {
    modules.environments.desktop.shells.noctalia.enable = lib.mkEnableOption "the Noctalia desktop shell";
  };

  config = lib.mkIf config.modules.environments.desktop.shells.noctalia.enable {
    programs.noctalia = {
      enable = true;
      recommendedServices.enable = true;
    };

    home-manager.users.lysan.modules.environments.desktop.shells.noctalia.enable = true; # Home Manager Module
  };
}
