return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        lua_ls = {
          -- cmd = { "/home/suxixo/.nix-profile/bin/lua-language-server" }, -- when mason fails to run
          mason = false,
          settings = {},
        },
        nil_ls = {
          mason = false,
          settings = {},
        },
        bashls = {
          mason = false,
          filetypes = { "zshrc", "bashrc", "sh", "zsh" },
        },
        tombi = {
          mason = false,
          filetypes = { "toml" },
        },
      },
    },
  },
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = {}
    end,
  },
}
