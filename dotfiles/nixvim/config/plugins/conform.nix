{
  plugins.conform-nvim = {
    enable = true;
    lazyLoad = {
      enable = true;
      settings = {
        cmd = "ConformInfo";
        keys = [
          {
            mode = ["n" "v"];
            __unkeyed-1 = "<leader>mp";
            __unkeyed-2.__raw = ''
              function()
                require('conform').format { async = true, lsp_fallback = true }
              end
            '';
            desc = "Format buffer";
            silent = true;
          }
        ];
      };
    };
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
  # keymaps = [
  #   {
  #     mode = ["n" "v"];
  #     key = "<leader>mp";
  #     action.__raw = ''
  #       function()
  #         require('conform').format { async = true, lsp_fallback = true }
  #       end
  #     '';
  #     options = {
  #       silent = true;
  #     };
  #   }
  # ];
}
