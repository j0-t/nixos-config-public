{self, ...}: {
  programModules.file-management.fd = {
    config,
    lib,
    pkgs,
    ...
  }: {
    config = lib.mkIf config.features.programs.file-management.fd.enable {
      environment.systemPackages = [
        self.packages.${pkgs.stdenv.hostPlatform.system}.fd
      ];
    };
  };

  perSystem = {pkgs, ...}: {
    packages.fd = pkgs.fd;
  };
}
