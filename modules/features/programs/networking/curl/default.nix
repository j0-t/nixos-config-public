{self, ...}: {
  programModules.networking.curl = {
    config,
    lib,
    pkgs,
    ...
  }: {
    config = lib.mkIf config.features.programs.networking.curl.enable {
      environment.systemPackages = [
        self.packages.${pkgs.stdenv.hostPlatform.system}.curl
      ];
    };
  };

  perSystem = {pkgs, ...}: {
    packages.curl = pkgs.curl;
  };
}
