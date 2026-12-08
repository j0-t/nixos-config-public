_: {
  systemModules.zram = {lib, ...}: {
    zramSwap.enable = lib.mkDefault true;
  };
}
