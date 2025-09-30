{pkgs, ...}: {
  plugins.telescope = {
    enable = true;
    extensions = {
      fzf-native = {
        enable = true;
      };
      ui-select = {
        enable = true;
        settings = {
          __unkeyed-1.__raw = ''require("telescope.themes").get_dropdown{}'';
          specific_opts = {
            codeactions = true;
          };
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
        mappings = {
          i = {
            "<esc>".__raw = "require('telescope.actions').close";
            "<PageUp>".__raw = "require('telescope.actions').preview_scrolling_up";
            "<PageDown>".__raw = "require('telescope.actions').preview_scrolling_down";
            "<C-u>" = false;
            "<M-p>".__raw = "require('telescope.actions.layout').toggle_preview";
          };
          n = {
            "q".__raw = "require('telescope.actions').close";
            "<Esc>".__raw = "require('telescope.actions').close";
          };
        };
      };

      pickers = {
        colorscheme = {
          enable_preview = true;
        };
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
      "<leader>ft" = {
        action = "todo-comments";
        options.desc = "View Todo";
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
  };
  extraPackages = with pkgs; [ripgrep];
}
