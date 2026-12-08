{
  config,
  lib,
  ...
}: let
  inherit (config) serviceModules;
in {
  options.serviceModules = lib.mkOption {
    type = lib.types.attrsOf lib.types.deferredModule;
    default = {};
  };

  config.flake.nixosModules.services = {config, ...}: {
    imports = builtins.attrValues serviceModules;

    options.features.services =
      {
        enable = lib.mkEnableOption "services";
      }
      // lib.mapAttrs (name: _: {
        enable =
          lib.mkEnableOption name
          // {
            default = config.features.services.enable;
          };
      })
      serviceModules;
  };
}
