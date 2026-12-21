# Discord (Social Platform)
{ config, lib, ... }: {
  options = {
    modules.applications.gui.vesktop.enable = lib.mkEnableOption "the Vesktop third-party Discord client";
  };

  config = lib.mkIf config.modules.applications.gui.vesktop.enable {
    programs.vesktop = {
      enable = true;

      settings = {
        autoStartMinimized = true;
        hardwareVideoAcceleration = true;
        splashBackground = "#232634";
        splashColor = "#c6d0f5";
        clickTrayToShowHide = true;
        disableMinSize = true;
      };
    };

    xdg.mimeApps.defaultApplications."x-scheme-handler/discord" = [ "vesktop.desktop" ];
  };
}
