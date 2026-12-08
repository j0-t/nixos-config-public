{
  self,
  inputs,
  ...
}: {
  virtualisationModules.vm-curator = {
    config,
    lib,
    pkgs,
    ...
  }: {
    config = lib.mkIf config.features.virtualisation.vm-curator.enable {
      environment.systemPackages = [
        self.packages.${pkgs.stdenv.hostPlatform.system}.vm-curator
      ];
    };
  };

  perSystem = {pkgs, ...}: {
    packages.vm-curator = inputs.wrapper-modules.lib.wrapPackage {
      inherit pkgs;

      package = pkgs.vm-curator;

      # Runtime dependencies
      runtimePkgs = with pkgs; [
        qemu_kvm
        swtpm
      ];
    };
  };
}
