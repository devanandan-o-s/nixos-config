 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#000000',
    base01 = '#03131b',
    base02 = '#091d28',
    base03 = '#616b71',
    base04 = '#afb3b6',
    base05 = '#f2f2f3',
    base06 = '#f2f2f3',
    base07 = '#f2f2f3',
    base08 = '#fd4663',
    base09 = '#cc8166',
    base0A = '#a8aee9',
    base0B = '#a2d1ef',
    base0C = '#e9ac96',
    base0D = '#92c9ec',
    base0E = '#969de9',
    base0F = '#bec3f4',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#f2f2f3',          bg = '#000000' })
  hi('TelescopeBorder',         { fg = '#616b71',             bg = '#000000' })
  hi('TelescopePromptNormal',   { fg = '#f2f2f3',          bg = '#000000' })
  hi('TelescopePromptBorder',   { fg = '#616b71',             bg = '#000000' })
  hi('TelescopePromptPrefix',   { fg = '#a2d1ef',             bg = '#000000' })
  hi('TelescopePromptCounter',  { fg = '#afb3b6',  bg = '#000000' })
  hi('TelescopePromptTitle',    { fg = '#000000',             bg = '#a2d1ef' })
  hi('TelescopePreviewTitle',   { fg = '#000000',             bg = '#a8aee9' })
  hi('TelescopeResultsTitle',   { fg = '#000000',             bg = '#cc8166' })
  hi('TelescopeSelection',      { fg = '#f2f2f3',          bg = '#091d28' })
  hi('TelescopeSelectionCaret', { fg = '#a2d1ef',             bg = '#091d28' })
  hi('TelescopeMatching',       { fg = '#a2d1ef',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#f2f2f3',          bg = '#000000' })
  hi('MiniPickBorder',         { fg = '#616b71',             bg = '#000000' })
  hi('MiniPickPrompt',   { fg = '#f2f2f3',          bg = '#000000' })
  hi('MiniPickPromptPrefix',   { fg = '#a2d1ef',             bg = '#000000' })
  hi('MiniPickBorderText',    { fg = '#000000',             bg = '#a2d1ef' })
  hi('MiniPickMatchCurrent',      { fg = '#f2f2f3',          bg = '#091d28' })
  hi('MiniPickPromptCaret', { fg = '#a2d1ef',             bg = '#091d28' })
  hi('MiniPickMatchRanges',       { fg = '#a2d1ef',             bold = true })
end

-- Register a signal handler for SIGUSR1 (matugen updates).
-- The handler re-requires this module, which re-runs the code below, so the
-- previous handle is stopped first; otherwise handlers double on every signal.
if _G.__matugen_signal then
  _G.__matugen_signal:stop()
  _G.__matugen_signal:close()
end

local signal = vim.uv.new_signal()
_G.__matugen_signal = signal
signal:start(
  'sigusr1',
  vim.schedule_wrap(function()
    package.loaded['matugen'] = nil
    require('matugen').setup()
  end)
)

return M
