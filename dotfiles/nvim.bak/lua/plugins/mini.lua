return {
	"echasnovski/mini.nvim",
	name = "mini",
	version = false,
	keys = function()
		require("mappings").mini()
	end,
	init = function()
		package.preload["nvim-web-devicons"] = function()
			package.loaded["nvim-web-devicons"] = {}
			require("mini.icons").mock_nvim_web_devicons()
			return package.loaded["nvim-web-devicons"]
		end
	end,
	event = function()
		if vim.fn.argc() == 0 then
			return "VimEnter"
		else
			return { "InsertEnter", "LspAttach" }
		end
	end,

	config = function()
		local mini_config = require("mini_nvim")
		local mini_modules = {
			"icons",
			"comment",
			-- "starter",
			"pairs",
			"ai",
			"surround",
			"files",
			"hipatterns",
			"bufremove",
			"pick",
			"move",
			"extra",
			"visits",
			"clue",
			"git",
			"diff",
			"operators",
		}
		for _, module in ipairs(mini_modules) do
			require("mini." .. module).setup(mini_config[module])
			if module == "pick" then
				local pick = require("mini.pick")
				pick.registry.nvim_config = function()
					local opts = {
						source = { cwd = vim.fn.stdpath("config"), name = "Neovim Config" },
						window = { prompt_prefix = " : " },
					}
					return pick.builtin.files(nil, opts)
				end

				pick.registry.dotfiles = function()
					local opts = {
						source = { cwd = vim.fn.expand("~/nixos-config/"), name = "Neovim Config" },
						window = { prompt_prefix = " : " },
					}
					return pick.builtin.files(nil, opts)
				end

				pick.registry.buildins = function()
					local items = vim.tbl_keys(pick.registry)
					table.sort(items)
					local source = { items = items, name = "Buildins", choose = function() end }
					local chosen_picker_name = pick.start({ source = source })
					if chosen_picker_name == nil then
						return
					end
					return pick.registry[chosen_picker_name]()
				end
			end
		end
	end,
}
