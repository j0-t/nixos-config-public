{
  self,
  inputs,
  ...
}: {
  noctaliaModules.shell = {
    config,
    lib,
    pkgs,
    ...
  }: let
    inherit (config.host.location) city country;
  in {
    imports = [
      inputs.noctalia.nixosModules.default
    ];

    programs.noctalia = {
      enable = true;

      systemd = {
        enable = true;
        target = "umbriel-session.target";
      };

      package = self.packages.${pkgs.stdenv.hostPlatform.system}.noctalia.wrap {
        settings = {
          location.address = "${city}, ${country}";

          lockscreen_widgets = import ./_settings/lockscreen-widgets.nix {
            inherit lib;
            inherit (config) displays;
          };
        };
      };
    };

    systemd.user.services.noctalia.after = lib.mkForce [
      "umbriel.service"
    ];

    programs.gpu-screen-recorder.enable = true;

    hardware.i2c.enable = true;
  };

  perSystem = {
    config,
    lib,
    pkgs,
    system,
    ...
  }: {
    packages.noctalia = inputs.wrapper-modules.wrappers.noctalia.wrap {
      inherit pkgs;

      package = inputs.noctalia.packages.${system}.default;

      runtimePkgs = [
        pkgs.ddcutil
        pkgs.slurp
      ];

      settings = import ./_settings {
        inherit inputs lib;
        targets = config.themeTargets;
      };
    };
  };
}
