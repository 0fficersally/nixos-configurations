{ pkgs, ... }: {
  users.users.lyla = {
    isNormalUser = true;
    description = "Lyla";
    shell = "${pkgs.shadow}/bin/nologin";

    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINy+IhKcQ9WfEQgkhMChf+4leZR+WovGvIH3tY44ishl Bitwarden"
    ];
  };
}
