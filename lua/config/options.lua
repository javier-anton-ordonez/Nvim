-- Opciones cargadas antes de lazy.nvim
vim.opt.relativenumber = false

-- Tabs: 2 espacios
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2
vim.opt.expandtab = true

-- Bordes redondeados en las ventanas flotantes (hover, diagnosticos...)
vim.o.winborder = "rounded"

-- La config de diagnosticos esta en lua/plugins/ide.lua,
-- porque LazyVim la sobrescribe al arrancar el LSP.
