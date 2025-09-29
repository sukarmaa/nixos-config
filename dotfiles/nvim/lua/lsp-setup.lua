local capabilities = vim.lsp.protocol.make_client_capabilities()
-- capabilities = require("blink.cmp").get_lsp_capabilities(capabilities)
capabilities.textDocument.foldingRange = {
	dynamicRegistration = false,
	lineFoldingOnly = true,
}
capabilities.textDocument.formatting = {
	dynamicRegistration = false,
}
capabilities.textDocument.semanticTokens.augmentsSyntaxTokens = false
capabilities.textDocument.completion.completionItem = {
	contextSupport = true,
	snippetSupport = true,
	deprecatedSupport = true,
	commitCharactersSupport = true,
	resolveSupport = {
		properties = {
			"documentation",
			"detail",
			"additionalTextEdits",
		},
	},
	labelDetailsSupport = true,
	documentationFormat = { "markdown", "plaintext" },
}

vim.api.nvim_create_user_command("LspLog", function()
	vim.cmd.vsplit(vim.lsp.log.get_filename())
end, {
	desc = "Get all the lsp logs",
})

vim.api.nvim_create_user_command("LspInfo", function()
	vim.cmd("silent checkhealth vim.lsp")
end, {
	desc = "Get all the information about all LSP attached",
})

vim.lsp.config("lua_ls", {
	capabilities = capabilities,
	cmd = { "lua-language-server" },
  filetypes = { "lua" },
	root_markers = { ".luarc.json", ".luarc.jsonc", ".luacheckrc", ".stylua.toml", "stylua.toml", "selene.toml", "selene.yml", ".git" },

	settings = {
		Lua = {
			telemetry = {
				enable = false,
			},
			runtime = {
				version = "LuaJIT",
			},
			diagnostics = {
				globals = { "vim" },
			},
			hint = { enable = true },
			signatureHelp = { enable = true },
		},
	},
})

vim.lsp.config.nixd = {
	cmd = { "nixd" },
	filetypes = { "nix" },
	root_markers = { "flake.nix", "git" },
}

vim.lsp.config.nil_ls = {
	cmd = { "nil" },
	filetypes = { "nix" },
	root_markers = { "flake.nix", ".git" },
}

vim.lsp.config("bashls", {
	filetypes = { "sh", "zsh" },
})

vim.lsp.config("yamlls", {
	capabilities = capabilities,
	filetypes = { "yaml", "yml" },
	flags = { debounce_test_changes = 150 },
	settings = {
		yaml = {
			format = {
				enable = true,
				singleQuote = true,
				printWidth = 120,
			},
			hover = true,
			completion = true,
			validate = true,
		},
		schemas = {
			["https://json.schemastore.org/github-workflow.json"] = "/.github/workflows/*",
			["http://json.schemastore.org/github-action"] = { ".github/action.{yml,yaml}" },
		},
		schemaStore = {
			enable = true,
			url = "https://www.schemastore.org/api/json/catalog.json",
		},
	},
})

vim.lsp.enable({ "lua_ls", "nixd", "nil_ls", "bashls", "yamlls" })
