local telescope = require("telescope")
local actions   = require("telescope.actions")

telescope.setup({
  defaults = {
    prompt_prefix   = " ",
    selection_caret = " ",
    path_display    = { "smart" },
    file_ignore_patterns = {
      "node_modules", ".git/", "__pycache__", "%.pyc",
      "%.lock", "dist/", "build/",
    },
    mappings = {
      i = {
        ["<C-k>"] = actions.move_selection_previous,
        ["<C-j>"] = actions.move_selection_next,
        ["<C-q>"] = actions.send_selected_to_qflist + actions.open_qflist,
        ["<Esc>"] = actions.close,
      },
    },
  },
  pickers = {
    find_files  = { hidden = true },
    live_grep   = { additional_args = { "--hidden" } },
  },
})

-- fzf nativo (más rápido)
pcall(telescope.load_extension, "fzf")
