{self, ...}: {
  programModules.file-management.fzf = {
    config,
    lib,
    pkgs,
    ...
  }: {
    config = lib.mkIf config.features.programs.file-management.fzf.enable {
      environment.systemPackages = [
        self.packages.${pkgs.stdenv.hostPlatform.system}.fzf
      ];
    };
  };

  perSystem = {pkgs, ...}: {
    packages.fzf = pkgs.fzf;
  };
}
