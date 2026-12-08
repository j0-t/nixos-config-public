{inputs, ...}: {
  perSystem = {system, ...}: {
    themeTargets = {
      yazi = {
        template = ./_templates/yazi.toml;
        output = "yazi/flavor.toml";

        reload = "${inputs.nixpkgs-unstable.legacyPackages.${system}.yazi}/bin/ya emit-to 0 app:theme || true";
      };

      yazi-syntax = {
        template = ./_templates/yazi.tmTheme;
        output = "yazi/tmtheme.xml";
      };
    };
  };
}
