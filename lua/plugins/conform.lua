-- Carga conform.nvim desde la carpeta de paquetes opcionales
vim.cmd([[packadd conform.nvim]])

-- Configura el comportamiento del formateador
local conform = require("conform")

conform.setup({
  formatters_by_ft = {
    python = { "isort", "black" }, -- Isort organiza los imports; Black formatea el código
  },
})

-- Crea un autocomando nativo para formatear antes de escribir el archivo (:w)
vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*.py",
  callback = function(args)
    conform.format({
      bufnr = args.buf,
      async = false, -- Debe ser falso para asegurar que guarde el archivo ya modificado
      timeout_ms = 500,
    })
  end,
})
