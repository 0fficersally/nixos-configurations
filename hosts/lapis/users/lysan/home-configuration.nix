{ config, lib, pkgs, nixos-secrets, ... }: {
  imports = [ ../../../../modules/home-manager ]; # Home Manager Modules

  nixpkgs.config = {
    rocmSupport = true; # AMD GPU Computing Stack

    allowUnfreePackages = [
      "obsidian"
      "osu-lazer-bin"
      "steam-unwrapped"
      "tetrio-desktop"
    ];
  };

  modules = {
    # Background Services
    daemons = {
      mpd.enable = true; # Music Player Daemon
    };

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
        asciinema.enable = true; # Terminal Session Recorder
        bat.enable = true; # File Viewer
        fastfetch.enable = true; # System Information Fetcher
        git.enable = true; # Version Control System
        github.enable = true; # GitHub Command-Line Tool
        openssh.enable = true; # Secure Shell Client
        whipper.enable = true; # CD-DA Ripper
        yt-dlp.enable = true; # Audio and Video Downloader
      };

      tui = {
        btop.enable = true; # Resource Monitor
        cava.enable = true; # Audio Visualiser
        lazygit.enable = true; # Git Client
        neovim.enable = true; # Text Editor
        rmpc.enable = true; # MPD Client
        wiremix.enable = true; # PipeWire Audio Mixer
        yazi.enable = true; # File Manager
      };

      gui = {
        anki.enable = true; # Flashcard Program
        bedrockonlinux.enable = true; # Minecraft Launcher
        bottles.enable = true; # Wine Prefix Manager
        cryptomator.enable = true; # Cloud Storage Encryption Program
        dbeaver.enable = true; # Database Management Tool
        dolphin.enable = true; # File Manager
        easyeffects.enable = true; # Audio Manipulation Tool
        floorp.enable = true; # Web Browser (Gecko Engine)
        geeqie.enable = true; # Image Viewer and Organiser
        helium.enable = true; # Web Browser (Blink Engine)
        kitty.enable = true; # Terminal Emulator
        ludusavi.enable = true; # Game Save Data Backup Tool
        nextcloud.enable = true; # File Synchronisation Client
        obsidian.enable = true; # Personal Knowledge Base
        obsStudio.enable = true; # Screen Recording and Livestreaming Software
        prismLauncher.enable = true; # Minecraft Launcher
        sober.enable = true; # Roblox Player (Gaming Platform)
        thunderbird.enable = true; # PIM Suite
        vesktop.enable = true; # Discord (Social Platform)
        zed.enable = true; # Code Editor
      };
    };

    # UI Customisation
    appearance = {
      fonts.enable = true; # Typography
      toolkits.enable = true; # Widget Toolkits
      pointer.enable = true; # Mouse Pointer
    };
  };

  # Secret Provisioning
  sops = {
    defaultSopsFile = "${nixos-secrets}/secrets.yaml";
    age.keyFile = "${config.xdg.configHome}/sops/age/keys.txt";
    validateSopsFiles = false;
    secrets."api-keys/wakatime" = { };
  };

  home = {
    stateVersion = "25.11"; # Version Compatibility
    username = "lysan";
    homeDirectory = "/home/lysan";

    packages = with pkgs; [
      # CLI Applications
      _7zz # File Archiver (7-Zip)
      croc # File Sharing
      libqalculate # Multipurpose Calculator
      tio # Serial Terminal Emulator
      yubikey-manager # YubiKey Configuration Tool

      # TUI Applications
      bluetui # Bluetooth Manager
      gdu # Disk Usage Analyser
      podman-tui # Container Dashboard
      wifitui # Wi-Fi Manager

      # GUI Applications
      audacity # Audio Editor
      bitwarden-desktop # Password Manager
      blender # 3D Creation Suite
      brush-splat # 3D Reconstruction Engine
      cemu # Wii U Emulator
      colmap # SfM and MVS Pipeline
      dolphin-emu # GameCube and Wii Emulator
      eden # Nintendo Switch Emulator
      eid-mw # Belgian Electronic ID Middleware
      gimp3 # Image Manipulation
      godot # Game Engine
      heroic # Multiplatform Game Launcher
      inkscape # Vector Graphics Editor
      itch # Indie Game Launcher
      kdePackages.ark # Archive Manager
      kdePackages.kdenlive # Video Editor
      krita # Digital Painting
      libreoffice # Office Suite
      meld # File Comparison
      mgba # Game Boy Advance Emulator
      musescore # Music Notation
      naps2 # Document Scanner
      openutau # Singing Synthesiser
      osu-lazer-bin # Rhythm Game
      piper # Gaming Mouse Configuration
      qalculate-qt # Multipurpose Calculator
      qbittorrent # BitTorrent Client
      qpwgraph # Audio Patchbay
      scrcpy # Android Remote Control
      tetrio-desktop # Online Stacker Game
      vlc # Media Player
      xournalpp # Note-Taking
      yaak # API Client
      yubioath-flutter # YubiKey Credential Management
    ];

    # WakaTime Configuration
    file.".wakatime.cfg".text = lib.generators.toINI { } {
      settings.api_key_vault_cmd = "cat ${config.sops.secrets."api-keys/wakatime".path}";
    };
  };

  xdg = {
    enable = true;

    userDirs = {
      createDirectories = true;
      desktop = null;
      publicShare = null;
    };

    mimeApps.enable = true;
  };

  systemd.user.services.mbsync.unitConfig.After = [ "sops-nix.service" ];

  services = {
    playerctld.enable = true; # MPRIS Media Controls

    # Application Packaging and Sandboxing System
    flatpak = {
      uninstallUnmanaged = true; # Avoid Accumulation

      packages = [
        "com.wonderlandengine.editor" # 3D Web Engine
      ];
    };

    mpris-proxy.enable = true; # Bluetooth Media Controls
  };

  programs = {
    home-manager.enable = true; # Manage Itself
  };
}
