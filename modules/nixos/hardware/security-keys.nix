{ config, lib, pkgs, ... }: {
  options = {
    modules.hardware.securityKeys.enable = lib.mkEnableOption "hardware security key support";
  };

  config = lib.mkIf config.modules.hardware.securityKeys.enable {
    services = {
      pcscd.enable = true; # PC/SC (Smart Card) Middleware
      udev.packages = [ pkgs.yubikey-personalization ]; # YubiKey Non-Root Access
    };
  };
}
