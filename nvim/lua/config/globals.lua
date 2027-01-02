local M = {}
M.supported_langs = { 'python', 'c', 'java', 'rust', 'javascript' }
M.supported_lsps = { 'ruff', 'clangd', 'rust_analyzer', 'ts_ls', 'zls', 'lua_ls' }
return M
