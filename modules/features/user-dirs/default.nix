_: let
  userDirs = {
    DESKTOP = "Desktop";
    DOCUMENTS = "Documents";
    DOWNLOAD = "Downloads";
    MUSIC = "Music";
    PICTURES = "Pictures";
    PUBLICSHARE = "Public";
    TEMPLATES = "Templates";
    VIDEOS = "Videos";
  };
in {
  flake.nixosModules.user-dirs = _: {
    systemd.user.tmpfiles.rules =
      map (dir: "d %h/${dir} 0755 - - -")
      (builtins.attrValues userDirs);
  };

  perSystem = {
    pkgs,
    lib,
    ...
  }: {
    packages.myUserDirs = pkgs.writeTextDir "user-dirs.dirs" (
      lib.concatStringsSep "\n" (
        lib.mapAttrsToList (name: dir: ''XDG_${name}_DIR="$HOME/${dir}"'') userDirs
      )
      + "\n"
    );
  };
}
