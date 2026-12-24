# greetd Greeter
{ config, lib, ... }: {
  options = {
    modules.environments.desktop.displayManagers.noctaliaGreeter.enable = lib.mkEnableOption "the Noctalia Greeter for greetd";
  };

  config = lib.mkIf config.modules.environments.desktop.displayManagers.noctaliaGreeter.enable {
    services.displayManager = {
      enable = true;

      noctalia-greeter = {
        enable = true;

        settings = {
          keyboard.layout = "be";

          clock = {
            time_format = "%H:%M:%S";
            date_format = "%A %-d %B";
          };

          appearance = {
            scheme_selector_position = "hidden";
            power_buttons_position = "top-right";
            hide_logo = true;
          };
        };
      };
    };

    security.pam.services.greetd.fprintAuth = false; # Disable Fingerprint Authentication
  };
}
