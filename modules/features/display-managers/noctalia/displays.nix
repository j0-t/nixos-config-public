_: {
  displayManagerModules.noctalia = {
    config,
    lib,
    ...
  }: {
    services.displayManager.noctalia-greeter.settings.output = {
      layout = lib.concatMapStringsSep "; " (
        display: "${display.name}:${toString display.coordinates.x},${toString display.coordinates.y}"
      ) (builtins.filter (display: display.coordinates != null) config.displays);

      scales =
        lib.concatMapStringsSep "; " (
          display: "${display.name}:${toString display.scale}"
        )
        config.displays;
    };
  };
}
