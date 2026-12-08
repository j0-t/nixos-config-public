_: {
  programModules.gaming.steam = {
    config,
    lib,
    ...
  }: let
    cfg = config.features.programs.gaming.steam;
  in {
    options.features.programs.gaming.steam.autostart.enable =
      lib.mkEnableOption "Steam autostart";

    config = lib.mkIf (cfg.enable && cfg.autostart.enable) {
      environment.etc."xdg/autostart/steam.desktop".text = ''
        [Desktop Entry]
        Type=Application
        Name=Steam
        Exec=/run/current-system/sw/bin/steam -silent
        Terminal=false
      '';
    };
  };
}
