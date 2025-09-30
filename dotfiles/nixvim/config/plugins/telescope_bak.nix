{
  config,
  lib,
  pkgs,
  ...
}: {
  plugins.telescope = {
    enable = true;
    lazyLoad = {
      enable = true;
      settings = {
        cmd = "Telescope";
        keys = [
          "<leader>ff"
        ];
      };
    };
    extensions = {
      fzf-native = {
        enable = true;
      };
    };
    keymaps = {
      # find
      "<leader>fb" = {
        action = "buffers";
        options = {
          desc = "Find buffers";
        };
      };
      "<leader>ff" = {
        action = "find_files";
        options = {desc = "Find files";};
      };
      "<leader>fg" = {
        action = "git_files";
        options = {
          desc = "Find Files (git-files)";
        };
      };
      "<leader>fr" = {
        action = "oldfiles";
        options = {
          desc = "Recent";
        };
      };

      # git
      "<leader>gc" = {
        action = "git_commits";
        options = {
          desc = "Commits";
        };
      };
      "<leader>gs" = {
        action = "git_status";
        options = {
          desc = "Status";
        };
      };

      # search
      "<leader>s\"" = {
        action = "registers";
        options = {
          desc = "Registers";
        };
      };
      "<leader>sa" = {
        action = "autocommands";
        options = {
          desc = "Auto Commands";
        };
      };
      "<leader>sb" = {
        action = "current_buffer_fuzzy_find";
        options = {
          desc = "Fuzzy search buffer";
        };
      };
      "<leader>sc" = {
        action = "command_history";
        options = {
          desc = "Command History";
        };
      };
      "<leader>sC" = {
        action = "commands";
        options = {
          desc = "Commands";
        };
      };
      "<leader>sd" = {
        action = "diagnostics bufnr=0";
        options = {
          desc = "Document Diagnostics";
        };
      };
      "<leader>sD" = {
        action = "diagnostics";
        options = {
          desc = "Workspace Diagnostics";
        };
      };
      "<leader>sg" = {
        action = "live_grep";
        options = {
          desc = "Grep";
        };
      };
      "<leader>sh" = {
        action = "help_tags";
        options = {
          desc = "Help Pages";
        };
      };
      "<leader>sH" = {
        action = "highlights";
        options = {
          desc = "Search Highlight Groups";
        };
      };
      "<leader>sj" = {
        action = "jumplist";
        options = {
          desc = "Jumplist";
        };
      };
      "<leader>sk" = {
        action = "keymaps";
        options = {
          desc = "Key Maps";
        };
      };
      "<leader>sl" = {
        action = "loclist";
        options = {
          desc = "Location List";
        };
      };
      "<leader>sM" = {
        action = "man_pages";
        options = {
          desc = "Man Pages";
        };
      };
      "<leader>sm" = {
        action = "marks";
        options = {
          desc = "Jump to Mark";
        };
      };
      "<leader>so" = {
        action = "vim_options";
        options = {
          desc = "Options";
        };
      };
      "<leader>sR" = {
        action = "resume";
        options = {
          desc = "Resume";
        };
      };
      "<leader>sq" = {
        action = "quickfix";
        options = {
          desc = "Quickfix List";
        };
      };
    };
    settings = {
      defaults = {
        vimgrep_arguments = ["${pkgs.ripgrep}/bin/rg" "-L" "--color=never" "--no-heading" "--with-filename" "--line-number" "--column" "--smart-case" "--fixed-strings"];
        selection_caret = "  ";
        entry_prefix = "  ";
        layout_strategy = "flex";
        layout_config = {
          horizontal = {
            prompt_position = "top";
          };
        };
        sorting_strategy = "ascending";
        file_ignore_patterns = ["^.git/" "^.mypy_cache/" "^__pycache__/" "^output/" "^data/" "%.ipynb"];
        set_env.COLORTERM = "truecolor";
      };

      pickers = {
        colorscheme = {
          enable_preview = true;
        };
      };
    };
  };
  # plugins.telescope.lazyLoad = {
  #   enable = true;
  #   settings = {
  #     cmd = "Telescope";
  #     keys = [
  #       "<leader>ff"
  #     ];
  #   };
  # };

  # keymaps = [
  #   {
  #     mode = "n";
  #     key = "<leader>ff";
  #     action = "<cmd>Telescope find_files<cr>";
  #     options = {
  #       desc = "Find files";
  #     };
  #   }
  #   {
  #     mode = "n";
  #     key = "<leader>fb";
  #     action = "<cmd>Telescope buffers<cr>";
  #     options = {
  #       desc = "Find buffers";
  #     };
  #   }
  #   {
  #     mode = "n";
  #     key = "<leader>sb";
  #     action = "<cmd>Telescope current_buffer_fuzzy_find<cr>";
  #     options = {
  #       desc = "Search current buffer";
  #     };
  #   }
  # ];

  extraPackages = with pkgs; [ripgrep];
}
