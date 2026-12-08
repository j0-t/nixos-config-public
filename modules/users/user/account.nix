{
  userModules.user.account = {
    users.users.user = {
      isNormalUser = true;

      extraGroups = [
        "networkmanager"
        "wheel"
      ];
    };

    # Optional user avatar.
    # systemd.tmpfiles.rules = [
    #   "f+ /var/lib/AccountsService/users/user 0600 root root - [User]\nIcon=${./avatar.png}\n"
    # ];
  };
}
