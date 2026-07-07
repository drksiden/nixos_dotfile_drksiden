return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        gopls = { mason = false },
        nil_ls = { mason = false },
        ruff = { mason = false },
      },
    },
  },
}
