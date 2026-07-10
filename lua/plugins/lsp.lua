-- Keymaps LSP por buffer
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("LspKeymaps", { clear = true }),
  callback = function(event)
    local map = function(keys, func, desc)
      vim.keymap.set("n", keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
    end

    map("gd",         vim.lsp.buf.definition,      "Ir a definición")
    map("gD",         vim.lsp.buf.declaration,     "Ir a declaración")
    map("gr",         vim.lsp.buf.references,      "Ver referencias")
    map("gi",         vim.lsp.buf.implementation,  "Ir a implementación")
    map("K",          vim.lsp.buf.hover,           "Hover docs")
    map("<C-k>",      vim.lsp.buf.signature_help,  "Signature help")
    map("<leader>rn", vim.lsp.buf.rename,          "Renombrar símbolo")
    map("<leader>ca", vim.lsp.buf.code_action,     "Code actions")
    map("<leader>D",  vim.lsp.buf.type_definition, "Tipo de definición")
    map("[d", function() vim.diagnostic.jump({ count = -1, float = true }) end, "Diagnóstico anterior")
    map("]d", function() vim.diagnostic.jump({ count =  1,  float = true }) end, "Diagnóstico siguiente")
    map("<leader>dl", vim.diagnostic.setloclist, "Lista diagnósticos")
  end,
})

-- Diagnósticos
vim.diagnostic.config({
  virtual_text     = { prefix = "●" },
  signs            = true,
  underline        = true,
  update_in_insert = false,
  severity_sort    = true,
  float = {
    focusable = false,
    border    = "rounded",
    source    = "always",
  },
})

local signs = { Error = " ", Warn = " ", Hint = "󰠠 ", Info = " " }
for type, icon in pairs(signs) do
  local hl = "DiagnosticSign" .. type
  vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = "" })
end

-- Capabilities para nvim-cmp
local capabilities = require("cmp_nvim_lsp").default_capabilities()

-- ─── Configuraciones por servidor ──────────────────────────────────────────

vim.lsp.config("pyright", {
  capabilities = capabilities,
  settings = {
    python = {
      analysis = {
        typeCheckingMode       = "basic",
        autoSearchPaths        = true,
        useLibraryCodeForTypes = true,
      },
    },
  },
})

vim.lsp.config("ts_ls", {
  capabilities = capabilities,
})

vim.lsp.config("lua_ls", {
  capabilities = capabilities,
  settings = {
    Lua = {
      runtime     = { version = "LuaJIT" },
      diagnostics = { globals = { "vim" } },
      workspace   = {
        library         = vim.api.nvim_get_runtime_file("", true),
        checkThirdParty = false,
      },
      telemetry = { enable = false },
    },
  },
})

vim.lsp.config("bashls", {
  capabilities = capabilities,
})

vim.lsp.config("yamlls", {
  capabilities = capabilities,
  settings = {
    yaml = {
      schemas = {
        ["https://json.schemastore.org/github-workflow.json"] = ".github/workflows/*.yml",
        ["https://raw.githubusercontent.com/compose-spec/compose-spec/master/schema/compose-spec.json"] = "docker-compose*.yml",
      },
      validate   = true,
      hover      = true,
      completion = true,
    },
  },
})

vim.lsp.config("sqlls", {
  capabilities = capabilities,
})

-- ─── Mason ─────────────────────────────────────────────────────────────────

require("mason").setup({
  ui = {
    border = "rounded",
    icons  = {
      package_installed   = "✓",
      package_pending     = "➜",
      package_uninstalled = "✗",
    },
  },
})

require("mason-lspconfig").setup({
  ensure_installed = {
    "pyright",
    "ts_ls",
    "lua_ls",
    "bashls",
    "yamlls",
    "sqlls",
  },
  automatic_installation = true,
})
