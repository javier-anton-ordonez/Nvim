-- El extra lang.rust (rustaceanvim + crates.nvim + codelldb) ya hace el trabajo.
-- rust-analyzer lo gestiona rustaceanvim, NO lspconfig.
return {
  {
    "mrcjkb/rustaceanvim",
    opts = {
      server = {
        default_settings = {
          ["rust-analyzer"] = {
            check = { command = "clippy", extraArgs = { "--no-deps" } },
            cargo = { allFeatures = true },
            inlayHints = {
              chainingHints = { enable = true },
              closingBraceHints = { enable = true, minLines = 25 },
              parameterHints = { enable = true },
              typeHints = { enable = true },
              bindingModeHints = { enable = false },
              lifetimeElisionHints = { enable = "never" },
              reborrowHints = { enable = "never" },
              closureReturnTypeHints = { enable = "never" },
            },
          },
        },
      },
    },
  },
  {
    "stevearc/conform.nvim",
    opts = { formatters_by_ft = { rust = { "rustfmt" } } },
  },
}
