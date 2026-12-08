{
  config,
  inputs,
  ...
}: {
  flake.nixosConfigurations.nixMachine = inputs.nixpkgs.lib.nixosSystem {
    modules = builtins.attrValues config.hostModules.nixMachine;
  };
}
