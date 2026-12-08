{
  self,
  inputs,
  ...
}: {
  programModules.gaming.steam = {
    config,
    lib,
    pkgs,
    ...
  }: {
    config = lib.mkIf config.features.programs.gaming.steam.enable {
      programs.steam = {
        enable = true;

        package = self.packages.${pkgs.stdenv.hostPlatform.system}.steam;

        extraCompatPackages = [
          self.packages.${pkgs.stdenv.hostPlatform.system}.proton-ge-bin
        ];
      };
    };
  };

  perSystem = {
    lib,
    system,
    ...
  }: let
    pkgsUnstable = import inputs.nixpkgs-unstable {
      inherit system;

      config.allowUnfreePredicate = package:
        builtins.elem (lib.getName package) [
          "steam"
          "steam-unwrapped"
        ];
    };

    pkgsMaster = inputs.nixpkgs-master.legacyPackages.${system};
  in {
    packages = {
      inherit (pkgsUnstable) steam;
      inherit (pkgsMaster) proton-ge-bin;
    };
  };
}
