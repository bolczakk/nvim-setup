require("nvchad.configs.lspconfig").defaults()

local servers = { "clangd", "ts_ls", "html", "cssls" }
vim.lsp.enable(servers)

vim.lsp.config("clangd", {
  cmd = { "clangd", "--background-index", "--clang-tidy", "--header-insertion=iwyu" },
})

-- read :h vim.lsp.config for changing options of lsp servers 
