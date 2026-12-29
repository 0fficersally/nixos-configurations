# Secure Shell Client
{ config, lib, ... }: {
  options = {
    modules.applications.cli.openssh.enable = lib.mkEnableOption "the OpenSSH SSH client";
  };

  config = lib.mkIf config.modules.applications.cli.openssh.enable {
    sops.secrets = let homeDirectory = config.home.homeDirectory; in {
      "ssh-keys/hosts/peridot".path = "${homeDirectory}/.ssh/id_ed25519_peridot";
      "ssh-keys/hosts/ruby".path = "${homeDirectory}/.ssh/id_ed25519_ruby";
      "ssh-keys/services/github".path = "${homeDirectory}/.ssh/id_ed25519_github";
    };

    programs.ssh = {
      enable = true;
      enableDefaultConfig = false;

      settings = {
        # Defaults

        "Host *" = {
          AddKeysToAgent = "no";
          Compression = "no";
          ControlMaster = "no";
          ControlPath = "~/.ssh/master-%r@%n:%p";
          ControlPersist = "no";
          ForwardAgent = "no";
          HashKnownHosts = "no";
          ServerAliveCountMax = 3;
          ServerAliveInterval = 0;
          UserKnownHostsFile = "~/.ssh/known_hosts";
        };

        # Hosts

        # Home Server
        "Host peridot" = {
          AddKeysToAgent = "yes";
          HostName = "10.0.0.4";
          IdentityFile = config.sops.secrets."ssh-keys/hosts/peridot".path;
        };

        # Remote Server
        "Host ruby" = {
          AddKeysToAgent = "yes";
          HostName = "ruby.zerofisher.dev";
          IdentityFile = config.sops.secrets."ssh-keys/hosts/ruby".path;
        };

        # Services

        # Git Remote
        "Host github.com" = {
          IdentitiesOnly = "yes";

          IdentityFile = [
            "~/.ssh/id_ed25519_yubikey_github"
            config.sops.secrets."ssh-keys/services/github".path # Fallback
          ];
        };
      };
    };
  };
}
