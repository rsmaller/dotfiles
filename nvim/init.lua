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
vim.cmd("set splitright") 
vim.cmd("set splitbelow")
vim.cmd("set shelltemp")
vim.cmd("set shellslash")
vim.api.nvim_create_autocmd({"FocusGained", "BufEnter"}, {
    command = "if mode() != 'c' | checktime | endif",
    pattern = "*",
})

-- Fixes for Bash
vim.opt.shell = 'bash'
vim.opt.shellcmdflag = '-c'
vim.opt.shellquote = ''
vim.opt.shellxquote = ''
vim.opt.grepprg = 'rg --vimgrep'
vim.opt.grepformat = '%f:%l:%c:%m'

-- KEYMAP
vim.g.mapleader = " "
-- Normal mode keybinds
vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { desc = 'Go to definition' })
vim.keymap.set('n', '<leader>ds', vim.diagnostic.open_float, { desc = 'Show diagnostics' })
vim.keymap.set('n', '<leader>h', "<C-w>h", { desc = 'Move left window' })
vim.keymap.set('n', '<leader>j', "<C-w>j", { desc = 'Move down window' })
vim.keymap.set('n', '<leader>l', "<C-w>l", { desc = 'Move right window' })
vim.keymap.set('n', '<leader>k', "<C-w>k", { desc = 'Move up window' })
vim.keymap.set('n', '<leader>q', "<cmd>q<CR>", { desc = 'Close window' })
vim.keymap.set('n', '<leader>ws', "<cmd>split<CR>", { desc = 'Open window stacked vertically' })
vim.keymap.set('n', '<leader>wh', "<cmd>vsplit<CR>", { desc = 'Open window stacked horizontally' })
-- Terminal mode keybinds
vim.keymap.set('t', '<Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })
vim.g.neo_autorefresh = true

-- LAZY.NVIM
require("config.lazy").setup()
require("config.diag")

-- MASON
require("mason").setup()
require("mason-lspconfig").setup()

-- ZLS FORMATTING AND CONFIGURATION
vim.g.zig_fmt_parse_errors = 0 -- Prevent auto-formatting.
vim.g.zig_fmt_autosave = 0
vim.lsp.config("zls", { -- Workaround for semantic highlighting artifact.
    on_attach = function(client, bufnr)
        vim.defer_fn(function() vim.lsp.semantic_tokens.force_refresh(bufnr) end, 50)
    end
})
-- VSCODE THEME CONFIGURATION
-- vim.o.background = 'dark'
-- local c = require('vscode.colors').get_colors()
-- require('vscode').setup({
--     -- Alternatively set style in setup
--     -- style = 'light'
--     transparent = true,
--     italic_comments = true,
--     italic_inlayhints = true,
--     underline_links = true,
--     disable_nvimtree_bg = true,
--     terminal_colors = true,
--     color_overrides = {
--         vscLineNumber = '#FFFFFF',
--     },
--     group_overrides = {
--         Cursor = { fg=c.vscDarkBlue, bg=c.vscLightGreen, bold=true },
--     }
-- })
-- require('vscode').load()
--
-- -- load the theme without affecting devicon colors.
-- vim.cmd.colorscheme "vscode"

vim.cmd.colorscheme "tokyonight-storm"

-- TELESCOPE CONFIGURATION
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })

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


-- NEOTREE CONFIGURATION
require('neo-tree').setup({
    default_component_configs = {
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
            hide_hidden = false,
        },
    },
}) 

-- GITSIGNS
require("gitsigns").setup({
    signcolumn = true,
})

-- WINDOW AUTOCONFIG
vim.api.nvim_create_autocmd("VimEnter", {
    callback = function()
	    --Setup sizing on neotree window
	    vim.cmd("Neotree toggle")
        vim.api.nvim_set_hl(0, "NeoTreeIndentMarker", {
            link = "Normal",
        })
	    vim.cmd("vertical resize 40")
	    vim.cmd("wincmd l") -- move back to main code window.

	    -- Setup terminal on bottom window
	    vim.cmd("split")
	    vim.cmd("term")
	    vim.cmd("resize 20")
	    vim.cmd("wincmd k")
        vim.cmd("set number") -- Set the number AFTER split so that the top window is the only one with line numbers.
        vim.opt.signcolumn = "yes:1"
    end
})


