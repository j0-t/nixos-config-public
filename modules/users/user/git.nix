{self, ...}: {
  userModules.user.git = {
    config,
    lib,
    pkgs,
    ...
  }: {
    config = lib.mkIf config.features.programs.development.git.enable {
      users.users.user.packages = [
        (self.packages.${pkgs.stdenv.hostPlatform.system}.myGit.wrap {
          settings = {
            # user = {
            #   name = "Your Name";
            #   email = "user@example.com";
            # };
          };
        })
      ];
    };
  };
}
