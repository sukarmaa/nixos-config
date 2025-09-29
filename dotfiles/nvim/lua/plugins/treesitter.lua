---@diagnostic disable: missing-fields
return {
	"nvim-treesitter/nvim-treesitter",
	-- branch = "main",
	tag = "v0.10.0", -- FIX: telescope error for ft_to_lang nil value
	version = false,
	enabled = true,
	build = ":TSUpdate",
	lazy = vim.fn.argc(-1) == 0,
	event = { "VeryLazy" },
	cmd = { "TSUpdate", "TSInstall", "TSLog", "TSUninstall" },
	config = function()
		local configs = require("nvim-treesitter.configs")

		configs.setup({
			ensure_installed = {
				"bash",
				"c",
				"diff",
				"html",
				"javascript",
				"jsdoc",
				"json",
				"jsonc",
				"lua",
				"luadoc",
				"luap",
				"markdown",
				"markdown_inline",
				"nix",
				"printf",
				"python",
				"query",
				"regex",
				"toml",
				"tsx",
				"typescript",
				"vim",
				"vimdoc",
				"xml",
				"yaml",
			},
			auto_install = true,
			sync_install = false,
			highlight = { enable = true },
			indent = { enable = true },

			incremental_selection = {
				enable = true,
				keymaps = {
					init_selection = "<Backspace>", -- set to `false` to disable one of the mappings
					node_incremental = "<Backspace>",
					scope_incremental = "<C-Backspace>",
					node_decremental = "<S-Backspace>",
				},
			},
		})
	end,
}
