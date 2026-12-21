# Wayland Compositor
{ config, lib, pkgs, osConfig, ... }: {
  options = {
    modules.environments.desktop.compositors.umbriel.enable = lib.mkEnableOption "the Umbriel Wayland compositor";
  };

  config = lib.mkIf config.modules.environments.desktop.compositors.umbriel.enable {
    programs.umbriel = {
      enable = true;

      settings = {
        output = {
          # Internal Display
          eDP-2 = {
            vrr = "fullscreen";
            scale = 1.5;
            focus_at_startup = true;
          };
        };

        window_rule = lib.optionals config.modules.environments.desktop.shells.noctalia.enable [ {
          match.app_id = "^dev\\.noctalia\\.Noctalia$"; # Noctalia Settings
          default_floating = true;

          default_floating_size_px = {
            width = 1080;
            height = 920;
          };
        } ] ++ lib.optionals config.modules.applications.gui.floorp.enable [ {
          match.app_id = "^floorp$";
          match.title = "^Picture-in-Picture$";
          default_floating = true;
        } ] ++ lib.optionals config.modules.applications.gui.nextcloud.enable [ {
          match.app_id = "^com\\.nextcloud\\.desktopclient\\.nextcloud$";
          default_floating = true;
        } ] ++ lib.optionals osConfig.modules.applications.gui.windscribe.enable [ {
          match.app_id = "^Windscribe$";
          default_floating = true;
        } ];

        input = {
          keyboard.layout = "be";

          cursor = {
            theme = config.home.pointerCursor.name;
            size = config.home.pointerCursor.size;
            hide_timeout_ms	= 5000; # 5 Seconds
          };
        };

        general = {
          show_cheatsheet = false;
          autostart = [ (lib.getExe pkgs.noctalia) ];
        };
      };
    };
  };
}
