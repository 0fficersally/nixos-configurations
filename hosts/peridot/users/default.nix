# User Configurations
{ pkgs, ... }: {
  imports = [
    # Privileged
    ./lysan

    # Unprivileged
    ./christophe.nix
    ./lyla.nix
    ./myriam.nix
  ];

  programs.zsh.enable = true;
  users.defaultUserShell = pkgs.zsh;
  home-manager.useUserPackages = true;
}
