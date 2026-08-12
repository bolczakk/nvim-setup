require "nvchad.options"

local o = vim.o

o.number = true
o.relativenumber = true
o.clipboard = "unnamedplus"
o.shiftwidth = 4
o.tabstop = 4
o.softtabstop = 4
o.expandtab = true
o.smartindent = true

o.updatetime = 250

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function()
    vim.diagnostic.config({
      virtual_text = false,
      signs = true,
      underline = true,
    })
  end,
})

vim.api.nvim_create_autocmd("CursorHold", {
  callback = function()
    local _, err = pcall(vim.diagnostic.open_float, nil, { focusable = false, scope = "cursor" })
  end,
})