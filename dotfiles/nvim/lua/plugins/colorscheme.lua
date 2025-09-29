return {
	"ellisonleao/gruvbox.nvim",
	priority = 1000,
	enabled = true,
	config = true,
	init = function()
		vim.o.background = "dark"
		vim.cmd("colorscheme gruvbox")
	end,
	opts = {
		terminal_colors = true,
		italic = {
			strings = true,
			emphasis = true,
			comments = true,
			operators = false,
			folds = true,
		},
		invert_selection = false,
		inverse = false,
		contrast = "hard",
		palette_overrides = {},
		overrides = {
			ErrorMsg = { bg = "", fg = "#fb4934" }, -- cterm=bold gui=bold guifg=#282828 guibg=#fb4934
			HighlightOnYank = { bg = "#fe8019", fg = "#282828" },
			SignColumn = { bg = "" },
		},
		dim_inactive = false,
		transparent_mode = false,
	},
}
