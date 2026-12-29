{ ... }: {
  users.users.lysan = {
    isNormalUser = true;
    description = "Lysan";

    extraGroups = [
      "wheel" # System Administration
      "video" # Video Devices
      "adbusers" # Android Debug Bridge
      "scanner" # Image Scanners
      "lp" # Printers
      "networkmanager" # Network Connections
    ];
  };

  home-manager.users.lysan.imports = [ ./home-configuration.nix ];
}
