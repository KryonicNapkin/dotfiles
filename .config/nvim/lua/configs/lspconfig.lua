require("nvchad.configs.lspconfig").defaults()

vim.lsp.enable({
    "html",
    "cssls",
    "clangd"
})

-- read :h vim.lsp.config for changing options of lsp servers 
