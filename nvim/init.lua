local vim = vim

vim.cmd('syntax on')
vim.cmd('filetype plugin indent on')
vim.cmd('set encoding=utf-8')
vim.cmd('set autoindent')
vim.cmd('set smartindent')
vim.cmd('set expandtab')
vim.cmd('set tabstop=4')
vim.cmd('set shiftwidth=4')
vim.cmd('set softtabstop=4')
vim.cmd("set autoread")
vim.cmd("set nowrap")
vim.api.nvim_create_autocmd({"FocusGained", "BufEnter"}, {
    command = "if mode() != 'c' | checktime | endif",
    pattern = "*",
})

-- BLINK CONFIGURATION
vim.pack.add({ 'https://github.com/saghen/blink.lib', 'https://github.com/saghen/blink.cmp' })
local cmp = require('blink.cmp')
cmp.build():pwait()
cmp.setup({
    keymap = {
        preset = 'default',
        ['<Tab>'] = { 'select_and_accept', 'fallback' },
        ['<S-Tab>'] = { 'select_prev', 'fallback' },
    },
})

-- NVIM-SURROUND CONFIGURATION
-- NOTE: This requires Neovim version 0.12 and greater!
vim.pack.add({ {
    src = "https://github.com/kylechui/nvim-surround",
    version = vim.version.range("4.x"), -- Use for stability; omit to use `main` branch for the latest features
} })
-- Optional: See `:h nvim-surround.configuration` and `:h nvim-surround.setup` for details
require("nvim-surround").setup({
    -- Put your configuration here
})

-- KEYBINDS FOR FIXING UNESCAPABLE TERMINAL
vim.g.neo_autorefresh = true
vim.keymap.set('t', '<Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- RUST FORMATTING AND CONFIGURATION
vim.lsp.config['rust-analyzer'] = {
	cmd = { 'rust-analyzer' },
	filetypes = { 'rust' },
}
vim.lsp.enable('rust-analyzer')


-- C FORMATTING AND CONFIGURATION
vim.lsp.config['clangd'] = {
    cmd = { 'clangd' },
    filetypes = { 'c', 'cpp' },
    root_markers = {
        'Makefile',
        'makefile'
    }
}
vim.lsp.enable('clangd')

-- PYTHON FORMATTING AND CONFIGURATION
vim.lsp.config['ruff'] = {
    cmd = { '/home/ryan/.local/bin/ruff', 'server' },
    filetypes = { 'python' },
    root_markers = {
        'pyproject.toml',
        '__init__.py',
        '.git',
    }
}
vim.lsp.enable('ruff')

-- ZLS FORMATTING AND CONFIGURATION
-- don't show parse errors in a separate window
vim.g.zig_fmt_parse_errors = 0
-- disable format-on-save from `ziglang/zig.vim`
vim.g.zig_fmt_autosave = 0
-- enable  format-on-save from vim.lsp + ZLS

vim.lsp.config['zls'] = {
  -- Set to 'zls' if `zls` is in your PATH
  cmd = { 'zls' },
  filetypes = { 'zig' },
  root_markers = { 'build.zig' },
  -- There are two ways to set config options:
  --   - edit your `zls.json` that applies to any editor that uses ZLS
  --   - set in-editor config options with the `settings` field below.
  --
  -- Further information on how to configure ZLS:
  -- https://zigtools.org/zls/configure/
  settings = {
    zls = {
      -- Whether to enable build-on-save diagnostics
      --
      -- Further information about build-on save:
      -- https://zigtools.org/zls/guides/build-on-save/
      -- enable_build_on_save = true,

      -- omit the following line if `zig` is in your PATH
      -- zig_exe_path = 'zls'
    }
  },
}
vim.lsp.enable('zls')


-- JDTLS CONFIGURATION
vim.pack.add({
  {
    src = 'https://github.com/JavaHello/spring-boot.nvim',
    version = '218c0c26c14d99feca778e4d13f5ec3e8b1b60f0',
  },
  'https://github.com/MunifTanjim/nui.nvim',
  'https://github.com/mfussenegger/nvim-dap',

  'https://github.com/nvim-java/nvim-java',
})
require('java').setup({
    jdtls = {
        java = {
          errors = {
          incompleteClasspath = "ignore",
            },
        },
    },
})
vim.lsp.enable('jdtls')

-- NVIM-TREESITTER CONFIGURATION
vim.pack.add({
  {
    src = 'https://github.com/nvim-treesitter/nvim-treesitter',
  },
})
require('nvim-treesitter').setup {
  -- Directory to install parsers and queries to (prepended to `runtimepath` to have priority)
  install_dir = vim.fn.stdpath('data') .. '/site',
  highlight = {enable = true,},
}

require('nvim-treesitter').install { 'zig', 'python', 'c', 'java', 'rust', 'javascript' }

-- VSCODE THEME CONFIGURATION
-- For dark theme (neovim's default)
vim.o.background = 'dark'
vim.pack.add({
  {
    src = 'https://github.com/Mofiqul/vscode.nvim',
  },
})
local c = require('vscode.colors').get_colors()
require('vscode').setup({
    -- Alternatively set style in setup
    -- style = 'light'

    -- Enable transparent background
    transparent = true,

    -- Enable italic comment
    italic_comments = true,

    -- Enable italic inlay type hints
    italic_inlayhints = true,

    -- Underline `@markup.link.*` variants
    underline_links = true,

    -- Disable nvim-tree background color
    disable_nvimtree_bg = true,

    -- Apply theme colors to terminal
    terminal_colors = true,

    -- Override colors (see ./lua/vscode/colors.lua)
    color_overrides = {
        vscLineNumber = '#FFFFFF',
    },

    -- Override highlight groups (see ./lua/vscode/theme.lua)
    group_overrides = {
        -- this supports the same val table as vim.api.nvim_set_hl
        -- use colors from this colorscheme by requiring vscode.colors!
        Cursor = { fg=c.vscDarkBlue, bg=c.vscLightGreen, bold=true },
    }
})
require('vscode').load()

-- load the theme without affecting devicon colors.
vim.cmd.colorscheme "vscode"

-- TELESCOPE CONFIGURATION
vim.pack.add({
  {
    src = 'https://github.com/nvim-telescope/telescope.nvim',
  },
  'https://github.com/nvim-lua/plenary.nvim',
})
local builtin = require('telescope.builtin')

require('telescope').setup{
  defaults = {
    -- Default configuration for telescope goes here:
    -- config_key = value,
    mappings = {
      i = {
        -- map actions.which_key to <C-h> (default: <C-/>)
        -- actions.which_key shows the mappings for your picker,
        -- e.g. git_{create, delete, ...}_branch for the git_branches picker
        ["<C-h>"] = "which_key"
      }
    }
  },
  pickers = {
    -- Default configuration for builtin pickers goes here:
    -- picker_name = {
    --   picker_config_key = value,
    --   ...
    -- }
    -- Now the picker_config_key will be applied every time you call this
    -- builtin picker
  },
  extensions = {
    -- Your extension configuration goes here:
    -- extension_name = {
    --   extension_config_key = value,
    -- }
    -- please take a look at the readme of the extension you want to configure
  }
}

vim.g.mapleader = " " 
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { desc = 'Go to definition' })
vim.keymap.set('n', '<leader>ds', vim.diagnostic.open_float, { desc = 'Show diagnostics' })

-- NEOTREE CONFIGURATION
vim.pack.add({
  {
    src = 'https://github.com/nvim-neo-tree/neo-tree.nvim',
  },
  'https://github.com/MunifTanjim/nui.nvim',
  'https://github.com/nvim-lua/plenary.nvim',
})
require('neo-tree').setup({
    default_component_configs = {
        icon = {
            folder_closed = "",
            folder_open = "",
            folder_empty = "",
        },
        git_status = {
            symbols = {
                added = "+",
                modified = "M",
                deleted = "-",
                renamed = "R",
                untracked = "U",
                ignored = "I",
                unstaged = "_",
                staged = "=",
                conflict = "?",
            },
        },
    },
    filesystem = {
        filtered_items = {
            hide_dotfiles = false,
            hide_gitignored = false,
        },
    },
}) 

-- GITSIGNS
vim.pack.add({
    "https://github.com/lewis6991/gitsigns.nvim",
})
require("gitsigns").setup()

-- WINDOW AUTOCONFIG
vim.api.nvim_create_autocmd("VimEnter", {
    callback = function()
	    --Setup sizing on neotree window
	    vim.cmd("Neotree toggle")
	    vim.cmd("vertical resize 40")
	    vim.cmd("wincmd l") -- move back to main code window.

	    -- Setup terminal on bottom window
	    vim.cmd("split")
        vim.cmd("set number") -- Set the number AFTER split so that the top window is the only one with line numbers.
	    vim.cmd("wincmd j")
	    vim.cmd("term")
	    vim.cmd("resize 20")
	    vim.cmd("wincmd k")
    end
})

-- I wasn't actually using treesitter. Oops!
vim.api.nvim_create_autocmd('FileType', {
    callback = function(file_args)
        pcall(vim.treesitter.start, file_args.buf)
    end
})
