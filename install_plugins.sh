#!/usr/bin/env bash
# ~/.config/nvim/install_plugins.sh

PACK_DIR="$HOME/.config/nvim/pack/plugins/start"
mkdir -p "$PACK_DIR"

plugins=(

  # Colorscheme
  "https://github.com/folke/tokyonight.nvim"
  "https://github.com/folke/tokyonight.nvim"
  "https://github.com/catppuccin/nvim"
  "https://github.com/ellisonleao/gruvbox.nvim"
  "https://github.com/rebelot/kanagawa.nvim"
  "https://github.com/rose-pine/neovim"
  "https://github.com/zaldih/themery.nvim"

  # LSP
  "https://github.com/neovim/nvim-lspconfig"
  "https://github.com/williamboman/mason.nvim"
  "https://github.com/williamboman/mason-lspconfig.nvim"

  # Completion
  "https://github.com/hrsh7th/nvim-cmp"
  "https://github.com/hrsh7th/cmp-nvim-lsp"
  "https://github.com/hrsh7th/cmp-buffer"
  "https://github.com/hrsh7th/cmp-path"
  "https://github.com/L3MON4D3/LuaSnip"
  "https://github.com/saadparwaiz1/cmp_luasnip"
  "https://github.com/rafamadriz/friendly-snippets"
  "https://github.com/stevearc/conform.nvim"

  # Treesitter
  "https://github.com/nvim-treesitter/nvim-treesitter"
  "https://github.com/nvim-treesitter/nvim-treesitter-textobjects"

  # Telescope
  "https://github.com/nvim-telescope/telescope.nvim"
  "https://github.com/nvim-lua/plenary.nvim"
  "https://github.com/nvim-telescope/telescope-fzf-native.nvim"

  # UI
  "https://github.com/nvim-lualine/lualine.nvim"
  "https://github.com/nvim-tree/nvim-web-devicons"
  "https://github.com/lukas-reineke/indent-blankline.nvim"
  "https://github.com/folke/which-key.nvim"

  # Editor
  "https://github.com/nvim-neo-tree/neo-tree.nvim"
  "https://github.com/MunifTanjim/nui.nvim"
  "https://github.com/windwp/nvim-autopairs"
  "https://github.com/numToStr/Comment.nvim"
  "https://github.com/lewis6991/gitsigns.nvim"
  "https://github.com/folke/trouble.nvim"
  "https://github.com/stevearc/conform.nvim"
  "https://github.com/mfussenegger/nvim-lint"
  "https://github.com/DaikyXendo/nvim-material-icon"

)

for url in "${plugins[@]}"; do
  name=$(basename "$url")
  if [ -d "$PACK_DIR/$name" ]; then
    echo "✓ $name ya existe, actualizando..."
    git -C "$PACK_DIR/$name" pull --ff-only
  else
    echo "→ Clonando $name..."
    git clone --depth 1 "$url" "$PACK_DIR/$name"
  fi
done

echo ""
echo "✅ Plugins instalados. Abre nvim y ejecuta :TSUpdate"
