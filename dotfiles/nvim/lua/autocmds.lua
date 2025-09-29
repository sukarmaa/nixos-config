local sysname = vim.uv.os_uname().sysname
local api = vim.api

local highlightingGroup = api.nvim_create_augroup("Highlighting", { clear = true })
local lastCursorGroup = api.nvim_create_augroup("LastCursorPosition", { clear = true })

-- Restore Last Cursor Position
vim.api.nvim_create_autocmd("BufReadPost", {
  pattern = "*",
  callback = function()
    local last_pos = vim.fn.line [['"]]
    if last_pos > 1 and last_pos <= vim.fn.line "$" and vim.bo.filetype ~= "commit" then
      vim.cmd 'normal! g`"zvzz'
    end
  end,
  group = lastCursorGroup,
})

-- Highlight on Yank
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = 'Hightlight selection on yank',
  callback = function()
    vim.highlight.on_yank { higroup = "HighlightOnYank", timeout = 250 }
  end,
  group = highlightingGroup,
})
