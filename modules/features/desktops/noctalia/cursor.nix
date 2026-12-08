_: {
  noctaliaModules.cursor = {pkgs, ...}: {
    environment.systemPackages = [
      pkgs.bibata-cursors
    ];
  };
}
