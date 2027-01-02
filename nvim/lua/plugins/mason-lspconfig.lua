local globals = require("config.globals")
return {
    "mason-org/mason-lspconfig.nvim",
    opts = {
        automatic_enabled = true,
        ensure_installed = globals.supported_lsps
    },
    dependencies = {
        { "mason-org/mason.nvim", opts = {} },
        "neovim/nvim-lspconfig",
    },
    lazy = false,
}
