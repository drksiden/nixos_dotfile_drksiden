return {
  "chrisgrieser/nvim-various-textobjs",
  event = "VeryLazy",
  opts = { useDefaultKeymaps = false },
  keys = {
    { "<leader>w", mode = { "o", "x" }, function() require("various-textobjs").subword() end, desc = "Subword textobj" },
    -- прыжки по границам camelCase/snake_case как motion
    { "]w", function() require("various-textobjs").nextSubword("start") end, desc = "Next subword start" },
    { "[w", function() require("various-textobjs").nextSubword("end") end, desc = "Prev subword end" },
  },
}
