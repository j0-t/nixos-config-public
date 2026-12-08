{self, ...}: {
  programModules.desktop-utilities.playerctl = {
    config,
    lib,
    pkgs,
    ...
  }: {
    config = lib.mkIf config.features.programs.desktop-utilities.playerctl.enable {
      environment.systemPackages = [
        self.packages.${pkgs.stdenv.hostPlatform.system}.playerctl
      ];
    };
  };

  perSystem = {pkgs, ...}: {
    packages.playerctl = pkgs.playerctl;
  };
}
