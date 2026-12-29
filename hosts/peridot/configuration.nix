{ pkgs, nixos-secrets, ... }: {
  imports = [
    ./hardware-configuration.nix # Detected Hardware
    ./users # User Configurations
    ../../modules/nixos # NixOS Modules
  ];

  system.stateVersion = "25.11"; # Version Compatibility

  modules = {
    applications = {
      cli = {
        podman.enable = true; # Container Engine
      };
    };
  };

  time.timeZone = "Europe/Brussels";

  boot = {
    loader = {
      efi.canTouchEfiVariables = true;
      systemd-boot.enable = true;
    };

    kernelPackages = pkgs.linuxPackages_latest; # Latest Kernel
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
    hostName = "peridot";

    networkmanager = {
      enable = true;

      ensureProfiles.profiles = {
        # Static Link Aggregation
        bond0 = {
          connection = {
            id = "bond0";
            type = "bond";
            interface-name = "bond0";
          };

          bond = {
            mode = "balance-xor";
            xmit_hash_policy = "layer2+3";
            miimon = "100";
          };

          ipv4.method = "auto"; # DHCP
          ipv6.method = "disabled";
        };

        enp5s0.connection = {
          id = "enp5s0";
          type = "ethernet";
          interface-name = "enp5s0";
          port-type = "bond";
          controller = "bond0";
        };

        enp6s0.connection = {
          id = "enp6s0";
          type = "ethernet";
          interface-name = "enp6s0";
          port-type = "bond";
          controller = "bond0";
        };

        enp7s0.connection = {
          id = "enp7s0";
          type = "ethernet";
          interface-name = "enp7s0";
          port-type = "bond";
          controller = "bond0";
        };

        enp8s0.connection = {
          id = "enp8s0";
          type = "ethernet";
          interface-name = "enp8s0";
          port-type = "bond";
          controller = "bond0";
        };
      };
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
    tree # Recursive Directory Listing
  ];

  nix = {
    settings.experimental-features = [ "nix-command" "flakes" ];

    # Garbage Collection
    gc = {
      options = "--delete-older-than 30d";
      automatic = true;
      dates = "Sun 02:00";
    };

    # Storage Optimisation
    optimise = {
      automatic = true;
      dates = "Sun 02:30";
    };
  };

  services = {
    openssh = {
      enable = true;

      settings = {
        PermitRootLogin = "no";
        KbdInteractiveAuthentication = false;
        PasswordAuthentication = false;
      };
    };
  };
}
