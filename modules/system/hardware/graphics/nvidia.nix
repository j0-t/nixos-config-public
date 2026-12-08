_: {
  systemModules.nvidia = {
    config,
    lib,
    ...
  }: {
    config = lib.mkIf (builtins.elem "nvidia" config.services.xserver.videoDrivers) {
      hardware.nvidia = {
        open = lib.mkDefault true;
        modesetting.enable = true;
        powerManagement.enable = true;
      };
    };
  };
}
