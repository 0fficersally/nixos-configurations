{ config, lib, ... }: {
  options = {
    modules.applications.gui.bedrockonlinux.enable = lib.mkEnableOption "the BedrockOnLinux Minecraft launcher";
  };

  config = lib.mkIf config.modules.applications.gui.bedrockonlinux.enable {
    services.flatpak = {
      remotes = lib.mkOptionDefault [ {
        name = "flatpark";
        location = "https://dl.flatpark.org/flatpark.flatpakrepo";
      } ];

      packages = [ {
        origin = "flatpark";
        appId = "io.github.wyze3306.BedrockOnLinux";
      } ];
    };
  };
}
