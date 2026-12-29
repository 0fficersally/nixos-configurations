{ pkgs, ... }: {
  users.users.christophe = {
    isNormalUser = true;
    description = "Christophe";
    shell = "${pkgs.shadow}/bin/nologin";

    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFFPeK8xDuP8yTqQOfzBE4yHvI/HE/6fRlHNvMYXzPPN Bitwarden"
    ];
  };
}
