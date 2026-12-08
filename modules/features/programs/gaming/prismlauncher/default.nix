{self, ...}: {
  programModules.gaming.prismlauncher = {
    config,
    lib,
    pkgs,
    ...
  }: {
    config = lib.mkIf config.features.programs.gaming.prismlauncher.enable {
      environment.systemPackages = [
        self.packages.${pkgs.stdenv.hostPlatform.system}.prismlauncher
      ];
    };
  };

  perSystem = {pkgs, ...}: {
    packages.prismlauncher = pkgs.prismlauncher;
  };
}
