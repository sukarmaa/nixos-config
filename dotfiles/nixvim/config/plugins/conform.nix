{
  plugins.conform-nvim = {
    enable = true;
    settings = {
      format_on_save = {
        lspFallback = true;
        timeoutMs = 500;
      };
      notify_on_error = true;
      formatters_by_ft = {
        html = ["prettierd" "prettier"];
        css = ["prettierd" "prettier"];
        javascript = ["prettierd" "prettier"];
        javascriptreact = ["prettierd" "prettier"];
        typescript = ["prettierd" "prettier"];
        typescriptreact = ["prettierd" "prettier"];
        python = ["black"];
        lua = ["stylua"];
        nix = ["alejandra"];
        markdown = ["prettierd" "prettier"];
        yaml = ["yamllint" "yamlfmt"];
        terragrunt = ["hcl"];
        bash = ["shfmt"];
        sh = ["shfmt"];
      };
    };
  };
  plugins.conform-nvim.lazyLoad = {
    enable = true;
    settings = {
      keys = [
        "<leader>mp"
      ];
    };
  };

  keymaps = [
    {
      mode = "n";
      key = "<leader>mp";
      action = "<cmd>lua require('conform').format()<CR>";
      options = {
        silent = true;
      };
    }
  ];
}
