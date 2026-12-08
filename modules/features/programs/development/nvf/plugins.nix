_: {
  nvfModules.plugins = _: {
    vim = {
      # Completion
      autocomplete.blink-cmp.enable = true;
      snippets.luasnip.enable = true;
      autopairs.nvim-autopairs.enable = true;

      # Navigation
      telescope.enable = true;
      filetree.neo-tree.enable = true;
      treesitter.context.enable = true;

      # Editing
      comments.comment-nvim.enable = true;
      notes.todo-comments.enable = true;

      # Git
      git = {
        enable = true;
        gitsigns.enable = true;
      };

      # Utility
      utility = {
        motion.flash-nvim.enable = true;
        surround.enable = true;
        diffview-nvim.enable = true;
      };

      # Terminal
      terminal.toggleterm = {
        enable = true;
        lazygit.enable = true;
      };

      # Debugging
      debugger.nvim-dap = {
        enable = true;
        ui.enable = true;
      };

      assistant.avante-nvim.enable = false;
    };
  };
}
