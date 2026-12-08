_: {
  programModules.communication.nixcord = {
    config,
    lib,
    ...
  }: let
    cfg = config.features.programs.communication.nixcord;
  in {
    options.features.programs.communication.nixcord.autostart.enable =
      lib.mkEnableOption "Discord autostart";

    config = lib.mkIf (cfg.enable && cfg.autostart.enable) {
      environment.etc."xdg/autostart/discord.desktop".text = ''
        [Desktop Entry]
        Type=Application
        Name=Discord
        Exec=/run/current-system/sw/bin/discord --start-minimized
        Terminal=false
      '';
    };
  };
}
