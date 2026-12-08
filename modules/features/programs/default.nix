{
  config,
  lib,
  ...
}: let
  inherit (config) programModules;
in {
  options.programModules = lib.mkOption {
    type = lib.types.attrsOf (
      lib.types.attrsOf lib.types.deferredModule
    );
    default = {};
  };

  config.flake.nixosModules.programs = {config, ...}: {
    imports =
      lib.concatMap
      builtins.attrValues
      (builtins.attrValues programModules);

    options.features.programs =
      {
        enable = lib.mkEnableOption "programs";
      }
      // lib.mapAttrs (group: modules:
        {
          enable =
            lib.mkEnableOption group
            // {
              default = config.features.programs.enable;
            };
        }
        // lib.mapAttrs (name: _: {
          enable =
            lib.mkEnableOption name
            // {
              default = config.features.programs.${group}.enable;
            };
        })
        modules)
      programModules;
  };
}
