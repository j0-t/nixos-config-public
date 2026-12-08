_: {
  serviceModules.power-profiles = {
    config,
    lib,
    ...
  }: {
    config = lib.mkIf config.features.services.power-profiles.enable {
      services.power-profiles-daemon.enable = true;
    };
  };
}
