{
  config,
  lib,
  ...
}: let
  inherit (config) virtualisationModules;
in {
  options.virtualisationModules = lib.mkOption {
    type = lib.types.attrsOf lib.types.deferredModule;
    default = {};
  };

  config.flake.nixosModules.virtualisation = {
    imports = builtins.attrValues virtualisationModules;

    options.features.virtualisation =
      lib.mapAttrs (name: _: {
        enable = lib.mkEnableOption name;
      })
      virtualisationModules;
  };
}
