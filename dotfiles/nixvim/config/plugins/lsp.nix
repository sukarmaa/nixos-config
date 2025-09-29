{lib, pkgs, config, ...}:{
  lsp = {
    inlayHints.enable = true;
    servers = {
      nixd = {
        enable = true;
        settings = let
          flake = ''(builtins.getFlake "github:elythh/flake)""'';
          flakeNixvim = ''(builtins.getFlake "github:elythh/nixvim)""'';
        in {
          nixpkgs = {
            expr = "import ${flake}.inputs.nixpkgs { }";
          };
          formatting = {
            command = ["${lib.getExe pkgs.nixfmt-rfc-style}"];
          };
          options = {
            nixos.expr = ''${flake}.nixosConfigurations.grovetender.options'';
            nixvim.expr = ''${flakeNixvim}.packages.${pkgs.system}.default.options'';
          };
        };
        yamlls = {
          enable = true;
          settings = {
            schemaStore = {
              enable = false;
              url = "";
            };
          };
        };
        lua_ls = {
          enable = true;
          settings.telemetry.enable = false;
        };
        # rust_analyzer = {
        #   enable = true;
        #   installRustc = true;
        #   installCargo = true;
        # };
        harper_ls = {
          enable = true;
          settings.settings = {
            "harper-ls" = {
              linters = {
                boring_words = true;
                linking_verbs = true;
                # Rarely useful with coding
                sentence_capitalization = false;
                spell_check = false;
              };
              codeActions = {
                forceStable = true;
              };
            };
          };
        };
        ts_ls.enable = true; # TS/JS
        cssls.enable = true; # CSS
        tailwindcss.enable = true; # TailwindCSS
        html.enable = true; # HTML
        astro.enable = true; # AstroJS
        phpactor.enable = true; # PHP
        svelte.enable = false; # Svelte
        vuels.enable = false; # Vue
        pyright.enable = true; # Python
        # nil_ls.enable = true; # Nix
        dockerls.enable = true; # Docker
        bashls.enable = true; # Bash
        clangd.enable = true; # C/C++
        csharp_ls.enable = true; # C#
        markdown_oxide.enable = true; # Markdown
      };
    };
  };
}
