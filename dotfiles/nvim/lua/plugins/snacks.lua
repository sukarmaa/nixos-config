return {
	"folke/snacks.nvim",
	enabled = true,
	name = "snacks",
	priority = 1000,
	lazy = false,
  keys = {
    { "<leader>gg", "<cmd>lua Snacks.lazygit()<cr>", desc = "Open Lazygit" }
  },
	opts = {
		bigfile = { enabled = true },
		dashboard = { enabled = false },
		explorer = { enabled = false },
		indent = {
			enabled = true,
			animate = { enabled = false },
      scope = { enabled = false },
		},
		input = { enabled = false },
		picker = { enabled = false },
		notifier = { enabled = false },
		quickfile = { enabled = true },
		scope = { enabled = false },
		scroll = { enabled = false },
		statuscolumn = { enabled = false },
		words = { enabled = true },
		lazygit = { enabled = true },
	},
}
