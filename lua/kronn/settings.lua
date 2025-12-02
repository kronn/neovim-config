-- [[ Setting options ]]

-- Make line numbers default
vim.opt.number = true
vim.opt.relativenumber = true

-- Enable mouse mode, can be useful for resizing splits for example!
vim.opt.mouse = "a"

-- Don't show the mode, since it's already in the status line
vim.opt.showmode = false

-- Sync clipboard between OS and Neovim.
--  Remove this option if you want your OS clipboard to remain independent.
--  See `:help 'clipboard'`
vim.opt.clipboard = "unnamedplus"

-- wrap words on word-boundaries
vim.opt.linebreak = true

-- Save undo history
vim.opt.undofile = true

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.showmatch = true

-- Keep signcolumn on by default
vim.opt.signcolumn = "yes"

-- Draw a Border with rounded corners arounde floating windows
vim.opt.winborder = "rounded"

-- Decrease update time
vim.opt.updatetime = 250

-- Decrease mapped sequence wait time
-- Displays which-key popup sooner
vim.opt.timeoutlen = 300

-- Configure how new splits should be opened
vim.opt.splitright = true
vim.opt.splitbelow = true

-- display certain whitespace characters in the editor.
vim.opt.list = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- Preview substitutions live, as you type!
-- NOTE: I had "nosplit" before
vim.opt.inccommand = "split"

-- Show which line your cursor is on
vim.opt.cursorline = true

-- Minimal number of screen lines to keep above and below the cursor.
vim.opt.scrolloff = 10

-- make things visually helpful and (maybe) appealing
vim.wo.colorcolumn = "100"

-- Display the most current version of a file if it changed outside
vim.o.autoread = true

-- enable treesitter-codefolding
vim.o.foldmethod = "expr"
vim.o.foldexpr = "nvim_treesitter#foldexpr()"
vim.o.foldenable = true
vim.o.foldlevelstart = 1

-- have consitent spacing
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
--
-- configure providers
vim.g.loaded_perl_provider = 0 -- disable
vim.g.python3_host_prog = vim.fn.expand("~/.asdf/shims/python3") -- set correct interpreter
vim.g.loaded_node_provider = 0 -- disable until I get a notice that I need it
