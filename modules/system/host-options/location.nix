_: {
  systemModules.location = {lib, ...}: {
    options.host.location = {
      city = lib.mkOption {
        type = lib.types.str;
        default = "";
        description = "City where the host is located.";
      };

      country = lib.mkOption {
        type = lib.types.str;
        default = "";
        description = "Country where the host is located.";
      };
    };
  };
}
