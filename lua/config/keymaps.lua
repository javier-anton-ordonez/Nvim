local map = vim.keymap.set

-- Portapapeles del sistema
map("v", "y", '"+y', { noremap = true, desc = "Yank to system clipboard" })
map("v", "<C-S-c>", '"+y', { desc = "Copy to system clipboard" })
map("n", "<C-S-c>", '"+Y', { desc = "Copy line to system clipboard" })
map({ "n", "v" }, "<C-S-v>", '"+P', { desc = "Paste from system clipboard" })
map({ "i", "c" }, "<C-S-v>", "<C-r>+", { desc = "Paste from system clipboard" })

-- Terminal flotante: <Espacio> t abre/oculta (el proceso sigue vivo al ocultarla)
-- Dentro: q (modo normal) o <C-/> la ocultan; <Esc><Esc> pasa a modo normal.

map("n", "<leader>t", function()
   Snacks.terminal.toggle(nil, {
      win = {
         position = "float",
         border = "rounded",
         width = 0.85,
         height = 0.85,
         keys = {
            term_normal = false, -- quita el "doble Esc" por defecto
            hide_esc = {
               "<esc>",
               function(self)
                  self:hide()
               end,
               mode = { "t", "n" },
               desc = "Hide terminal",
            },
         },
      },
   })
end, { desc = "Floating terminal" })
