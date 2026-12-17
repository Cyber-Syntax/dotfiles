-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua

-- LazyVim root dir detection
-- Each entry can be:
-- * the name of a detector function like `lsp` or `cwd`
-- * a pattern or array of patterns like `.git` or `lua`.
-- * a function with signature `function(buf) -> string|string[]`
vim.g.root_spec = { "lsp", { ".git", "lua" }, "cwd" }
-- vim.g.root_spec = { "cwd" }

--NOTE: to preserve birth/creation time on files
-- Workaround seems work but still not handle old files like 2023,
-- it's always make it 2026 in copy:
-- issue: https://github.com/neovim/neovim/issues/29671
vim.opt.backupcopy = "yes"

--NOTE: soft wrap for text in custom size like 80 not implemented to neovim yet
-- https://github.com/neovim/neovim/issues/4386
--TODO: enable soft wrap for markdown, text, .log files after this is implemented in neovim
--NOTE: below make hard wrap when writing
-- Set text width to 79 characters
-- vim.opt.textwidth = 79
-- enable line wrapping
vim.opt.wrap = true
-- enable line breaking at word boundaries
-- vim.opt.linebreak = true
-- -- enable break indent
-- vim.opt.breakindent = true

-- Default splitting will cause your main splits to jump when opening an edgebar.
-- To prevent this, set `splitkeep` to either `screen` or `topline`.
vim.opt.splitkeep = "screen"

-- most of the theme can't handle this, bug somewhere probably
-- vim.opt.background = "light"
-- vim.o.background = "light"
--Hide The order of your lazy.nvim warning
vim.g.lazyvim_check_order = false

-- python lsp setup
vim.g.lazyvim_python_lsp = "basedpyright"
vim.g.lazyvim_python_ruff = "ruff"

vim.opt.updatetime = 250

-- show errors in float
-- vim.cmd([[autocmd CursorHold,CursorHoldI * lua vim.diagnostic.open_float(nil, {focus=false})]])

--NOTE: make cursor more black and bold for better view
vim.opt.guicursor = "n-v-c:block,i-ci-ve:ver100-Cursor,r-cr:hor20"

--TESTING: not show noice insert/visual/normal mode notify
vim.opt.showmode = false

--TESTING:: moved from autocmd to here for more performant version instead of bufenter
-- Don't auto commenting new lines
vim.opt.formatoptions:remove({ "c", "r", "o" })

-- vim.lsp.inlay_hint(0, false)
-- Those already default
-- local opt = vim.opt
-- vim.opt.clipboard = vim.env.SSH_TTY and "" or "unnamedplus" -- Sync with system clipboard
