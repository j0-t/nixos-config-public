{self, ...}: {
  programModules.networking.wget = {
    config,
    lib,
    pkgs,
    ...
  }: {
    config = lib.mkIf config.features.programs.networking.wget.enable {
      environment.systemPackages = [
        self.packages.${pkgs.stdenv.hostPlatform.system}.wget
      ];
    };
  };

  perSystem = {pkgs, ...}: {
    packages.wget = pkgs.wget;
  };
}
