{
  self,
  inputs,
  ...
}: {
  programModules.monitoring.fetch = {
    config,
    lib,
    pkgs,
    ...
  }: {
    config = lib.mkIf config.features.programs.monitoring.fetch.enable {
      environment.systemPackages = [
        self.packages.${pkgs.stdenv.hostPlatform.system}.fetch
      ];
    };
  };

  perSystem = {system, ...}: {
    packages.fetch = inputs.nixpkgs-unstable.legacyPackages.${system}.fetch;
  };
}
