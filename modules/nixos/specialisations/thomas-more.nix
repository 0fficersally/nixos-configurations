# University of Applied Sciences
{ config, lib, ... }: {
  options = {
    modules.specialisations.thomasMore.enable = lib.mkEnableOption "the Thomas More specialisation";
  };

  config = lib.mkIf config.modules.specialisations.thomasMore.enable {
    specialisation.thomas-more.configuration = {
      programs.openvpn3.enable = true; # OpenVPN 3 Client

      home-manager.users.lysan = { pkgs, ... }: {
        nixpkgs.config.allowUnfreePackages = [
          "cisco-packet-tracer"
          "CiscoPacketTracer_901_Ubuntu_64bit.deb"
        ];

        programs.noctalia.settings = {
          plugins.enabled = [ "vinioli/openvpn3" ];

          plugin_settings."vinioli/openvpn3" = {
            default_profile = "Thomas More";
            display_mode = "icon";
            notifications = false;
            picker_open_near_click = true;
            picker_placement = "attached";
            picker_position = "auto";
          };

          widget = {
            bar.type = "vinioli/openvpn3:bar";
            bar_2.type = "vinioli/openvpn3:bar";
          };

          bar.default.end = lib.mkOrder 1000 [ "bar" ];
        };

        home.packages = with pkgs; [
          cisco-packet-tracer_9 # Network Simulation Tool
        ];
      };
    };
  };
}
