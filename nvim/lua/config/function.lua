-- Create a window resizer function for a given percentage
local function make_window_resizer(pct)
  return function()
    local new_width = vim.fn.float2nr(vim.o.columns * (pct / 100))
    vim.cmd("vertical resize " .. new_width)
  end
end

-- Run CodeCompanionChat and resize the window to 30% width
local function codecompanion_chat()
  vim.cmd("CodeCompanionChat")
  vim.schedule(function()
    local new_width = vim.fn.float2nr(vim.o.columns * 0.4)
    vim.cmd("vertical resize " .. new_width)
  end)
end

return {
  make_window_resizer = make_window_resizer,
  codecompanion_chat = codecompanion_chat,
}
