_: {
  serviceModules.udisks2 = {
    config,
    lib,
    ...
  }: {
    config = lib.mkIf config.features.services.udisks2.enable {
      services.udisks2.enable = true;
    };
  };
}
