{
  self,
  inputs,
  ...
}: {
  programModules.monitoring.fastfetch = {
    config,
    lib,
    pkgs,
    ...
  }: {
    config = lib.mkIf config.features.programs.monitoring.fastfetch.enable {
      environment.systemPackages = [
        self.packages.${pkgs.stdenv.hostPlatform.system}.fastfetch
      ];
    };
  };

  perSystem = {pkgs, ...}: {
    packages.fastfetch = inputs.wrapper-modules.wrappers.fastfetch.wrap {
      inherit pkgs;

      settings = {
        modules = [
          "title"
          "separator"
          "os"
          "host"
          "kernel"
          "uptime"
          "packages"
          "shell"
          "display"
          "wm"
          "terminal"
          "cpu"
          "gpu"
          "memory"
          "swap"
          "disk"
          "break"
          "colors"
        ];
      };
    };
  };
}
