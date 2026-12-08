_: {
  nvfModules.appearance = {pkgs, ...}: {
    vim = {
      theme.enable = false;

      extraPlugins.base16 = {
        package = pkgs.vimPlugins.base16-nvim;

        setup = ''
          local cache = vim.env.XDG_CACHE_HOME

          if not cache or cache == "" then
            cache = vim.env.HOME .. "/.cache"
          end

          local path = cache .. "/themes/neovim.lua"

          local function apply_theme()
            local ok, err = pcall(function()
              dofile(path).setup()
            end)

            if not ok then
              vim.notify(tostring(err), vim.log.levels.ERROR)
            end
          end

          if vim.fn.filereadable(path) == 1 then
            apply_theme()
          else
            vim.cmd.colorscheme("habamax")
          end

          vim.api.nvim_create_autocmd("Signal", {
            group = vim.api.nvim_create_augroup("DynamicTheme", {
              clear = true,
            }),
            pattern = "SIGUSR1",
            callback = function()
              apply_theme()
            end,
          })
        '';
      };

      statusline.lualine.enable = true;
      tabline.nvimBufferline.enable = true;
      binds.whichKey.enable = true;
      notify.nvim-notify.enable = true;

      ui = {
        borders.enable = true;
        noice.enable = true;
        colorizer.enable = true;
      };

      visuals = {
        nvim-web-devicons.enable = true;
        nvim-cursorline.enable = true;
        indent-blankline.enable = true;
      };
    };
  };
}
