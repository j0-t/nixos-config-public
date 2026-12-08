_: {
  nvfModules.keymaps = _: {
    vim.keymaps = [
      {
        key = "<leader>e";
        mode = "n";
        action = "<cmd>Neotree toggle<CR>";
        desc = "Explorer";
        silent = true;
      }
      {
        key = "<leader>ff";
        mode = "n";
        action = "<cmd>Telescope find_files<CR>";
        desc = "Find files";
        silent = true;
      }
      {
        key = "<leader>fg";
        mode = "n";
        action = "<cmd>Telescope live_grep<CR>";
        desc = "Grep";
        silent = true;
      }
      {
        key = "<leader>fb";
        mode = "n";
        action = "<cmd>Telescope buffers<CR>";
        desc = "Buffers";
        silent = true;
      }
      {
        key = "<leader>fr";
        mode = "n";
        action = "<cmd>Telescope oldfiles<CR>";
        desc = "Recent files";
        silent = true;
      }
      {
        key = "<S-h>";
        mode = "n";
        action = "<cmd>bprevious<CR>";
        desc = "Prev buffer";
        silent = true;
      }
      {
        key = "<S-l>";
        mode = "n";
        action = "<cmd>bnext<CR>";
        desc = "Next buffer";
        silent = true;
      }
      {
        key = "<leader>bd";
        mode = "n";
        action = "<cmd>bdelete<CR>";
        desc = "Close buffer";
        silent = true;
      }
      {
        key = "<leader>xx";
        mode = "n";
        action = "<cmd>Trouble diagnostics toggle<CR>";
        desc = "Diagnostics";
        silent = true;
      }
      {
        key = "<leader>gd";
        mode = "n";
        action = "<cmd>DiffviewOpen<CR>";
        desc = "Diff view";
        silent = true;
      }
      {
        key = "<Esc>";
        mode = "n";
        action = "<cmd>nohlsearch<CR>";
        desc = "Clear search";
        silent = true;
      }
      {
        key = "<C-h>";
        mode = "n";
        action = "<C-w>h";
        desc = "Window left";
      }
      {
        key = "<C-j>";
        mode = "n";
        action = "<C-w>j";
        desc = "Window down";
      }
      {
        key = "<C-k>";
        mode = "n";
        action = "<C-w>k";
        desc = "Window up";
      }
      {
        key = "<C-l>";
        mode = "n";
        action = "<C-w>l";
        desc = "Window right";
      }
      {
        key = "<";
        mode = "v";
        action = "<gv";
        desc = "Indent left";
      }
      {
        key = ">";
        mode = "v";
        action = ">gv";
        desc = "Indent right";
      }
    ];
  };
}
