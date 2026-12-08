{self, ...}: {
  programModules.file-management.ripgrep = {
    config,
    lib,
    pkgs,
    ...
  }: {
    config = lib.mkIf config.features.programs.file-management.ripgrep.enable {
      environment.systemPackages = [
        self.packages.${pkgs.stdenv.hostPlatform.system}.ripgrep
      ];
    };
  };

  perSystem = {pkgs, ...}: {
    packages.ripgrep = pkgs.ripgrep;
  };
}
