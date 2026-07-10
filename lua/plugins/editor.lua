-- Neo-tree
vim.g.neo_tree_remove_legacy_commands = 1

require("neo-tree").setup({
  close_if_last_window    = true,
  popup_border_style      = "rounded",
  enable_git_status       = true,
  enable_diagnostics      = true,
  use_default_mappings    = true,
  sources = { "filesystem", "buffers", "git_status" },

  default_component_configs = {
    indent = {
      indent_size        = 2,
      padding            = 1,
      with_markers       = true,
      indent_marker      = "│",
      last_indent_marker = "└",
      with_expanders     = true,
      expander_collapsed = "",
      expander_expanded  = "",
    },
    icon = {
      folder_closed     = "",
      folder_open       = "",
      folder_empty      = "",
      folder_empty_open = "󰷏",
      default           = "󰈚",
    },
    modified = { symbol = "●" },
    name = {
      trailing_slash        = false,
      use_git_status_colors = true,
    },
    git_status = {
      symbols = {
        added     = "",
        modified  = "",
        deleted   = "󰆴",
        renamed   = "󰁕",
        untracked = "",
        ignored   = "",
        unstaged  = "󰄱",
        staged    = "",
        conflict  = "",
      },
    },
  },

  window = {
    position = "right",
    width     = 35,
    mappings  = {
      ["<space>"] = "toggle_node",
      ["<cr>"]    = "open",
      ["s"]       = "open_vsplit",
      ["S"]       = "open_split",
      ["t"]       = "open_tabnew",
      ["P"]       = { "toggle_preview", config = { use_float = true } },
      ["C"]       = "close_node",
      ["z"]       = "close_all_nodes",
      ["a"]       = { "add", config = { show_path = "relative" } },
      ["d"]       = "delete",
      ["r"]       = "rename",
      ["y"]       = "copy_to_clipboard",
      ["x"]       = "cut_to_clipboard",
      ["p"]       = "paste_from_clipboard",
      ["q"]       = "close_window",
      ["R"]       = "refresh",
      ["?"]       = "show_help",
    },
  },

  filesystem = {
    filtered_items = {
      visible         = false,
      hide_dotfiles   = false,
      hide_gitignored = true,
      hide_by_name    = { ".git", "node_modules", "__pycache__" },
    },
    follow_current_file    = { enabled = true },
    use_libuv_file_watcher = true,
  },

  buffers    = { follow_current_file = { enabled = true } },
  git_status = { window = { position = "float" } },
})

-- ─── Autopairs ────────────────────────────────────────────────────────────────
require("nvim-autopairs").setup({
  check_ts = true,
})

-- ─── Comment ──────────────────────────────────────────────────────────────────
require("Comment").setup()

-- ─── Gitsigns ─────────────────────────────────────────────────────────────────
require("gitsigns").setup({
  signs = {
    add          = { text = "▎" },
    change       = { text = "▎" },
    delete       = { text = "▁" },
    topdelete    = { text = "▔" },
    changedelete = { text = "▎" },
  },
  on_attach = function(bufnr)
    local gs  = package.loaded.gitsigns
    local map = function(mode, l, r, desc)
      vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
    end
    map("n", "]c",         gs.next_hunk,    "Git: siguiente hunk")
    map("n", "[c",         gs.prev_hunk,    "Git: hunk anterior")
    map("n", "<leader>hs", gs.stage_hunk,   "Git: stage hunk")
    map("n", "<leader>hr", gs.reset_hunk,   "Git: reset hunk")
    map("n", "<leader>hp", gs.preview_hunk, "Git: preview hunk")
    map("n", "<leader>hb", gs.blame_line,   "Git: blame línea")
  end,
})

-- ─── Trouble ──────────────────────────────────────────────────────────────────
require("trouble").setup()

-- ─── Conform (formateo) ───────────────────────────────────────────────────────
require("conform").setup({
  formatters_by_ft = {
    python     = { "black", "isort" },
    typescript = { "prettier" },
    javascript = { "prettier" },
    lua        = { "stylua" },
    yaml       = { "prettier" },
    json       = { "prettier" },
    sql        = { "sqlfmt" },
    sh         = { "shfmt" },
    bash       = { "shfmt" },
  },
  format_on_save = false,
})

-- ─── nvim-lint ────────────────────────────────────────────────────────────────
local lint = require("lint")
lint.linters_by_ft = {
  python     = { "ruff" },
  typescript = { "eslint_d" },
  javascript = { "eslint_d" },
  yaml       = { "yamllint" },
  sh         = { "shellcheck" },
  bash       = { "shellcheck" },
}

vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost", "InsertLeave" }, {
  callback = function()
    require("lint").try_lint()
  end,
})
