# SteamOS Wayland Compositor
{ config, lib, ... }: {
  options = {
    modules.environments.desktop.compositors.gamescope.enable = lib.mkEnableOption "the Gamescope SteamOS Wayland compositor";
  };

  config = lib.mkIf config.modules.environments.desktop.compositors.gamescope.enable {
    programs = {
      gamescope = {
        enable = true;
        capSysNice = true; # Raise Scheduler Priority

        args = [
          "--rt" # Real-Time Scheduling
          "--adaptive-sync" # Variable Refresh Rate
          "--expose-wayland" # Support Wayland Clients

          # Game Resolution
          "--nested-width 2560"
          "--nested-height 1600"
        ];
      };

      steam.gamescopeSession.enable = true; # Display Manager Entry
    };
  };
}
