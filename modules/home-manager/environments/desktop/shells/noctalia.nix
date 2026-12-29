# Desktop Shell
{ config, lib, pkgs, ... }: {
  options = {
    modules.environments.desktop.shells.noctalia.enable = lib.mkEnableOption "the Noctalia desktop shell";
  };

  config = lib.mkIf config.modules.environments.desktop.shells.noctalia.enable {
    xdg.configFile."noctalia/palettes/custom-palette.json".text = builtins.toJSON {
      version = 2;

      light = {
        primary = "#a6e22e";
        on_primary = "#f8f8f2";
        secondary = "#66d9ef";
        on_secondary = "#f8f8f2";
        tertiary = "#f92672";
        on_tertiary = "#f8f8f2";
        error = "#f92672";
        on_error = "#f8f8f2";
        surface = "#f8f8f2";
        on_surface = "#272822";
        surface_container = "#e6e1dc";
        on_surface_variant = "#272822";
        outline_variant = "#a6e22e";
        shadow = "#d8d8d8";
        hover = "#e6e1dc";
        on_hover = "#272822";

        terminal = {
          background = "#f8f8f2";
          foreground = "#272822";
          cursor = "#272822";
          cursor_text = "#f8f8f2";
          selection_bg = "#272822";
          selection_fg = "#f8f8f2";

          normal = {
            black = "#f8f8f2";
            red = "#f92672";
            green = "#a6e22e";
            yellow = "#f4bf75";
            blue = "#66d9ef";
            magenta = "#ae81ff";
            cyan = "#a1efe4";
            white = "#272822";
          };

          bright = {
            black = "#d8d8d2";
            red = "#f92672";
            green = "#a6e22e";
            yellow = "#f4bf75";
            blue = "#66d9ef";
            magenta = "#ae81ff";
            cyan = "#a1efe4";
            white = "#1e1e19";
          };
        };
      };

      dark = {
        primary = "#a6e22e";
        on_primary = "#272822";
        secondary = "#66d9ef";
        on_secondary = "#272822";
        tertiary = "#f92672";
        on_tertiary = "#272822";
        error = "#f92672";
        on_error = "#272822";
        surface = "#272822";
        on_surface = "#f8f8f2";
        surface_container = "#3e3d32";
        on_surface_variant = "#a6e22e";
        outline_variant = "#75715e";
        shadow = "#272822";
        hover = "#3a3a32";
        on_hover = "#f8f8f2";

        terminal = {
          background = "#272822";
          foreground = "#f8f8f2";
          cursor = "#f8f8f2";
          cursor_text = "#272822";
          selection_bg = "#f8f8f2";
          selection_fg = "#272822";

          normal = {
            black = "#272822";
            red = "#f92672";
            green = "#a6e22e";
            yellow = "#f4bf75";
            blue = "#66d9ef";
            magenta = "#ae81ff";
            cyan = "#a1efe4";
            white = "#f8f8f2";
          };

          bright = {
            black = "#75715e";
            red = "#f92672";
            green = "#a6e22e";
            yellow = "#f4bf75";
            blue = "#66d9ef";
            magenta = "#ae81ff";
            cyan = "#a1efe4";
            white = "#f9f8f5";
          };
        };
      };
    };

    programs = {
      noctalia = {
        enable = true;

        settings = let homeDirectory = config.home.homeDirectory; in {
          bar.default = {
            background_opacity = 0.25;
            capsule = true;
            capsule_opacity = 0.9;
            capsule_thickness = 0.7;
            start = [ "tray" "workspaces" "media" ];
            center = [ "active_window" ];

            end = lib.mkMerge [
              (lib.mkBefore [ "network" ])
              (lib.mkAfter [ "bluetooth" "status_2" "volume" "brightness" "caffeine" "battery" "clock" ])
            ];

            concave_edge_corners = false;
            layer = "auto";
            margin_ends = "0%";
            radius_top_left = 0;
            radius_top_right = 0;
            thickness = 40;
          };

          battery.device = {
            "/org/freedesktop/UPower/devices/battery_hidpp_battery_0".warning_threshold = 10; # Framework Laptop 16
            "/org/freedesktop/UPower/devices/mouse_hidpp_battery_0".warning_threshold = 10; # Logitech G502 X
            "/org/freedesktop/UPower/devices/headset_dev_80_C3_BA_4E_1D_68".warning_threshold = 10; # Sennheiser MOMENTUM 4 Wireless
          };

          bluetooth = {
            connect_when_enabled = true;
            connection_notifications = true;
          };

          brightness.minimum_brightness = 0.1;

          calendar = {
            dedupe_events = true;
            enabled = true;
            event_date_format = "%A %-d %B";

            account.nextcloud = {
              credential_source = "file";
              name = "Nextcloud";
              password_file = config.sops.secrets."passwords/services/nextcloud".path;
              provider = "custom";
              server_url = "https://nextcloud.zerofisher.dev/remote.php/dav";
              type = "caldav";
              username = "lysan";
            };
          };

          control_center = {
            hidden_tabs = [ "media" "audio" "monitor" "power" "network" "bluetooth" "calendar" ];
            show_shortcut_labels = false;
            sidebar_section = "none";

            calendar = {
              show_events_location = true;
            };
          };

          dock = {
            background_opacity = 0.75;
            enabled = true;
            icon_shadow = true;
            launcher_position = "start";
            pinned = [ "org.kde.dolphin" "floorp" "dev.zed.Zed" ];
            reserve_space = false;
            show_dots = true;
            show_instance_count = false;
            smart_auto_hide = true;
          };

          hot_corners = {
            enabled = true;
            top_right.action = "window_switcher";
          };

          idle = {
            behavior_order = [ "screen-off" "lock" "lock-and-suspend" ];
            pre_action_fade_seconds = 5;

            behavior = {
              lock = {
                action = "lock";
                enabled = true;
                timeout = 300;
              };

              lock-and-suspend = {
                action = "lock_and_suspend";
                enabled = true;
                timeout = 600;
              };

              screen-off = {
                action = "screen_off";
                enabled = true;
                timeout = 150;
              };
            };
          };

          location.auto_locate = true;
          lockscreen.monitors = [ "eDP-2" ];

          lockscreen_widgets = {
            enabled = true;
            schema_version = 2;
            widget_order = [ "lockscreen-login-box@eDP-2" "lockscreen-login-box@DP-5" ];

            grid = {
              cell_size = 16;
              major_interval = 4;
              visible = true;
            };

            widget = {
              "lockscreen-login-box@eDP-2" = {
                box_height = 196;
                box_width = 810;
                cx = 854;
                cy = 885;
                output = "eDP-2";
                placement_height = 1067;
                placement_width = 1707;
                rotation = 0.0;
                type = "login_box";

                settings = {
                  background_color = "surface_container";
                  background_opacity = 0.88;
                  background_radius = 12;
                  center_password_text = false;
                  input_opacity = 1;
                  input_radius = 6;
                  layout = "regular";
                  show_caps_lock = true;
                  show_keyboard_layout = true;
                  show_login_button = true;
                  show_media = true;
                  show_media_controls = true;
                  show_password_reveal = true;
                  show_session_buttons = true;
                  show_unlock_hint = true;
                  show_weather = true;
                };
              };

              "lockscreen-login-box@DP-5" = {
                box_height = 196;
                box_width = 810;
                cx = 960;
                cy = 1018;
                output = "DP-5";
                placement_height = 1200;
                placement_width = 1920;
                rotation = 0.0;
                type = "login_box";

                settings = {
                  background_color = "surface_container";
                  background_opacity = 0.88;
                  background_radius = 12;
                  center_password_text = false;
                  input_opacity = 1;
                  input_radius = 6;
                  layout = "regular";
                  show_caps_lock = true;
                  show_keyboard_layout = true;
                  show_login_button = true;
                  show_media = true;
                  show_media_controls = true;
                  show_password_reveal = true;
                  show_session_buttons = true;
                  show_unlock_hint = true;
                  show_weather = true;
                };
              };
            };
          };

          notification.follow_focused_output = true;

          osd = {
            follow_focused_output = true;
            position = "bottom_center";

            kinds = {
              bluetooth = false;
              caffeine = false;
              dnd = false;
              media = false;
              nightlight = false;
              power_profile = false;
              wifi = false;
            };
          };

          shell = {
            avatar_path = "${homeDirectory}/Nextcloud/Media/Images/Profiles/ZeroFisher/ZeroFisher_Old.png";
            clipboard_image_action_command = "noctalia msg annotate {path}";
            date_format = "%Y-%m-%d";
            external_ip_enabled = true;
            font_family = "Maple Mono NF CN";
            launch_apps_as_systemd_services = true;
            polkit_agent = true;
            screen_time_enabled = true;
            settings_expand_all_groups = true;
            settings_window_translucent = true;
            show_location = false;
            time_format = "%H:%M:%S";
            greeter_sync.auto_sync = true;

            launcher = {
              app_grid = true;
              category_icons_only = true;
              default_view = "pinned";
              pinned = [ "org.kde.dolphin" "floorp" "dev.zed.Zed" ];
              search_position = "top";
              show_app_actions = true;
              show_settings_button = false;
              sort_by_usage = false;
              providers.calculator.global = false;
            };

            panel = {
              floating_layer = "top";
              launcher_placement = "attached";
              open_near_click_control_center = true;
              open_near_click_session = true;
              transparency_mode = "glass";
            };

            screenshot = {
              annotate = true;
              append_mode_suffix = false;
              confirm_region = true;
              directory = "${homeDirectory}/Pictures/Screenshots";
              filename_pattern = "Screenshot_%Y-%m-%d_%H-%M-%S";
              region_modifier = "ctrl";
              remember_last_region = true;
              save_to_file = false;
              skip_annotate_on_copy_save = true;
            };

            session = {
              grid = true;

              actions = [
                {
                  action = "lock";
                  countdown_seconds = 0;
                  enabled = true;
                  shortcut = "1";
                  variant = "default";
                }

                {
                  action = "lock_and_suspend";
                  countdown_seconds = 0;
                  enabled = true;
                  label = "Suspend";
                  shortcut = "KP_2";
                  variant = "default";
                }

                {
                  action = "logout";
                  countdown_seconds = 0;
                  enabled = true;
                  shortcut = "KP_3";
                  variant = "default";
                }

                {
                  action = "reboot";
                  countdown_seconds = 0;
                  enabled = true;
                  shortcut = "KP_4";
                  variant = "default";
                }

                {
                  action = "reboot_uefi";
                  countdown_seconds = 0;
                  enabled = true;
                  label = "UEFI";
                  shortcut = "KP_5";
                  variant = "default";
                }

                {
                  action = "shutdown";
                  countdown_seconds = 0;
                  enabled = true;
                  shortcut = "KP_6";
                  variant = "default";
                }
              ];
            };

            window_switcher = {
              current_workspace_only = true;
              show_all_outputs = false;
            };
          };

          audio.spectrum_frame_rate = 165;

          widget = {
            tray = {
              hide_passive = false;
              icon_type = "desktop";
            };

            workspaces.hide_when_empty = true;

            media = {
              art_size = 19;
              artist_first = true;
              hide_when_no_media = true;
              rotate_album_art = true;
              show_progress = true;
              title_scroll = "on_hover";
            };

            active_window = {
              icon_size = 19;
              title_scroll = "on_hover";
            };

            network = {
              peek = true;
              show_vpn_label = true;
              vpn_status = "both";
            };

            bluetooth = {
              peek = true;
              show_label = true;
            };

            status.type = "aristides/udiskie:status";

            status_2 = {
              glyph = "usb";
              hide_when_empty = true;
              show_count = false;
              type = "aristides/udiskie:status";
            };

            volume.hide_label_when_muted = true;
            battery.device = "/org/freedesktop/UPower/devices/battery_BAT1"; # Framework Laptop 16

            clock = {
              format = "%F | %T";
              tooltip_format = "%A %-d %B";
            };
          };

          theme = {
            mode = "auto";
            source = "custom";
            custom_palette = "custom-palette";
            wallpaper_scheme = "m3-content";

            templates = {
              enable_builtin_templates = false;
              enable_community_templates = false;
            };
          };

          wallpaper = {
            default = "${homeDirectory}/Nextcloud/Media/Images/Wallpapers/Landscape/Steven-Universe/Steven-Universe_Season-2+Crystal-Temple_Day_FHD.png";
            directory = "${homeDirectory}/Nextcloud/Media/Images/Wallpapers/Landscape";
          };

          plugins.enabled = [
            # Official
            "noctalia/bitwarden"

            # Community
            "alexander/game-launcher"
            "aristides/udiskie"
            "liamwh/emoji-picker"
          ];

          plugin_settings = {
            # Official

            "noctalia/bitwarden" = {
              copy_field = "pick";
              clear_clipboard_seconds = 30;
              gen_length = 128;
              gen_special = true;
              gen_passphrase_words = 16;
              gen_passphrase_capitalize = true;
              gen_passphrase_include_number = true;
              server_url = "https://vault.bitwarden.eu";
              fields_placement = "attached";
              fields_open_near_click = true;
              unlock_placement = "attached";
              unlock_open_near_click = true;
              login_placement = "attached";
              login_open_near_click = true;
            };

            # Community

            "alexander/game-launcher" = {
              browser_open_near_click = true;
              browser_placement = "attached";
              browser_position = "auto";
              lutris_enabled = false;
              original_open_near_click = true;
              original_placement = "attached";
              original_position = "auto";
              steampoacher_enabled = true;
            };

            "aristides/udiskie" = {
              auto_open_filemanager = true;
              manager_open_near_click = true;
              manager_placement = "attached";
            };

            "liamwh/emoji-picker" = {
              compact_open_near_click = true;
              compact_placement = "attached";
              compact_position = "auto";
              desktop_open_near_click = true;
              desktop_placement = "attached";
              desktop_position = "auto";
              wide_open_near_click = true;
              wide_placement = "attached";
              wide_position = "auto";
            };
          };
        };
      };
    };

    # Plugin Dependencies
    home.packages = with pkgs; [
      # Official
      bitwarden-cli # Bitwarden

      # Community
      gcc # Game Launcher
      udiskie # Udiskie Manager
    ];
  };
}
