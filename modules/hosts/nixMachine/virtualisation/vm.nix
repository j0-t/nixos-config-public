_: {
  hostModules.nixMachine.vm = _: {
    virtualisation.vmVariant = {lib, ...}: {
      users.users.user = {
        hashedPasswordFile = lib.mkForce null;
        initialPassword = "test";
      };

      environment.sessionVariables = {
        WLR_RENDERER_ALLOW_SOFTWARE = "1";
      };
    };
  };
}
