{ pkgs, ... }:

{
  programs.neovim = {
    enable = true;

    vimAlias = true;
    viAlias = true;
    defaultEditor = true;

    plugins = with pkgs.vimPlugins; [
      (nvim-treesitter.withPlugins (p: [
        # General
	    p.lua
	    p.python
	    p.c
	    p.cpp
	    p.nix
	    p.bash

	    # Build
	    p.make
	    p.cmake

	    # Data
	    p.json
	    p.toml
	    p.yaml
	    p.xml
	    p.markdown
	    p.markdown_inline

	    # Web
	    p.html
	    p.css
	    p.javascript
	    p.typescript

	    # LaTex
	    p.latex

	    # Functional Languages
	    p.elixir
	    p.erlang
	    p.haskell
	    p.ocaml

	    # Formal Methods
	    p.tlaplus
      ]))

      # Color scheme
      tokyonight-nvim

      # Matching brackets
      nvim-autopairs

      # Indent line
      indent-blankline-nvim

      # Status line
      lualine-nvim

      # Fuzzy finder
      fzf-lua

      # Icons
      nvim-web-devicons

      # Buffer line
      bufferline-nvim

      # Completions
      nvim-cmp
      cmp-nvim-lsp
      cmp-buffer
      cmp-path
      luasnip
      cmp_luasnip

      # File tree
      oil-nvim
    ];

    extraPackages = with pkgs; [
      fzf
      ripgrep
      fd
      bat

      # LSP
      lua-language-server
      pyright
      clang-tools
      nil
      gopls
      bash-language-server
      cmake-language-server
      vscode-langservers-extracted
      taplo
      yaml-language-server
      lemminx
      marksman
      texlab
      elixir-ls
      erlang-language-platform
      haskell-language-server
      ocamlPackages.ocaml-lsp
      typescript-language-server
      nixfmt
      prettier
      stylua
      black
      isort
    ];

    initLua = ''
      vim.opt.syntax = "on"
      vim.opt.termguicolors = true
      require("tokyonight").setup({
        style = "night",
      })
      vim.cmd.colorscheme("tokyonight")

      -- Clipboard
      vim.opt.clipboard = "unnamedplus"

      -- Line numbers
      vim.opt.number = true
      vim.opt.relativenumber = true

      -- Auto pairs
      require("nvim-autopairs").setup({
        check_ts = true,
      })

      -- Buffer line
      require("bufferline").setup({
        options = {
          mode = "buffers",
          numbers = "ordinal",

          show_buffer_close_icons = true,
          show_close_icon = false,
          show_tab_indicators = true,

          separator_style = "slant",
          always_show_bufferline = true,

          show_buffer_icons = true,
          color_icons = true,
      },
    })

      -- Indentation
      vim.opt.expandtab = true
      vim.opt.shiftwidth = 4
      vim.opt.tabstop = 4
      vim.opt.softtabstop = 4

      require("ibl").setup({
        indent = {
          char = "│",
        },
        scope = {
          enabled = true,
          char = "│",
        },
      })

      -- Status Line
      require("lualine").setup({
        options = {
          theme = "tokyonight",
          globalstatus = true,
          section_separators = "",
          component_separators = "|",
        },
      })

      -- Treesitter 
      vim.api.nvim_create_autocmd("FileType", {
        callback = function(args)
	  pcall(vim.treesitter.start, args.buf)
	  end,
      })
      
      -- File icons
      require("nvim-web-devicons").setup({
        default = true,
        strict = true,

        override = {
          nix = {
            icon = "",
            color = "#7ebae4",
            name = "Nix",
          },
        },
      })

      -- Leader key
      vim.g.mapleader = " "
      vim.g.maplocalleader = " "

      -- fzf-lua setup
      require("fzf-lua").setup({
        winopts = {
          height = 0.85,
          width = 0.80,
          preview = {
            layout = "flex",
            flip_columns = 120,
          },
        },

        defaults = {
          file_icons = true,
          git_icons = true,
        },

        buffers = {
          file_icons = true,
          git_icons = true,
        },

        files = {
          fd_opts = "--type f --hidden --follow --exclude .git",
        },

        grep = {
          rg_opts = "--hidden --column --line-number --no-heading --color=always --smart-case --glob '!.git/*'",
        },

        keymap = {
          builtin = {
            ["<C-j>"] = "preview-page-down",
            ["<C-k>"] = "preview-page-up",
          },
          fzf = {
            ["ctrl-q"] = "select-all+accept",
          },
        },
      })

      -- Highlight current line
      vim.opt.cursorline = true
      vim.opt.cursorlineopt = "both"

      -- Current line appearance
      vim.api.nvim_set_hl(0, "CursorLine", {
        bg = "#30343f",
      })

      -- Highlight current line number
      vim.api.nvim_set_hl(0, "CursorLineNr", {
        fg = "#fabd2f",
        bold = true,
      })

      -- Keybindings
      local map = vim.keymap.set
      local opts = { noremap = true, silent = true }

      -- Fuzzy find
      map("n", "<leader>ff", "<cmd>FzfLua files<CR>",
        vim.tbl_extend("force", opts, { desc = "Find files" }))

      map("n", "<leader>fg", "<cmd>FzfLua live_grep<CR>",
        vim.tbl_extend("force", opts, { desc = "Live grep" }))

      map("n", "<leader>fb", "<cmd>FzfLua buffers<CR>",
        vim.tbl_extend("force", opts, { desc = "Find buffers" }))

      map("n", "<leader>fr", "<cmd>FzfLua oldfiles<CR>",
        vim.tbl_extend("force", opts, { desc = "Recent files" }))

      map("n", "<leader>fh", "<cmd>FzfLua helptags<CR>",
        vim.tbl_extend("force", opts, { desc = "Help tags" }))

      map("n", "<leader>fc", "<cmd>FzfLua commands<CR>",
        vim.tbl_extend("force", opts, { desc = "Find commands" }))

      map("n", "<leader>gf", "<cmd>FzfLua git_files<CR>",
        vim.tbl_extend("force", opts, { desc = "Git files" }))

      -- Navigate buffers
      map("n", "<leader>h", "<cmd>BufferLineCyclePrev<CR>",
        { desc = "Previous buffer" })

      map("n", "<leader>l", "<cmd>BufferLineCycleNext<CR>",
        { desc = "Next buffer" })

      -- Jump directly to buffer position
      map("n", "<leader>1", "<cmd>BufferLineGoToBuffer 1<CR>")
      map("n", "<leader>2", "<cmd>BufferLineGoToBuffer 2<CR>")
      map("n", "<leader>3", "<cmd>BufferLineGoToBuffer 3<CR>")
      map("n", "<leader>4", "<cmd>BufferLineGoToBuffer 4<CR>")
      map("n", "<leader>5", "<cmd>BufferLineGoToBuffer 5<CR>")
      map("n", "<leader>5", "<cmd>BufferLineGoToBuffer 5<CR>")
      map("n", "<leader>6", "<cmd>BufferLineGoToBuffer 6<CR>")
      map("n", "<leader>7", "<cmd>BufferLineGoToBuffer 7<CR>")
      map("n", "<leader>8", "<cmd>BufferLineGoToBuffer 8<CR>")
      map("n", "<leader>9", "<cmd>BufferLineGoToBuffer 9<CR>")

      -- Close buffer
      map("n", "<leader>bd", "<cmd>bdelete<CR>",
        { desc = "Close buffer" })

      -- Switch window (hover)
      vim.keymap.set("n", "<C-j>", "<C-w>w", {
        desc = "Switch between windows"
      })


      -- LSP
      vim.lsp.config("*", {
        capabilities =  require("cmp_nvim_lsp").default_capabilities(),
      })

      local servers = {
        lua_ls = {
            cmd = { "lua-language-server" },
            filetypes = { "lua" },
            root_markers = { ".luarc.json", ".luacheckrc", ".git" },
        },

        pyright = {
            cmd = { "pyright-langserver", "--stdio" },
            filetypes = { "python" },
            root_markers = {
                "pyproject.toml", "setup.py", "requirements.txt", ".git",
            },
        },

        nil_ls = {
            cmd = { "nil" },
            filetypes = { "nix" },
            root_markers = { "flake.nix", "shell.nix", ".git" },
        },

        bashls = {
            cmd = { "bash-language-server", "start" },
            filetypes = { "sh", "bash" },
            root_markers = { ".git" },
        },

        cmake = {
            cmd = { "cmake-language-server" },
            filetypes = { "cmake" },
            root_markers = { "CMakeLists.txt", ".git" },
        },

        jsonls = {
            cmd = { "vscode-json-language-server", "--stdio" },
            filetypes = { "json", "jsonc" },
            root_markers = { "package.json", ".git" },
        },

        taplo = {
            cmd = { "taplo", "lsp", "stdio" },
            filetypes = { "toml" },
            root_markers = { "Cargo.toml", ".git" },
        },

        yamlls = {
            cmd = { "yaml-language-server", "--stdio" },
            filetypes = { "yaml" },
            root_markers = { ".git" },
        },

        lemminx = {
            cmd = { "lemminx" },
            filetypes = { "xml", "xsd", "xsl", "xslt", "svg" },
            root_markers = { ".git" },
        },

        html = {
            cmd = { "vscode-html-language-server", "--stdio" },
            filetypes = { "html" },
            root_markers = { "package.json", ".git" },
        },

        cssls = {
            cmd = { "vscode-css-language-server", "--stdio" },
            filetypes = { "css", "scss", "less" },
            root_markers = { "package.json", ".git" },
        },

        ts_ls = {
            cmd = { "typescript-language-server", "--stdio" },
            filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
            root_markers = {
                "tsconfig.json", "jsconfig.json", "package.json", ".git",
            },
        },

        marksman = {
            cmd = { "marksman", "server" },
            filetypes = { "markdown" },
            root_markers = { ".marksman.toml", ".git" },
        },

        texlab = {
            cmd = { "texlab" },
            filetypes = { "tex", "plaintex", "bib" },
            root_markers = { ".latexmkrc", "latexmkrc", ".git" },
        },

        elixirls = {
            cmd = { "language_server.sh" },
            filetypes = { "elixir", "eelixir", "heex" },
            root_markers = { "mix.exs", ".git" },
        },

        elp = {
            cmd = { "elp" },
            filetypes = { "erlang" },
            root_markers = { "rebar.config", "erlang.mk", ".git" },
        },

        hls = {
            cmd = { "haskell-language-server-wrapper", "--lsp" },
            filetypes = { "haskell", "lhaskell" },
            root_markers = { "hie.yaml", "cabal.project", "stack.yaml", ".git" },
        },

        ocamllsp = {
            cmd = { "ocamllsp" },
            filetypes = { "ocaml", "ocamlinterface" },
            root_markers = { "dune-project", "opam", ".git" },
        },

        gopls = {
            cmd = { "gopls" },
            filetypes = { "go", "gomod", "gowork", "gotmpl" },
            root_markers = { "go.work", "go.mod", ".git" },
        },

        clangd = {
            cmd = { "clangd", "--background-index" },
            filetypes = { "c", "cpp", "objc", "objcpp" },
            root_markers = {
                "compile_commands.json",
                "compile_flags.txt",
                ".git",
            },
        },
    }

    for name, config in pairs(servers) do
        vim.lsp.config(name, config)
        vim.lsp.enable(name)
    end 

      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(event)
          local opts = { buffer = event.buf }
  
          vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
          vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
          vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
          vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
          vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
          vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
          vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts)
        end,
      })

      vim.diagnostic.config({
        virtual_text = {
            prefix = "⟹",
            spacing = 2,
        },
        
        signs = {
          text = {
              [vim.diagnostic.severity.ERROR] = "⨯",
              [vim.diagnostic.severity.WARN]  = "",
              [vim.diagnostic.severity.INFO]  = "󰋽",
              [vim.diagnostic.severity.HINT]  = "󰌶",
          },
        },

        virtual_lines = false,

        signs = true,
        underline = true,
        severity_sort = true,
      })

      -- Completions
      local cmp = require("cmp")
      local luasnip = require("luasnip")

      cmp.setup({
      snippet = {
          expand = function(args)
          luasnip.lsp_expand(args.body)
          end,
      },

      mapping = cmp.mapping.preset.insert({
          ["<C-Space>"] = cmp.mapping.complete(),
          ["<CR>"] = cmp.mapping.confirm({
          select = true,
          }),
          ["<Tab>"] = cmp.mapping.select_next_item(),
          ["<S-Tab>"] = cmp.mapping.select_prev_item(),
      }),

      sources = {
          { name = "nvim_lsp" },
          { name = "path" },
          { name = "buffer" },
      },
    })

    -- Disable netrw
    vim.g.loaded_netrw = 1
    vim.g.loaded_netrwPlugin = 1

    require("oil").setup({
      default_file_explorer = true,

      view_options = {
        show_hidden = true,
      },
    })

    vim.keymap.set("n", "<leader>pv", "<CMD>Oil<CR>", {
      desc = "Open parent directory",
    })
  '';
  };
}
