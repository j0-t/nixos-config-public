_: {
  systemModules.displays = {lib, ...}: {
    options.displays = lib.mkOption {
      default = [];

      type = lib.types.listOf (
        lib.types.submodule {
          options = {
            name = lib.mkOption {
              type = lib.types.str;
            };

            mode = lib.mkOption {
              type = lib.types.str;
              default = "preferred";
            };

            position = lib.mkOption {
              type = lib.types.enum [
                "origin"
                "left"
                "right"
                "auto"
              ];
              default = "auto";
            };

            coordinates = lib.mkOption {
              type = lib.types.nullOr (
                lib.types.submodule {
                  options = {
                    x = lib.mkOption {
                      type = lib.types.int;
                    };

                    y = lib.mkOption {
                      type = lib.types.int;
                    };
                  };
                }
              );

              default = null;
            };

            scale = lib.mkOption {
              type = lib.types.number;
              default = 1;
            };
          };
        }
      );

      description = "Host-specific display configuration, ordered by priority.";
    };
  };
}
