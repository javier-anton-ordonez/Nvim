-- El extra lang.python instala pyright + ruff, venv-selector (<leader>cv)
-- y nvim-dap-python. Aqui solo se detecta .venv automaticamente.
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        pyright = {
          before_init = function(_, config)
            local root = config.root_dir or vim.fn.getcwd()
            local py = root .. "/.venv/bin/python"
            if vim.uv.fs_stat(py) then
              config.settings = config.settings or {}
              config.settings.python =
                vim.tbl_deep_extend("force", config.settings.python or {}, { pythonPath = py })
            end
          end,
          settings = {
            python = {
              analysis = {
                autoSearchPaths = true,
                diagnosticMode = "workspace",
                useLibraryCodeForTypes = true,
                typeCheckingMode = "basic",
              },
            },
          },
        },
      },
    },
  },
  {
    "stevearc/conform.nvim",
    opts = { formatters_by_ft = { python = { "ruff_fix", "ruff_format" } } },
  },
}
