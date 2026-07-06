 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#faf9ff',
    base01 = '#eeedf4',
    base02 = '#e8e7ef',
    base03 = '#757780',
    base04 = '#44464f',
    base05 = '#1a1b20',
    base06 = '#1a1b20',
    base07 = '#1a1b20',
    base08 = '#ba1a1a',
    base09 = '#725573',
    base0A = '#575e71',
    base0B = '#465d91',
    base0C = '#dfbbde',
    base0D = '#afc6ff',
    base0E = '#bfc6dc',
    base0F = '#ffdad6',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  hi('TelescopeNormal',         { fg = '#1a1b20',          bg = '#faf9ff' })
  hi('TelescopeBorder',         { fg = '#757780',             bg = '#faf9ff' })
  hi('TelescopePromptNormal',   { fg = '#1a1b20',          bg = '#faf9ff' })
  hi('TelescopePromptBorder',   { fg = '#757780',             bg = '#faf9ff' })
  hi('TelescopePromptPrefix',   { fg = '#465d91',             bg = '#faf9ff' })
  hi('TelescopePromptCounter',  { fg = '#44464f',  bg = '#faf9ff' })
  hi('TelescopePromptTitle',    { fg = '#faf9ff',             bg = '#465d91' })
  hi('TelescopePreviewTitle',   { fg = '#faf9ff',             bg = '#575e71' })
  hi('TelescopeResultsTitle',   { fg = '#faf9ff',             bg = '#725573' })
  hi('TelescopeSelection',      { fg = '#1a1b20',          bg = '#e8e7ef' })
  hi('TelescopeSelectionCaret', { fg = '#465d91',             bg = '#e8e7ef' })
  hi('TelescopeMatching',       { fg = '#465d91',             bold = true })
end

 -- Register a signal handler for SIGUSR1 (matugen updates)
 local signal = vim.uv.new_signal()
 signal:start(
   'sigusr1',
   vim.schedule_wrap(function()
     package.loaded['matugen'] = nil
     require('matugen').setup()
   end)
 )

 return M
