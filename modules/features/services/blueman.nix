_: {
  serviceModules.blueman = {
    config,
    lib,
    ...
  }: {
    config = lib.mkIf config.features.services.blueman.enable {
      services.blueman.enable = true;
    };
  };
}
