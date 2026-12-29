# User Configurations
{ pkgs, ... }: {
  imports = [ ./lysan ];
  programs.zsh.enable = true;
  users.defaultUserShell = pkgs.zsh;
  home-manager.useUserPackages = true;
}
