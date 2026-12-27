-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Basic options
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.termguicolors = true

require("lazy").setup({
  -- 1. Floating "Cmdline" UI (matches the screenshot)
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    dependencies = { "MunifTanjim/nui.nvim" },
    opts = {
      cmdline = {
        enabled = true,
        view = "cmdline_popup",
      },
      messages = { enabled = false },
      popupmenu = { enabled = false },
      notify = { enabled = false },
      lsp = {
        progress = { enabled = false },
        hover = { enabled = false },
        signature = { enabled = false },
      },
    },
  },

  -- 2. Multicursor
  {
    "jake-stewart/multicursor.nvim",
    branch = "1.0",
    config = function()
      local mc = require("multicursor-nvim")
      mc.setup()

      local map = vim.keymap.set
      map({ "n", "x" }, "<C-n>", function() mc.matchAddCursor(1) end, { desc = "Add cursor on next match" })
      map({ "n", "x" }, "<C-s>", function() mc.matchSkipCursor(1) end, { desc = "Skip next match" })
      map({ "n", "x" }, "<C-up>", function() mc.lineAddCursor(-1) end, { desc = "Add cursor above" })
      map({ "n", "x" }, "<C-down>", function() mc.lineAddCursor(1) end, { desc = "Add cursor below" })

      mc.addKeymapLayer(function(layerSet)
        layerSet({ "n", "x" }, "<left>", mc.prevCursor)
        layerSet({ "n", "x" }, "<right>", mc.nextCursor)
        layerSet({ "n", "x" }, "<leader>x", mc.deleteCursor)
        layerSet("n", "<esc>", function()
          if not mc.cursorsEnabled() then
            mc.enableCursors()
          else
            mc.clearCursors()
          end
        end)
      end)
    end,
  },
})

-- Match the orange border look on the cmdline popup
vim.api.nvim_set_hl(0, "NoiceCmdlinePopupBorder", { fg = "#e06c3b" })
vim.api.nvim_set_hl(0, "NoiceCmdlineIcon", { fg = "#e06c3b" })
vim.api.nvim_set_hl(0, "NoiceCmdlinePopupTitle", { fg = "#e06c3b" })

-- Let terminal/GUI transparency show through
vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })

-- If using Neovide, set transparency directly to 0.9
if vim.g.neovide then
  vim.g.neovide_opacity = 0.9
end