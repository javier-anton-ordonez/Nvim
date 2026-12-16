-- El extra lang.clangd instala clangd + clangd_extensions + codelldb y lo configura bien.
local function term(cmd)
   vim.cmd("write")
   vim.cmd("botright split | terminal " .. cmd)
end

local function setup_c(buf)
   local function map(lhs, fn, desc)
      vim.keymap.set("n", lhs, fn, { buffer = buf, desc = desc })
   end
   map("<leader>cc", function()
      local f, out = vim.fn.shellescape(vim.fn.expand("%")), vim.fn.shellescape(vim.fn.expand("%:r"))
      term("gcc -Wall -Wextra -std=c17 -g " .. f .. " -o " .. out .. " && ./" .. out)
   end, "Compile and Run C")
   map("<leader>cm", function()
      term("make")
   end, "Run Make")
   map("<leader>cr", function()
      local out = vim.fn.input("Executable name: ", vim.fn.expand("%:r"))
      if out ~= "" then
         vim.cmd("botright split | terminal ./" .. vim.fn.shellescape(out))
      end
   end, "Run Executable")
end

local function setup_arduino(buf)
   local function map(lhs, fn, desc)
      vim.keymap.set("n", lhs, fn, { buffer = buf, desc = desc })
   end

   local function get_boards()
      local out = vim.fn.system("arduino-cli board list --format json 2>/dev/null")
      local ok, data = pcall(vim.json.decode, out)
      if not ok or type(data) ~= "table" then
         return {}
      end
      local ports = data.detected_ports or data
      local boards = {}
      for _, p in ipairs(ports) do
         local b = p.matching_boards and p.matching_boards[1]
         if p.port and b and b.fqbn then
            table.insert(boards, { port = p.port.address, name = b.name or "Unknown", fqbn = b.fqbn })
         end
      end
      return boards
   end

   local function select_board()
      local boards = get_boards()
      if #boards == 0 then
         vim.notify("No se detectaron placas Arduino conectadas", vim.log.levels.WARN)
         return nil
      elseif #boards == 1 then
         return boards[1]
      end
      local choices = { "Selecciona una placa:" }
      for i, b in ipairs(boards) do
         table.insert(choices, string.format("%d: %s (%s)", i, b.name, b.port))
      end
      return boards[vim.fn.inputlist(choices)]
   end

   vim.b.arduino_fqbn = vim.b.arduino_fqbn or "arduino:avr:uno"

   local function ensure_port()
      if vim.b.arduino_port then
         return vim.b.arduino_port
      end
      local b = select_board()
      if b then
         vim.b.arduino_port, vim.b.arduino_fqbn = b.port, b.fqbn
         return b.port
      end
   end

   map("<leader>cb", function()
      local common = {
         "arduino:avr:uno",
         "arduino:avr:nano",
         "arduino:avr:mega",
         "arduino:samd:mkr1000",
         "esp32:esp32:esp32",
         "esp8266:esp8266:nodemcuv2",
      }
      local choices = { "Selecciona tipo de placa:" }
      for i, f in ipairs(common) do
         table.insert(choices, string.format("%d: %s", i, f))
      end
      table.insert(choices, string.format("%d: Introducir manualmente", #common + 1))
      local c = vim.fn.inputlist(choices)
      if c > 0 and c <= #common then
         vim.b.arduino_fqbn = common[c]
      elseif c == #common + 1 then
         local f = vim.fn.input("FQBN: ", vim.b.arduino_fqbn)
         if f ~= "" then
            vim.b.arduino_fqbn = f
         end
      else
         return
      end
      vim.notify("Placa configurada: " .. vim.b.arduino_fqbn)
   end, "Cambiar Board (FQBN)")

   map("<leader>cp", function()
      local b = select_board()
      if b then
         vim.b.arduino_port, vim.b.arduino_fqbn = b.port, b.fqbn
         vim.notify(string.format("Puerto: %s | Placa: %s", b.port, b.fqbn))
      end
   end, "Cambiar Puerto")

   map("<leader>cc", function()
      term("arduino-cli compile --fqbn " .. vim.b.arduino_fqbn .. " .")
   end, "Compile Arduino")
   map("<leader>cu", function()
      local port = ensure_port()
      if port then
         term("arduino-cli upload -p " .. port .. " --fqbn " .. vim.b.arduino_fqbn .. " .")
      end
   end, "Upload Arduino")
   map("<leader>cs", function()
      local port = ensure_port()
      if port then
         vim.cmd("botright split | terminal arduino-cli monitor -p " .. port)
      end
   end, "Serial Monitor Arduino")
   map("<leader>cl", function()
      vim.cmd("botright split | terminal arduino-cli board list")
   end, "List Arduino Boards")
end

return {
   -- .ino se trata como C++ para que clangd funcione
   {
      "LazyVim/LazyVim",
      opts = function()
         vim.filetype.add({ extension = { ino = "cpp" } })
         local g = vim.api.nvim_create_augroup("user_c_keys", { clear = true })
         vim.api.nvim_create_autocmd("FileType", {
            group = g,
            pattern = { "c", "cpp" },
            callback = function(ev)
               if vim.fn.expand("%:e") == "ino" then
                  setup_arduino(ev.buf)
               elseif ev.match == "c" then
                  setup_c(ev.buf)
               end
            end,
         })
      end,
   },

   {
      "nvim-treesitter/nvim-treesitter",
      opts = function(_, opts)
         opts.ensure_installed = opts.ensure_installed or {}
         vim.list_extend(opts.ensure_installed, { "c", "cpp", "cmake", "make", "arduino" })
      end,
   },

   {
      "mason-org/mason.nvim",
      opts = function(_, opts)
         opts.ensure_installed = opts.ensure_installed or {}
         vim.list_extend(opts.ensure_installed, { "clangd", "clang-format" })
      end,
   },

   {
      "stevearc/conform.nvim",
      optional = true,
      opts = { formatters_by_ft = { c = { "clang-format" }, cpp = { "clang-format" } } },
   },

   "neovim/nvim-lspconfig",
   opts = {
      servers = {
         clangd = {
            cmd = {
               "clangd",
               "--background-index",
               "--clang-tidy",
               "--header-insertion=iwyu",
               "--completion-style=detailed",
               "--function-arg-placeholders",
               "--fallback-style=llvm",
               "--query-driver=**/.platformio/packages/toolchain-*/bin/*",
            },
         },
      },
   },
   {
      "neovim/nvim-lspconfig",
      opts = {
         servers = {
            clangd = {
               cmd = {
                  "clangd",
                  "--background-index",
                  "--clang-tidy",
                  "--header-insertion=iwyu",
                  "--completion-style=detailed",
                  "--function-arg-placeholders",
                  "--fallback-style=llvm",
                  "--query-driver=**/.platformio/packages/toolchain-*/bin/*",
               },
            },
         },
      },
   },
}
