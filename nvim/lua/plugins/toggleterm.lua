return {
  "akinsho/toggleterm.nvim",
  version = "*",
  config = function()
    require("toggleterm").setup({
      size = function(term)
        if term.direction == "horizontal" then
          return 15
        elseif term.direction == "vertical" then
          return vim.o.columns * 0.4
        end
      end,
      open_mapping = nil,
      hide_numbers = true,
      shade_filetypes = {},
      shade_terminals = true,
      shading_factor = 2,
      start_in_insert = true,
      insert_mappings = true,
      persist_size = true,
      direction = "float",
      close_on_exit = true,
      shell = vim.o.shell,
      float_opts = {
        border = "curved",
        winblend = 3,
        highlights = {
          border = "Normal",
          background = "Normal",
        },
      },
    })

    local keymaps = {
      {
        "<C-`>",
        function()
          vim.cmd(":ToggleTerm<cr>")
        end,
        desc = "Toggle Terminal",
      },
    }

    for _, mapping in ipairs(keymaps) do
      vim.keymap.set("n", mapping[1], mapping[2], { desc = mapping.desc })
      vim.keymap.set("t", mapping[1], mapping[2], { desc = mapping.desc })
    end
  end,
}
