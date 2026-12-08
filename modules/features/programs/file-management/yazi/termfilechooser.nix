{
  programModules.file-management.yazi = {
    config,
    lib,
    pkgs,
    ...
  }: {
    config = lib.mkIf config.features.programs.file-management.yazi.enable {
      xdg.portal.extraPortals = [
        pkgs.xdg-desktop-portal-termfilechooser
      ];

      environment.etc."xdg/xdg-desktop-portal-termfilechooser/config".text = ''
        [filechooser]
        cmd=${pkgs.xdg-desktop-portal-termfilechooser}/share/xdg-desktop-portal-termfilechooser/yazi-wrapper.sh
        env=PATH="/run/current-system/sw/bin:$PATH"
        env=TERMCMD=kitty --class termfilechooser
        default_dir=$HOME
        open_mode=suggested
        save_mode=last
      '';
    };
  };
}
