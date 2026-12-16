return {
  -- Live preview para Markdown y HTML
  {
    "brianhuster/live-preview.nvim",
    ft = { "markdown", "html" },
    dependencies = {
      "nvim-telescope/telescope.nvim",
    },
    keys = {
      { "<leader>mp", "<cmd>LivePreview<cr>", desc = "Live Preview Start" },
      { "<leader>ms", "<cmd>StopPreview<cr>", desc = "Live Preview Stop" },
    },
    config = function()
      require("livepreview").setup({
        -- Puerto para el servidor
        port = 5500,
        -- Auto-abrir navegador
        autokill = true,
      })
    end,
  },
}
