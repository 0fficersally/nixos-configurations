{ pkgs, nixos-secrets, ... }: {
  imports = [
    ./hardware-configuration.nix # Detected Hardware
    ./users # User Configurations
    ../../modules/nixos # NixOS Modules
  ];

  system.stateVersion = "25.11"; # Version Compatibility
  nixpkgs.config.allowUnfreePackages = [ "hplip" ];

  modules = {
    specialisations = {
      thomasMore.enable = true; # University of Applied Sciences
    };

    hardware = {
      gpus.amd.enable = true;
      securityKeys.enable = true;
    };

    environments = {
      desktop = {
        displayManagers.noctaliaGreeter.enable = true; # greetd Greeter

        # Wayland
        compositors = {
          gamescope.enable = true;
          niri.enable = true;
          umbriel.enable = true;
        };

        shells.noctalia.enable = true;
      };
    };

    applications = {
      cli = {
        podman.enable = true; # Container Engine
      };

      gui = {
        netbird.enable = true; # Mesh VPN Client
        qbittorrent.enable = true; # BitTorrent Client
        steam.enable = true; # Gaming Platform
        virt-manager.enable = true; # Virtual Machine Manager
        windscribe.enable = true; # Consumer VPN Client
      };

      web = {
        homepage.enable = true; # Application Dashboard
      };
    };
  };

  hardware = {
    # BlueZ
    bluetooth = {
      enable = true;

      settings.General = {
        Enable = "Media,Sink,Socket,Source"; # Profiles
        Experimental = true; # Battery Service
      };

      powerOnBoot = true;
    };

    opentabletdriver.enable = true; # Graphics Tablets

    # Image Scanners
    sane = {
      enable = true;
      extraBackends = with pkgs; [ hplipWithPlugin ];
    };
  };

  fileSystems."/mnt/Games" = {
    device = "/dev/disk/by-uuid/a592a002-3d83-44ff-a293-60884e4b2cf3";
    fsType = "ext4";
    options = [ "defaults" "nofail" ];
  };

  time.timeZone = "Europe/Brussels";

  boot = {
    loader = {
      efi.canTouchEfiVariables = true;

      grub = {
        enable = true;
        efiSupport = true;
        device = "nodev";

        extraEntries = ''
          menuentry "Reboot System" {
            reboot
          }

          menuentry "Shut Down System" {
            halt
          }
        '';
      };
    };

    kernelPackages = pkgs.linuxPackages_latest; # Latest Kernel

    initrd.luks.devices = {
      # Root
      luks-7c9856cc-c7df-428b-8b55-f8c9f2c6e46f = {
        crypttabExtraOpts = [ "fido2-device=auto" ];
      };

      # Swap
      luks-68cd8be7-08ff-45ad-a888-a23dc0800fed = {
        device = "/dev/disk/by-uuid/68cd8be7-08ff-45ad-a888-a23dc0800fed";
        crypttabExtraOpts = [ "fido2-device=auto" ];
      };
    };
  };

  security = {
    rtkit.enable = true; # Real-Time Scheduling (PipeWire)
    polkit.enable = true; # Privilege Authorisation
  };

  # Internationalisation
  i18n = {
    defaultLocale = "en_GB.UTF-8";

    extraLocaleSettings = {
      LC_ADDRESS = "nl_BE.UTF-8";
      LC_IDENTIFICATION = "nl_BE.UTF-8";
      LC_MEASUREMENT = "nl_BE.UTF-8";
      LC_MONETARY = "nl_BE.UTF-8";
      LC_NAME = "nl_BE.UTF-8";
      LC_NUMERIC = "nl_BE.UTF-8";
      LC_PAPER = "nl_BE.UTF-8";
      LC_TELEPHONE = "nl_BE.UTF-8";
      LC_TIME = "nl_BE.UTF-8";
    };
  };

  console.keyMap = "be-latin1"; # Keyboard Layout

  networking = {
    hostName = "lapis";

    networkmanager = {
      enable = true;
      wifi.powersave = true;
    };
  };

  # Secret Provisioning
  sops = {
    defaultSopsFile = "${nixos-secrets}/secrets.yaml";

    age = {
      sshKeyPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];
      keyFile = "/var/lib/sops-nix/key.txt";
      generateKey = true;
    };

    validateSopsFiles = false;
  };

  environment.systemPackages = with pkgs; [
    # CLI Applications
    age # Encryption Tool
    android-tools # Android SDK Platform-Tools
    hydra-check # Package Build Status Checker
    nixfmt # Nix Formatter
    nurl # Nix Fetcher Call Generator
    sops # Secret Management
    tree # Recursive Directory Listing
  ];

  nix = {
    settings.experimental-features = [ "nix-command" "flakes" ];

    # Garbage Collection
    gc = {
      options = "--delete-older-than 30d";
      automatic = true;
      dates = "Sun 19:00";
    };

    # Storage Optimisation
    optimise = {
      automatic = true;
      dates = "Sun 19:30";
    };
  };

  services = {
    # Multimedia Framework
    pipewire = {
      enable = true;

      # Linux Audio Subsystem
      alsa = {
        enable = true;
        support32Bit = true; # Backwards Compatibility
      };

      pulse.enable = true; # PulseAudio Emulation
    };

    gnome.gnome-keyring.enable = true; # Secret Service Provider
    flatpak.enable = true; # Application Packaging and Sandboxing System
    udisks2.enable = true; # External Storage Device Management
    ratbagd.enable = true; # Input Device Configuration
    printing.enable = true; # CUPS
    resolved.enable = true; # Network Name Resolution

    # Service Discovery (mDNS)
    avahi = {
      enable = true;
      nssmdns4 = true; # IPv4 NSS Plugin
      openFirewall = true; # UDP 5353
    };
  };

  programs = {
    gnupg.agent.enable = true; # GNU Privacy Guard
    localsend.enable = true; # LAN File Sharing (TCP/UDP 53317)
  };
}
