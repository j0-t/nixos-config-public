{self, ...}: {
  programModules.file-management.tree = {
    config,
    lib,
    pkgs,
    ...
  }: {
    config = lib.mkIf config.features.programs.file-management.tree.enable {
      environment.systemPackages = [
        self.packages.${pkgs.stdenv.hostPlatform.system}.tree
      ];
    };
  };

  perSystem = {pkgs, ...}: {
    packages.tree = pkgs.tree;
  };
}
