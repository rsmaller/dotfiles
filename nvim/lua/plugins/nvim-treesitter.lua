local globals = require("config.globals")
return {
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
  build = ':TSUpdate',
  config = function(_, opts)
    require('nvim-treesitter').setup({
      -- Directory to install parsers and queries to (prepended to `runtimepath` to have priority)
      install_dir = vim.fn.stdpath('data') .. '/site',
    })
    require('nvim-treesitter').install(globals.supported_langs)
    vim.api.nvim_create_autocmd('FileType', {
        pattern = globals.supported_langs,
        callback = function()
            vim.treesitter.start()
        end
    })
  end
} 
