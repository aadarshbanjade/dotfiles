-- return {
--   "folke/tokyonight.nvim",
--   opts = {
--     transparent = false,
--
--     -- set to tokyonight-night
--     -- style = "moon",
--     styles = {
--       -- sidebars = "transparent",
--       -- floats = "transparent",
--       keywords = { italic = false },
--     },
--   },
-- }

-- return {
--   "shaunsingh/nord.nvim",
--   opts = {
--     theme = "nord",
--   },
-- }

-- return {
--   {
--     "catppuccin/nvim",
--     name = "catppuccin",
--     priority = 1000,
--     config = function()
--       require("catppuccin").setup({
--         flavour = "macchiato", -- Make sure this matches the colorscheme below
--         transparent_background = false,
--       })
--
--       -- Set the actual colorscheme (must match the flavour)
--       vim.cmd.colorscheme("catppuccin-macchiato")
--
--       -- Defer highlight changes slightly to ensure colorscheme + plugins have loaded
--       vim.defer_fn(function()
--         -- Transparent LSP highlights
--         for _, group in ipairs({ "LspReferenceText", "LspReferenceRead", "LspReferenceWrite" }) do
--           vim.api.nvim_set_hl(0, group, { bg = "none", underline = false, bold = false })
--         end
--
--         -- Transparent completion/suggestion popup
--         vim.api.nvim_set_hl(0, "Pmenu", { bg = "none" })
--         -- vim.api.nvim_set_hl(0, "PmenuSel", { bg = "none" }) -- soft highlight with pink-cream text
--         vim.api.nvim_set_hl(0, "PmenuThumb", { bg = "none" })
--         vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
--       end, 100)
--     end,
--   },
--
--   {
--     "LazyVim/LazyVim",
--     opts = {
--       colorscheme = "catppuccin-macchiato", -- must match above
--     },
--   },
-- }

-- lua/plugins/rose-pine.lua
return {
  "rose-pine/neovim",
  name = "rose-pine",
  config = function()
    require("rose-pine").setup({
      styles = {
        italic = false,
        transparency = true,
      },
      highlight_groups = {
        Comment = { italic = true },
        -- StatusLine = { fg = "love", bg = "love", blend = 15 },
        -- VertSplit = { fg = "muted", bg = "muted" },
        -- Visual = { fg = "base", bg = "text", inherit = false },
      },
    })
    vim.cmd("colorscheme rose-pine")
  end,
}
