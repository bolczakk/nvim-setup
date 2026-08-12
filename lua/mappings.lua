require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
map("n", "<leader>fm", function() require("conform").format() end, { desc = "Format buffer" })
map("i", "jk", "<ESC>", { desc = "Exit insert mode" })
map("n", "<A-j>", ":m .+1<CR>==", { desc = "Move line down" })
map("n", "<A-k>", ":m .-2<CR>==", { desc = "Move line up" })

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
