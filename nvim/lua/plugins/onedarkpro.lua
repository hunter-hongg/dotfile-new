return {
  "olimorris/onedarkpro.nvim",
  priority = 1000,
  lazy = false,
  config = function()
    require("onedarkpro").setup({
      options = {
        cursorline = true,
        transparency = false,
        terminal_colors = true,
      },
      styles = {
        types = "NONE",
        methods = "NONE",
        numbers = "NONE",
        strings = "NONE",
        comments = "italic",
        keywords = "bold,italic",
        functions = "NONE",
        variables = "NONE",
        operators = "NONE",
        conditionals = "italic",
        virtual_text = "NONE",
      },
    })
    vim.cmd.colorscheme("onedark_vivid")
  end,
}
