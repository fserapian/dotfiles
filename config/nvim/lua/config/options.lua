local opt = vim.opt

-- General
opt.history = 1000
opt.hidden = true
opt.undofile = true
opt.clipboard = "unnamedplus"
opt.mouse = "a"
opt.updatetime = 250
opt.timeoutlen = 500

-- Appearance
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.ruler = true
opt.showcmd = true
opt.termguicolors = true
opt.background = "dark"
opt.signcolumn = "yes"

-- Indentation
opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.smarttab = true
opt.autoindent = true
opt.smartindent = true

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true

-- Scrolling
opt.scrolloff = 5
opt.sidescrolloff = 8
opt.wrap = false
opt.linebreak = true

-- Windows
opt.splitright = true
opt.splitbelow = true

-- File navigation
opt.path:append("**")
opt.wildmenu = true
opt.wildignore:append("**/node_modules/**")
