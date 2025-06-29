return {
  "folke/tokyonight.nvim",
  opts = {
    transparent = true,

    -- set to tokyonight-night
    style = "night",
    styles = {
      sidebars = "transparent",
      floats = "transparent",
      keywords = { italic = false },
    },
  },
}

-- return {
--   "gbprod/nord.nvim",
--
--   config = function()
--     -- require("nord").setup({
--     --   transparent = true,
--     -- })
--     vim.cmd.colorscheme("nord")
--   end,
-- }

-- return {
--   -- add catppuccin
--   { "catppuccin/nvim" },
--
--   -- Configure LazyVim to load gruvbox
--   {
--     "LazyVim/LazyVim",
--     opts = {
--       colorscheme = "catppuccin-macchiato",
--     },
--   },
-- }

-- lua/plugins/rose-pine.lua
-- return {
--   "rose-pine/neovim",
--   name = "rose-pine",
--   config = function()
--     require("rose-pine").setup({
--       styles = {
--         italic = false,
--         transparency = true,
--       },
--       highlight_groups = {
--         Comment = { italic = true },
--         -- StatusLine = { fg = "love", bg = "love", blend = 15 },
--         -- VertSplit = { fg = "muted", bg = "muted" },
--         -- Visual = { fg = "base", bg = "text", inherit = false },
--       },
--     })
--     vim.cmd("colorscheme rose-pine")
--   end,
-- }
