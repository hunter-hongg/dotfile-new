local codecompanion_chat = require("config.function").codecompanion_chat
local make_window_resizer = require("config.function").make_window_resizer

local wk = require("which-key")
wk.add({
  { "<leader>r", group = "resize window" },
  { "<leader>t", group = "neotree" },
  { "<leader>m", group = "misc" },
})

vim.keymap.set("n", "<leader>tt", ":Neotree toggle<CR>", { desc = "Toggle Neo-tree file explorer" })

vim.keymap.set("n", "<leader>ms", ":AutoSession search<CR>", { desc = "Search and restore a saved session" })

for pct = 10, 90, 10 do
  local key = tostring(math.floor(pct / 10))
  vim.keymap.set(
    "n",
    "<Leader>r" .. key,
    make_window_resizer(pct),
    { desc = string.format("Resize window to %d%% width", pct) }
  )
end

vim.keymap.set("n", "<leader>co", codecompanion_chat, { desc = "Toggle CodeCompanion chat" })

vim.keymap.set("n", "<leader>md", function()
  Snacks.dashboard()
end, { desc = "Open Snacks dashboard" })

vim.keymap.set("n", "<leader>sf", function()
  Snacks.picker.files()
end, { desc = "Open File Picker" })
