-- Session Management
vim.opt.sessionoptions = "blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions"

-- Appearance
vim.opt.termguicolors = true -- 24-bit colors
vim.opt.background = "dark"
vim.opt.signcolumn = "yes"
vim.opt.showmode = false
vim.diagnostic.config {
  float = { border = "rounded" }, -- add border to diagnostic popups
}

-- Mouse
vim.opt.mouse = "a"
vim.opt.encoding = "utf-8"
-- vim.opt.fileencoding = "utf-8"

-- Line
vim.opt.relativenumber = false
vim.opt.number = true
vim.opt.wrap = false

-- Tabs & Indentation
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2    -- Number of spaces when using commands like >>, <<, or auto-indentation.
vim.opt.expandtab = true  -- Replace tab with spaces
vim.opt.autoindent = true -- Save indent on new line
vim.bo.softtabstop = 2
vim.opt.smartindent = true

-- Cursor
vim.opt.cursorline = true -- Highlight line under cursor

-- File
vim.opt.swapfile = false -- Disable .swp files
vim.opt.fileformat = "unix"

-- Scrolling
vim.opt.scrolloff = 7 -- Number of lines left visible above/below the cursor when scrolling

-- Clipboard
vim.opt.clipboard = 'unnamedplus'

-- Search Settings
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Backspace
vim.opt.backspace = "indent,eol,start"

-- Split Windows
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Consider - as part of keyword
vim.opt.iskeyword:append("-")

-- Folding
vim.opt.foldlevel = 20
vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "nvim_treesitter#foldexpr()" -- Utilize Treesitter folds
