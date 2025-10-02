return {
	"nvim-mini/mini.nvim",
	version = "*",
	init = function()
		---@diagnostic disable-next-line: duplicate-set-field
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
		local ai = require("mini.ai")
		local align = require("mini.align")
		local clue = require("mini.clue")
		local comment = require("mini.comment")
		local files = require("mini.files")
		local hipatterns = require("mini.hipatterns")
		local icons = require("mini.icons")
		local move = require("mini.move")
		local pairs = require("mini.pairs")
		local splitjoin = require("mini.splitjoin")
		local surround = require("mini.surround")
		local fuzzy = require("mini.fuzzy")
		local jump2d = require("mini.jump2d")
		local diff = require("mini.diff")
		local indentscope = require("mini.indentscope")
    local operators = require("mini.operators")

		ai.setup({})
		align.setup({})
		-- clue.setup({
		-- 	triggers = {
		-- 		{ mode = "n", keys = "<Leader>" },
		-- 		{ mode = "x", keys = "<Leader>" },
		--
		-- 		{ mode = "i", keys = "<C-x>" },
		--
		-- 		{ mode = "n", keys = "g" },
		-- 		{ mode = "x", keys = "g" },
		--
		-- 		{ mode = "n", keys = "'" },
		-- 		{ mode = "n", keys = "`" },
		-- 		{ mode = "x", keys = "'" },
		-- 		{ mode = "x", keys = "`" },
		--
		-- 		{ mode = "n", keys = '"' },
		-- 		{ mode = "x", keys = '"' },
		-- 		{ mode = "i", keys = "<C-r>" },
		-- 		{ mode = "c", keys = "<C-r>" },
		--
		-- 		{ mode = "n", keys = "<C-w>" },
		--
		-- 		{ mode = "n", keys = "z" },
		-- 		{ mode = "x", keys = "z" },
		-- 	},
		-- 	clues = {
		-- 		clue.gen_clues.builtin_completion(),
		-- 		clue.gen_clues.g(),
		-- 		clue.gen_clues.marks(),
		-- 		clue.gen_clues.registers(),
		-- 		clue.gen_clues.windows(),
		-- 		clue.gen_clues.z(),
		-- 	},
		-- 	window = {
		-- 		config = {},
		-- 		delay = 1000,
		--
		-- 		-- Keys to scroll inside the clue window
		-- 		scroll_down = "<C-d>",
		-- 		scroll_up = "<C-u>",
		-- 	},
		-- })
		comment.setup({})
		files.setup({
			se_as_default_explorer = true,
			windows = {
				max_number = math.huge,
				preview = false,
				width_focus = 30,
				width_nofocus = 20,
				width_preview = 25,
			},
		})
		hipatterns.setup({
			highlighters = {
				fixme = { pattern = "%f[%w]()FIXME()%f[%W]", group = "MiniHipatternsFixme" },
				hack = { pattern = "%f[%w]()HACK()%f[%W]", group = "MiniHipatternsHack" },
				todo = { pattern = "%f[%w]()TODO()%f[%W]", group = "MiniHipatternsTodo" },
				note = { pattern = "%f[%w]()NOTE()%f[%W]", group = "MiniHipatternsNote" },
				hex_color = hipatterns.gen_highlighter.hex_color(),
			},
		})
		icons.setup({})
		move.setup({})
		pairs.setup({})
		splitjoin.setup({})
		surround.setup({
			mappings = {
				add = "gsa",
				delete = "gsd",
				find = "gsf",
				find_left = "gsF",
				highlight = "gsh",
				replace = "gsr",
				update_n_lines = "gsn",
			},
			silent = true,
		})

		fuzzy.setup({})

		jump2d.setup({
			mappings = {
				start_jumping = "<CR>",
			},
		})

		diff.setup({})

		indentscope.setup({
			symbol = "│",
			options = { try_as_border = true },
		})

    operators.setup({})

		-- keymappings
		vim.keymap.set("n", "<leader>fm", function()
			local _ = files.close() or files.open()
		end, { desc = "Toggle file manager", silent = true, noremap = true })

		vim.api.nvim_create_autocmd("FileType", {
			pattern = {
				"Trouble",
				"alpha",
				"dashboard",
				"fzf",
				"help",
				"lazy",
				"mason",
				"neo-tree",
				"notify",
				"snacks_dashboard",
				"snacks_notif",
				"snacks_terminal",
				"snacks_win",
				"toggleterm",
				"trouble",
			},
			callback = function()
				vim.b.miniindentscope_disable = true
			end,
		})

		vim.api.nvim_create_autocmd("User", {
			pattern = "SnacksDashboardOpened",
			callback = function(data)
				vim.b[data.buf].miniindentscope_disable = true
			end,
		})
	end,
}
