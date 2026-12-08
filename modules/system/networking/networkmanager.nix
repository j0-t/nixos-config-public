_: {
  systemModules.networkmanager = {lib, ...}: {
    networking.networkmanager.enable = lib.mkDefault true;

    # Prevent boot from waiting for network connectivity.
    systemd.services.NetworkManager-wait-online.enable =
      lib.mkDefault false;
  };
}
