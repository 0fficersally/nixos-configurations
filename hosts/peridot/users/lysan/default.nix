{ ... }: {
  users.users.lysan = {
    isNormalUser = true;
    description = "Lysan";
    uid = 1000; # First User

    extraGroups = [
      "wheel" # System Administration
      "networkmanager" # Network Connections
    ];

    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIA91RVu8eWmqTWo+oW1H/nwpW78zQWIEgi//eniqgex/ NixOS"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJ2yTaohUW89vNZuR4nA46ftqM0BfrHDPrEXS2uQ52Yn Bitwarden"
    ];
  };

  home-manager.users.lysan.imports = [ ./home-configuration.nix ];
}
