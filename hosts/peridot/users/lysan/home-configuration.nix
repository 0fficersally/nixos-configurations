{ config, pkgs, nixos-secrets, ... }: {
  imports = [ ../../../../modules/home-manager ]; # Home Manager Modules

  modules = {
    environments = {
      terminal = {
        shells = {
          bash.enable = true;
          zsh.enable = true;
        };

        starship.enable = true; # Cross-Shell Prompt
      };
    };

    applications = {
      cli = {
        bat.enable = true; # File Viewer
        fastfetch.enable = true; # System Information Fetcher
        git.enable = true; # Version Control System
      };

      tui = {
        btop.enable = true; # Resource Monitor
        neovim.enable = true; # Text Editor
        yazi.enable = true; # File Manager
      };
    };
  };

  # Secret Provisioning
  sops = {
    defaultSopsFile = "${nixos-secrets}/secrets.yaml";
    age.keyFile = "${config.xdg.configHome}/sops/age/keys.txt";
    validateSopsFiles = false;
  };

  home = {
    stateVersion = "25.11"; # Version Compatibility
    username = "lysan";
    homeDirectory = "/home/lysan";

    packages = with pkgs; [
      # TUI Applications
      gdu # Disk Usage Analyser
      podman-tui # Container Dashboard
    ];
  };

  systemd.user.services.mbsync.unitConfig.After = [ "sops-nix.service" ];

  programs = {
    home-manager.enable = true; # Manage Itself
  };
}
