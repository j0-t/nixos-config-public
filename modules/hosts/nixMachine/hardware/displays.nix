_: {
  hostModules.nixMachine.displays = _: {
    # Example dual-monitor configuration.
    # Adjust output names, resolutions, refresh rates and coordinates
    # to match your monitor layout.
    displays = [
      {
        name = "DP-1";
        mode = "2560x1440@143.97";
        position = "origin";
        coordinates = {
          x = 0;
          y = 0;
        };
      }
      {
        name = "DP-2";
        mode = "1920x1080@144";
        position = "right";
        coordinates = {
          x = 2560;
          y = 180;
        };
      }
    ];
  };
}
