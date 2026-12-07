-- clean netrw
vim.g.netrw_browse_split = 0
vim.g.netrw_banner = 0
vim.g.netrw_winsize = 25

-- enable line numbers
vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4

-- split below for help pages
vim.opt.splitbelow = true
vim.opt.splitright = true

-- smart searching
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- use system clipboard
vim.opt.clipboard:append("unnamedplus")

vim.opt.guicursor = ""

-- scrolloff line
vim.opt.scrolloff=10

-- enable sign column
vim.opt.signcolumn = "yes"

-- minimal status bar
vim.opt.cmdheight = 0

-- highlight on yank
vim.api.nvim_create_autocmd("TextYankPost", {
    desc = "Highlight when yanking ( copying ) text ",
    callback = function ()
        vim.hl.on_yank()
    end,
})

