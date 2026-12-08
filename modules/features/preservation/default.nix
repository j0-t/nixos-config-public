{inputs, ...}: {
  flake.nixosModules.preservation = {
    imports = [
      inputs.preservation.nixosModules.default
    ];

    preservation = {
      enable = true;

      preserveAt."/persistent" = {
        directories = [
          {
            directory = "/var/lib/nixos";
            inInitrd = true;
          }
        ];

        files = [
          {
            file = "/etc/machine-id";
            inInitrd = true;
          }

          {
            file = "/var/lib/systemd/random-seed";
            how = "symlink";
            inInitrd = true;
            configureParent = true;
          }
        ];
      };
    };

    systemd.suppressedSystemUnits = [
      "systemd-machine-id-commit.service"
    ];
  };
}
