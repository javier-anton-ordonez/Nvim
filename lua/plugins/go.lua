-- El extra lang.go (importado en config/lazy.lua) ya instala gopls, delve,
-- gofumpt, goimports y treesitter. Aqui solo ajustes.
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        gopls = {
          settings = {
            gopls = {
              analyses = { unusedparams = true, shadow = true },
              staticcheck = true,
              gofumpt = true,
              hints = {
                assignVariableTypes = true,
                parameterNames = true,
                rangeVariableTypes = true,
                compositeLiteralFields = false,
                compositeLiteralTypes = false,
                constantValues = false,
                functionTypeParameters = false,
              },
            },
          },
        },
      },
    },
  },
}
