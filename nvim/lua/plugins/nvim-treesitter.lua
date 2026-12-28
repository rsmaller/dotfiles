return {
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
  build = ':TSUpdate',
  config = function(_, opts)
    supported_langs = { 'zig', 'python', 'c', 'java', 'rust', 'javascript' }
    require('nvim-treesitter').setup({
      -- Directory to install parsers and queries to (prepended to `runtimepath` to have priority)
      install_dir = vim.fn.stdpath('data') .. '/site',
      highlight = {enable = true,},
    })

    require('nvim-treesitter').install(supported_langs)
  end
} 
