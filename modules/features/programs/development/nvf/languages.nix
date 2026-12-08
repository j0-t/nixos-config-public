_: {
  nvfModules.languages = _: {
    vim = {
      lsp = {
        enable = true;
        formatOnSave = true;
        trouble.enable = true;
        lightbulb.enable = true;
      };

      languages = {
        enableFormat = true;
        enableTreesitter = true;
        enableExtraDiagnostics = true;

        nix.enable = true;
        lua.enable = true;
        bash.enable = true;
        python.enable = true;
        clang.enable = true;
        cmake.enable = true;
        rust.enable = true;
        markdown.enable = true;
        json.enable = true;
        toml.enable = true;
      };
    };
  };
}
