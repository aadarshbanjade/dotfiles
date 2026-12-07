vim.g.mapleader = " "

vim.keymap.set("n", "<Esc>", ":nohl<CR>", { desc = "Clear highlight", silent = true })
vim.keymap.set("n", "<leader>e", "<cmd>Ex<cr>", { desc = "Open netrw" })
