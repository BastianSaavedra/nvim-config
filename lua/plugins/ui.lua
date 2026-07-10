-- Tokyonight
require("tokyonight").setup({
  style = "night",       -- "storm" | "night" | "moon" | "day"
  transparent = false,
  terminal_colors = true,
  styles = {
    comments = { italic = true },
    keywords = { italic = true },
    functions = {},
    variables = {},
  },
  sidebars = { "nvim-tree", "trouble", "qf" },
})

require("catppuccin").setup({ flavour = "mocha" , transparent_background = false })
require("gruvbox").setup({ contrast = "hard" })
require("kanagawa").setup({ theme =  "wave" })
require("rose-pine").setup({ variant = "main" })

require("themery").setup({
  themes = {
    { name = "Tokyonight", colorscheme = "tokyonight" },
    { name = "Catppuccin", colorscheme = "catppuccin" },
    { name = "Gruvbox", colorscheme = "gruvbox" },
    { name = "Kanagawa", colorscheme = "kanagawa" },
    { name = "Rosé Pine", colorscheme = "rose-pine" },
  },
  livePreview = true,
})


-- Lualine
require("lualine").setup({
  options = {
    theme = "tokyonight",
    component_separators = { left = "", right = "" },
    section_separators   = { left = "", right = "" },
    globalstatus = true,
  },
  sections = {
    lualine_a = { "mode" },
    lualine_b = { "branch", "diff", "diagnostics" },
    lualine_c = { { "filename", path = 1 } },
    lualine_x = { "encoding", "fileformat", "filetype" },
    lualine_y = { "progress" },
    lualine_z = { "location" },
  },
})

-- Indent blankline
require("ibl").setup({
  indent = { char = "│" },
  scope  = { enabled = true },
})

-- Which-key
require("which-key").setup({
  delay = 400,
})
