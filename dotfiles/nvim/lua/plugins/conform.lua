vim.api.nvim_create_user_command("Format", function()
	local ok, conform = pcall(require, "conform")
	if ok and conform.format then
		conform.format({ lsp_fallback = true, async = false, timeout_ms = 500 })
	else
		vim.lsp.buf.format({ async = false })
	end
end, {})
-- vim.api.nvim_create_user_command("fmt", function()
-- 	vim.cmd("format")
-- end, {})

return {
	"stevearc/conform.nvim",
	lazy = true,
	cmd = "ConformInfo",
	opts = {
		default_format_opts = {
			timeout_ms = 3000,
			async = false, -- not recommended to change
			quiet = false, -- not recommended to change
			lsp_format = "fallback", -- not recommended to change
		},
		formatters_by_ft = {
			lua = { "stylua" },
			fish = { "fish_indent" },
			sh = { "shfmt" },
			nix = { "alejandra" },
		},
	},
}
