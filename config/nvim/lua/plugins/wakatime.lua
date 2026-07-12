return {
  {
    "wakatime/vim-wakatime",
    lazy = false,
    config = function()
      vim.g.wakatime_Path = "wakatime-cli"
    end,
  },
}
