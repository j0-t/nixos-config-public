_: {
  perSystem = {lib, ...}: {
    options.themeTargets = lib.mkOption {
      type = lib.types.attrsOf (
        lib.types.submodule {
          options = {
            template = lib.mkOption {
              type = lib.types.path;
            };

            output = lib.mkOption {
              type = lib.types.str;
            };

            reload = lib.mkOption {
              type = lib.types.str;
              default = "";
            };

            postAction = lib.mkOption {
              type = lib.types.str;
              default = "";
            };
          };
        }
      );

      default = {};
      description = "Application theme targets.";
    };
  };
}
