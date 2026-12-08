{config, ...}: {
  flake.nixosModules.user = {
    imports = builtins.attrValues config.userModules.user;
  };
}
