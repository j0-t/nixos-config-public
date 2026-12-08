{self, ...}: {
  programModules.monitoring.nvtop = {
    config,
    lib,
    pkgs,
    ...
  }: {
    config = lib.mkIf config.features.programs.monitoring.nvtop.enable {
      environment.systemPackages = [
        self.packages.${pkgs.stdenv.hostPlatform.system}.nvtop
      ];
    };
  };

  perSystem = {pkgs, ...}: {
    packages.nvtop = pkgs.nvtopPackages.full;
  };
}
