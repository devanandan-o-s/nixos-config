 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#000000',
    base01 = '#191203',
    base02 = '#261c07',
    base03 = '#716c61',
    base04 = '#b6b4af',
    base05 = '#f3f2f2',
    base06 = '#f3f2f2',
    base07 = '#f3f2f2',
    base08 = '#fd4663',
    base09 = '#79f43e',
    base0A = '#d4f43e',
    base0B = '#f6c256',
    base0C = '#abf886',
    base0D = '#f9d386',
    base0E = '#e4f886',
    base0F = '#effbb7',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#f3f2f2',          bg = '#000000' })
  hi('TelescopeBorder',         { fg = '#716c61',             bg = '#000000' })
  hi('TelescopePromptNormal',   { fg = '#f3f2f2',          bg = '#000000' })
  hi('TelescopePromptBorder',   { fg = '#716c61',             bg = '#000000' })
  hi('TelescopePromptPrefix',   { fg = '#f6c256',             bg = '#000000' })
  hi('TelescopePromptCounter',  { fg = '#b6b4af',  bg = '#000000' })
  hi('TelescopePromptTitle',    { fg = '#000000',             bg = '#f6c256' })
  hi('TelescopePreviewTitle',   { fg = '#000000',             bg = '#d4f43e' })
  hi('TelescopeResultsTitle',   { fg = '#000000',             bg = '#79f43e' })
  hi('TelescopeSelection',      { fg = '#f3f2f2',          bg = '#261c07' })
  hi('TelescopeSelectionCaret', { fg = '#f6c256',             bg = '#261c07' })
  hi('TelescopeMatching',       { fg = '#f6c256',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#f3f2f2',          bg = '#000000' })
  hi('MiniPickBorder',         { fg = '#716c61',             bg = '#000000' })
  hi('MiniPickPrompt',   { fg = '#f3f2f2',          bg = '#000000' })
  hi('MiniPickPromptPrefix',   { fg = '#f6c256',             bg = '#000000' })
  hi('MiniPickBorderText',    { fg = '#000000',             bg = '#f6c256' })
  hi('MiniPickMatchCurrent',      { fg = '#f3f2f2',          bg = '#261c07' })
  hi('MiniPickPromptCaret', { fg = '#f6c256',             bg = '#261c07' })
  hi('MiniPickMatchRanges',       { fg = '#f6c256',             bold = true })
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
