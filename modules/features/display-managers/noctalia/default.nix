{
  config,
  inputs,
  ...
}: let
  users = builtins.attrNames config.userModules;
in {
  displayManagerModules.noctalia = {
    config,
    lib,
    ...
  }: {
    imports = [
      inputs.noctalia-greeter.nixosModules.default
    ];

    services.displayManager.noctalia-greeter = {
      enable = true;

      passwordless-sync-users =
        lib.filter (
          name:
            builtins.hasAttr name config.users.users
            && config.users.users.${name}.isNormalUser
        )
        users;

      settings = {
        # Greeter configuration
      };
    };
  };
}
