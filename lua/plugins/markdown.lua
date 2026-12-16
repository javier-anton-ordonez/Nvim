return {
  -- Markdown con tabla de contenidos y mejoras
  {
    "preservim/vim-markdown",
    ft = { "markdown" },
    config = function()
      vim.g.vim_markdown_folding_disabled = 1
      vim.g.vim_markdown_frontmatter = 1
      vim.g.vim_markdown_toml_frontmatter = 1
      vim.g.vim_markdown_json_frontmatter = 1
      vim.g.vim_markdown_strikethrough = 1
      vim.g.vim_markdown_new_list_item_indent = 2
      vim.g.vim_markdown_auto_insert_bullets = 1  -- Auto-insert bullets
      vim.g.vim_markdown_conceal = 0
      vim.g.vim_markdown_conceal_code_blocks = 0
      -- Auto-continuation de listas (1. 2. 3. / - * +)
      vim.g.vim_markdown_new_list_item_indent = 0
      vim.g.vim_markdown_auto_extension_ext = 'md'
    end,
  },

  -- Render markdown en el buffer
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" },
    opts = {
      file_types = { "markdown" },
      heading = {
        enabled = true,
        sign = true,
        icons = { "󰲡 ", "󰲣 ", "󰲥 ", "󰲧 ", "󰲩 ", "󰲫 " },
      },
      code = {
        enabled = true,
        sign = true,
        style = "full",
        left_pad = 2,
        right_pad = 2,
      },
      dash = {
        enabled = true,
        icon = "─",
        width = "full",
      },
      bullet = {
        enabled = true,
        icons = { "●", "○", "◆", "◇" },
      },
      checkbox = {
        enabled = true,
        unchecked = { icon = "󰄱 " },
        checked = { icon = "󰱒 " },
      },
      quote = {
        enabled = true,
        icon = "▋",
      },
      pipe_table = {
        enabled = true,
        style = "full",
      },
    },
  },

  -- Generador de tabla de contenidos
  {
    "mzlogin/vim-markdown-toc",
    ft = { "markdown" },
    cmd = { "GenTocGFM", "GenTocRedcarpet", "GenTocGitLab", "GenTocMarked" },
    keys = {
      { "<leader>mT", "<cmd>GenTocGFM<cr>", desc = "Generate TOC (GitHub)" },
    },
  },

  -- Spell checking para inglés y español
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        ltex = {
          settings = {
            ltex = {
              language = "auto",
              additionalRules = {
                enablePickyRules = true,
                motherTongue = "es",
              },
              checkFrequency = "save",
              -- Idiomas habilitados
              enabled = { "en-US", "es" },
              -- Diccionarios personalizados
              dictionary = {
                ["en-US"] = {},
                ["es"] = {},
              },
            },
          },
          filetypes = { "markdown", "text", "tex" },
        },
      },
    },
  },

  -- Autocompletado mejorado para markdown
  {
    "hrsh7th/nvim-cmp",
    opts = function(_, opts)
      local cmp = require("cmp")
      opts.sources = cmp.config.sources(vim.list_extend(opts.sources or {}, {
        { name = "path" },
        { name = "buffer", keyword_length = 5 },
        { name = "emoji" },
      }))
    end,
  },

  -- Telescope para buscar en notas markdown
  {
    "nvim-telescope/telescope.nvim",
    keys = {
      {
        "<leader>fn",
        function()
          require("telescope.builtin").find_files({
            cwd = vim.fn.expand("~"),
            prompt_title = "Find Markdown Notes",
            find_command = { "fd", "-e", "md", "-t", "f" },
          })
        end,
        desc = "Find Markdown Notes",
      },
      {
        "<leader>sn",
        function()
          require("telescope.builtin").live_grep({
            cwd = vim.fn.expand("~"),
            prompt_title = "Search in Markdown Notes",
            glob_pattern = "*.md",
          })
        end,
        desc = "Search in Markdown Notes",
      },
    },
  },

  -- Configuración específica para archivos markdown
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed or {}, {
        "markdown",
        "markdown_inline",
      })
    end,
  },

  -- Autocommands para markdown
  {
    "LazyVim/LazyVim",
    opts = function()
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "markdown",
        callback = function()
          -- Configuración de spell checking
          vim.opt_local.spell = true
          vim.opt_local.spelllang = { "en_us", "es" }

          -- Configuración de wrapping
          vim.opt_local.wrap = true
          vim.opt_local.linebreak = true
          vim.opt_local.breakindent = true

          -- Configuración de indentación
          vim.opt_local.tabstop = 3
          vim.opt_local.shiftwidth = 3
          vim.opt_local.expandtab = true

          -- Ocultar caracteres de formato
          vim.opt_local.conceallevel = 2

          -- Auto-continuación de listas
          vim.opt_local.formatoptions:append("r")  -- Auto-insert bullet on Enter in insert mode
          vim.opt_local.formatoptions:append("o")  -- Auto-insert bullet on 'o'/'O' in normal mode
          vim.opt_local.comments = "b:*,b:-,b:+,n:>"  -- Define bullets y quotes
        end,
      })
    end,
  },
}