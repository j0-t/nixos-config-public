_: {
  nvfModules.editor = {pkgs, ...}: {
    vim = {
      viAlias = true;
      vimAlias = true;

      globals.mapleader = " ";

      opts = {
        number = true;
        relativenumber = true;
        expandtab = true;
        shiftwidth = 2;
        tabstop = 2;
        softtabstop = 2;
        smartindent = true;
        ignorecase = true;
        smartcase = true;
        cursorline = true;
        scrolloff = 8;
        signcolumn = "yes";
        splitright = true;
        splitbelow = true;
        undofile = true;
        updatetime = 250;
        termguicolors = true;
        wrap = false;
        mouse = "a";
      };

      extraPackages = with pkgs; [
        git
        tree-sitter
        ripgrep
        fd
        lazygit
      ];

      clipboard = {
        enable = true;
        registers = "unnamedplus";
        providers.wl-copy.enable = true;
      };
    };
  };
}
