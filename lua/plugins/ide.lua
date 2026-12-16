-- Nucleo "IDE": completado, hover, diagnosticos. Todo sobre los defaults de LazyVim.
return {
  -- nvim-cmp desactivado: el completado lo hace blink.cmp (motor de LazyVim).
  -- (markdown.lua aun declara nvim-cmp; esto evita que se instale y compita.)
  { "hrsh7th/nvim-cmp", enabled = false },

  {
    "saghen/blink.cmp",
    opts = {
      completion = {
        menu = { border = "rounded", max_height = 15, scrollbar = true },
        documentation = {
          auto_show = true,
          auto_show_delay_ms = 150,
          window = { border = "rounded", max_width = 80, max_height = 20 },
        },
        ghost_text = { enabled = false },
      },
      -- Ayuda de firma: muestra los parametros de la funcion mientras escribes
      signature = {
        enabled = true,
        window = { border = "rounded", max_width = 80 },
      },
    },
  },

  -- LSP: diagnosticos, inlay hints y hover con K
  {
    "neovim/nvim-lspconfig",
    opts = {
      diagnostics = {
        underline = true,
        update_in_insert = false,
        severity_sort = true,
        -- Resumen corto en las demas lineas...
        virtual_text = { spacing = 4, source = "if_many", prefix = "●", current_line = false },
        -- ...y el mensaje COMPLETO (con salto de linea) en la linea del cursor
        virtual_lines = { current_line = true },
        float = { border = "rounded", source = true },
      },
      inlay_hints = { enabled = true },
      servers = {
        ["*"] = {
          keys = {
            {
              "K",
              function()
                return vim.lsp.buf.hover({ border = "rounded", max_width = 100, max_height = 30 })
              end,
              desc = "Hover",
            },
          },
        },
      },
    },
  },

  -- Navegar entre Neovim y tmux con Ctrl+h/j/k/l
  {
    "christoomey/vim-tmux-navigator",
    keys = {
      { "<C-h>", "<cmd>TmuxNavigateLeft<cr>", desc = "Go to left window" },
      { "<C-j>", "<cmd>TmuxNavigateDown<cr>", desc = "Go to lower window" },
      { "<C-k>", "<cmd>TmuxNavigateUp<cr>", desc = "Go to upper window" },
      { "<C-l>", "<cmd>TmuxNavigateRight<cr>", desc = "Go to right window" },
    },
  },
}
