local conf_path = vim.fn.stdpath("config") --[[@as string]]
return {
	{
		name = "options",
		event = "VeryLazy",
		dir = conf_path,
		config = function()
			require("lsp-setup")
			require("options").final()
			require("mappings").general()
			require("mappings").misc()
		end,
	},
}
