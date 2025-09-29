return {
	{
		"ellisonleao/gruvbox.nvim",
		priority = 1000,
		init = function()
			vim.cmd("colorscheme gruvbox")
		end,
		config = true,
		opts = {
			terminal_colors = true,
			invert_selection = false,
			invert_signs = false,
			invert_tabline = false,
			inverse = false,
			palette_overrides = {},
			overrides = {},
		},
	},
}
