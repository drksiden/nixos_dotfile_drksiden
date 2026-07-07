return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        gopls = { mason = false },
        nil_ls = { mason = false },
        ruff = { mason = false },
        zls = { mason = false },
        pyright = { mason = false },
        tailwindcss = { mason = false },
        ts_ls = { mason = false },
      },
    },
  },
}
