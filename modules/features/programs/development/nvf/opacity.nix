_: {
  nvfModules.opacity = _: {
    vim.luaConfigRC.kittyOpacity = ''
      local socket = vim.env.KITTY_LISTEN_ON
      local window = vim.env.KITTY_WINDOW_ID

      if socket and window and vim.fn.executable("kitten") == 1 then
        local function set_opacity(opacity)
          vim.system({
            "kitten",
            "@",
            "--to", socket,
            "set-background-opacity",
            "--match", "id:" .. window,
            tostring(opacity),
          }, { text = true }):wait(1000)
        end

        local group = vim.api.nvim_create_augroup("KittyOpacity", {
          clear = true,
        })

        vim.api.nvim_create_autocmd("VimEnter", {
          group = group,
          callback = function()
            if #vim.api.nvim_list_uis() > 0 then
              set_opacity(0.85)
            end
          end,
        })

        vim.api.nvim_create_autocmd("VimLeavePre", {
          group = group,
          callback = function()
            set_opacity(0.60)
          end,
        })
      end
    '';
  };
}
