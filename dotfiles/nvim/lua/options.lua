local opt = vim.opt
local g = vim.g
local opts = {}

opts.initial = function()
	opt.laststatus = 3
	-- opt.clipboard = "unnamedplus"
	opt.termguicolors = true
	opt.fillchars:append({ eob = " " })
	opt.shortmess:append("aIF")
	opt.cursorline = false
	opt.cursorlineopt = "number"
	opt.ruler = true
	opt.number = true
	opt.relativenumber = true
	opt.breakindent = true
	opt.linebreak = true
	opt.swapfile = false
	opt.undofile = true
	opt.signcolumn = "yes"
	-- opt.cmdheight = 0
	-- opt.winborder = "rounded"
	opt.timeoutlen = vim.g.vscode and 1000 or 500

	g.border_style = "rounded" ---@type "single"|"double"|"rounded"
	g.winblend = 0
	g.mapleader = " "

	-- Disable providers
	g.loaded_node_provider = 0
	g.loaded_python3_provider = 0
	g.loaded_perl_provider = 0
	g.loaded_ruby_provider = 0
end

opts.final = function()
	opt.completeopt = { "menuone", "noselect", "noinsert" }
	opt.wildmenu = true
	opt.pumheight = 10
  opt.pumblend  = 10
  opt.winblend  = 10
	opt.ignorecase = true
	opt.smartcase = true
	opt.timeout = true
	opt.updatetime = 400
	opt.confirm = true
	opt.equalalways = false
	opt.splitbelow = true
	opt.splitright = true
	opt.scrolloff = 2

	-- Indenting
	opt.shiftwidth = 2
	opt.smartindent = true
	opt.tabstop = 2
	opt.expandtab = true
	opt.softtabstop = 2
	opt.sidescrolloff = 2

	-- Statusline
	-- local statusline_ascii = ""
	-- opt.statusline = "%#Normal#" .. statusline_ascii .. "%="
end

vim.g.neovide_padding_top = 25
vim.g.neovide_padding_bottom = 25
vim.g.neovide_padding_right = 25
vim.g.neovide_padding_left = 25

return opts
