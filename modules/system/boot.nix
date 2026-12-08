_: {
  systemModules.boot = {
    pkgs,
    lib,
    ...
  }: {
    boot = {
      # Use the systemd-boot EFI boot loader.
      loader = {
        systemd-boot.enable = lib.mkDefault true;
        efi.canTouchEfiVariables = lib.mkDefault true;
      };

      # Use latest kernel.
      kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;
    };
  };
}
