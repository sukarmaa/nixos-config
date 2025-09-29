local function map(mode, keys, action, desc)
	desc = desc or ""
	local opts = { noremap = true, silent = true, desc = desc }
	vim.keymap.set(mode, keys, action, opts)
end

local M = {}
-- Expose the map function
M.map = map

M.general = function()
	map("n", "<leader>w", "<cmd>w<cr>", "write buffer")
	map("n", "<leader>wa", "<cmd>wa<cr>", "write all buffer")
	map("n", "<leader>wq", "<cmd>wq<cr>", "write quite")
	map("n", "<leader>qq", "<cmd>q<cr>", "quite neovim")

	map("n", "<leader>yA", "<cmd>%y+<cr>", "yank whole buffer to '+' register")

	map("n", "<leader>nh", "<cmd>messages<cr>", "Show messages history")

	-- formatting
	map("n", "<leader>mp", function()
		local ok, conform = pcall(require, "conform")
		if ok and conform.format then
			conform.format({ lsp_fallback = true, async = false, timeout_ms = 500 })
		else
			vim.lsp.buf.format({ async = false })
		end
	end, "Format buffer")

	-- insert movement
	map("n", "<C-h>", "<Left>")
	map("i", "<C-j>", "<Down>")
	map("i", "<C-k>", "<Up>")
	map("i", "<C-l>", "<Right>")

	-- Copy and paste in the same cursor position
	map("n", "p", function()
		local row, col = unpack(vim.api.nvim_win_get_cursor(0))
		vim.cmd("put")
		vim.api.nvim_win_set_cursor(0, { row + 1, col })
	end)

	map("i", "jj", "<esc>")
	map("i", "<C-c>", "<esc>")

	-- Save only on new changes
	map("n", "<C-s>", "<cmd>update<CR>")

	-- Switching splits
	map("n", "<C-h>", "<C-w>h")
	map("n", "<C-j>", "<C-w>j")
	map("n", "<C-k>", "<C-w>k")
	map("n", "<C-l>", "<C-w>l")

	map("n", "<Tab>", "<cmd>bnext<CR>")
	map("n", "<s-Tab>", "<cmd>bprev<CR>")

	-- -- Resize splits
	-- map("n", "<A-k>", "<cmd>resize +2<CR>")
	-- map("n", "<A-j>", "<cmd>resize -2<CR>")
	-- map("n", "<A-h>", "<cmd>vertical resize +2<CR>")
	-- map("n", "<A-l>", "<cmd>vertical resize -2<CR>")

	map("n", "<C-d>", "<C-d>zz")
	map("n", "<C-u>", "<C-u>zz")

	map("v", "??", 'y<cmd>h <C-R>"<cr>"') -- Show vim help
	map("v", "?/", 'y<cmd>/ <C-R>"<cr>"') -- Search across the buffer
end

M.misc = function()
	map("n", "<leader>ol", "<cmd>Lazy<cr>", "lazy plugin manager")

	map("n", "<ledaer>nh", "<cmd>noh<CR>", "clear highlights")
	map("x", "<ledaer>nh", "<cmd>noh<CR>", "clear highlights")

	map("n", "<leader>y", '"+y', "yank to '+' register")
	map("v", "<leader>y", '"+y', "yank to '+' register")

	map("n", "<leader>p", '"+p', "paste from '+' register")
	map("v", "<leader>p", '"+p', "paste from '+' register")
end
return M
