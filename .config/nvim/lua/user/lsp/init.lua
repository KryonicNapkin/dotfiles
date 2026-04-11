local status_ok, _ = pcall(require, "lspconfig")
if not status_ok then
   return
end

local capabilities = require('cmp_nvim_lsp').default_capabilities()
vim.lsp.config("arduino_language_server", {
    capabilities = capabilities,
    cmd = {
        "arduino-language-server",
        "-cli-config",
        "$HOME/.arduino15/arduino-cli.yaml",
        "-fqbn",
        "arduino:avr:mega"
    }
})
vim.lsp.enable({"arduino_language_server"})
require "user.lsp.mason"
require("user.lsp.handlers").setup()
