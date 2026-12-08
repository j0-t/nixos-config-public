{
  self,
  config,
  inputs,
  lib,
  ...
}: {
  options.nvfModules = lib.mkOption {
    type = lib.types.lazyAttrsOf lib.types.deferredModule;
    default = {};
    description = "Reusable NVF configuration modules.";
  };

  config = {
    programModules.development.nvf = {
      config,
      lib,
      pkgs,
      ...
    }: {
      config = lib.mkIf config.features.programs.development.nvf.enable {
        environment.systemPackages = [
          self.packages.${pkgs.stdenv.hostPlatform.system}.myNvf
        ];

        environment.variables = {
          EDITOR = "nvim";
          VISUAL = "nvim";
        };
      };
    };

    perSystem = {pkgs, ...}: {
      packages.myNvf =
        (inputs.nvf.lib.neovimConfiguration {
          inherit pkgs;

          modules = with config.nvfModules; [
            editor
            languages
            appearance
            plugins
            keymaps
            opacity
          ];
        }).neovim;
    };
  };
}
