
-- ==========================================================================
-- 1. CARGA SEGURA DE PLUGINS CON PACKADD
-- ==========================================================================
-- Forzamos a Neovim a buscar los plugins en tus directorios pack/*/opt/
pcall(vim.cmd, "packadd nvim-treesitter")
pcall(vim.cmd, "packadd nvim-treesitter-textobjects")

-- Intentamos requerir el módulo principal de Treesitter
local status_ts, ts = pcall(require, "nvim-treesitter")
if not status_ts then
  vim.notify("Advertencia: No se pudo cargar 'nvim-treesitter'. Asegúrate de que está en tu ruta pack/", vim.log.levels.WARN)
  return
end

-- ==========================================================================
-- 2. CONFIGURACIÓN PRINCIPAL DE TREESITTER (Estándar Moderno)
-- ==========================================================================
-- Inicializamos el plugin base
ts.setup({
  -- Especifica la ruta de instalación de los parsers (opcional, usa la de por defecto)
  install_dir = vim.fn.stdpath("data") .. "/site"
})

-- Lista exhaustiva de los lenguajes que solicitaste asegurar
local lenguajes_a_instalar = {
  "python", "typescript", "javascript", "lua", "bash",
  "sql", "yaml", "json", "html", "css", "markdown",
  "markdown_inline", "vim", "vimdoc",
}

-- Ejecuta la instalación / actualización de los parsers de forma automática
ts.install(lenguajes_a_instalar)

-- NOTA: El resaltado (highlight) y la indentación automática basados en Treesitter
-- vienen activados por defecto de manera nativa en las versiones modernas de Neovim.

-- ==========================================================================
-- 3. CONFIGURACIÓN DE TEXTOBJECTS (Módulo Separado)
-- ==========================================================================
-- Intentamos requerir el módulo secundario de textobjects
local status_to, textobjects = pcall(require, "nvim-treesitter-textobjects")
if status_to then
  textobjects.setup({
    select = {
      enable = true,
      lookahead = true, -- Salta automáticamente al siguiente textobject
      keymaps = {
        ["af"] = "@function.outer",
        ["if"] = "@function.inner",
        ["ac"] = "@class.outer",
        ["ic"] = "@class.inner",
        ["aa"] = "@parameter.outer",
        ["ia"] = "@parameter.inner",
      },
    },
    move = {
      enable = true,
      set_jumps = true, -- Agrega los movimientos al jumplist (para usar Ctrl+O y Ctrl+I)
      goto_next_start = {
        ["]f"] = "@function.outer",
        ["]c"] = "@class.outer"
      },
      goto_previous_start = {
        ["[f"] = "@function.outer",
        ["[c"] = "@class.outer"
      },
    },
  })
else
  vim.notify("Nota: 'nvim-treesitter-textobjects' no está instalado. Mapeos af/if/ac/ic desactivados.", vim.log.levels.INFO)
end
