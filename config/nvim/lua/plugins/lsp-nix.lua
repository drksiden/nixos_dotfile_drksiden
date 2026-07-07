return {
  {
    "mason-org/mason-lspconfig.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      -- убираем из авто-установки Mason то, что уже приходит из Nix
      local skip = { "gopls", "nil_ls", "ruff" }
      for _, name in ipairs(skip) do
        for i, v in ipairs(opts.ensure_installed) do
          if v == name then
            table.remove(opts.ensure_installed, i)
            break
          end
        end
      end
    end,
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        gopls = {},
        nil_ls = {},
        ruff = {},
      },
    },
  },
}
