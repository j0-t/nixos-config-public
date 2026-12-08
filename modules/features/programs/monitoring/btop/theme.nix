_: {
  perSystem = {pkgs, ...}: {
    themeTargets.btop = {
      template = ./_templates/btop.theme;
      output = "btop.theme";
      reload = "${pkgs.procps}/bin/pkill -USR2 -x btop || true";
    };
  };
}
