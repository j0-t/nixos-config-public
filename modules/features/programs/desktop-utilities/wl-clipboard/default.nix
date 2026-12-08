{self, ...}: {
  programModules.desktop-utilities.wl-clipboard = {
    config,
    lib,
    pkgs,
    ...
  }: {
    config = lib.mkIf config.features.programs.desktop-utilities.wl-clipboard.enable {
      environment.systemPackages = [
        self.packages.${pkgs.stdenv.hostPlatform.system}.wl-clipboard
      ];
    };
  };

  perSystem = {pkgs, ...}: {
    packages.wl-clipboard = pkgs.wl-clipboard;
  };
}
