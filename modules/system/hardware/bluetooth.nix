_: {
  systemModules.bluetooth = {lib, ...}: {
    hardware.bluetooth = {
      enable = lib.mkDefault true;
      powerOnBoot = lib.mkDefault true;
    };
  };
}
