_: {
  perSystem = {pkgs, ...}: {
    themeTargets.neovim = {
      template = ./_templates/neovim.lua;
      output = "neovim.lua";
      reload = "${pkgs.procps}/bin/pkill -USR1 -x nvim || true";
    };
  };
}
