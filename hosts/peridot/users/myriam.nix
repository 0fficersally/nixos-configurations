{ pkgs, ... }: {
  users.users.myriam = {
    isNormalUser = true;
    description = "Myriam";
    shell = "${pkgs.shadow}/bin/nologin";

    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDnKeSKAS6S2NRfLiy1jW9ZuB2f8S3ai3EvDKCjMGUvc Bitwarden"
    ];
  };
}
