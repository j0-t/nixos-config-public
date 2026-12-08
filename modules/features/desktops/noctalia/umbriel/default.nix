{
  self,
  inputs,
  ...
}: {
  noctaliaModules.umbriel = {pkgs, ...}: {
    imports = [
      inputs.umbriel.nixosModules.default
    ];

    programs.umbriel = {
      enable = true;
      package = self.packages.${pkgs.stdenv.hostPlatform.system}.umbriel;
    };
  };

  perSystem = {
    pkgs,
    system,
    ...
  }: {
    packages.umbriel = inputs.wrapper-modules.wrappers.umbriel.wrap {
      inherit pkgs;

      package = inputs.umbriel.packages.${system}.default;

      settings = import ./_settings {
        inherit inputs;
      };
    };
  };
}
