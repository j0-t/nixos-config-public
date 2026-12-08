{inputs, ...}: {
  programModules.development.git = {};

  perSystem = {pkgs, ...}: {
    packages.myGit = inputs.wrapper-modules.wrappers.git.wrap {
      inherit pkgs;

      settings = {
        init.defaultBranch = "main";
        core.editor = "nvim";
        push.autoSetupRemote = true;
      };
    };
  };
}
