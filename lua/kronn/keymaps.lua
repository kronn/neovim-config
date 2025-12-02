-- Set highlight on search, but clear on pressing <Esc> in normal mode
vim.opt.hlsearch = true
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")
vim.keymap.set("n", "<leader>n", "<cmd>nohlsearch<CR>")

-- Diagnostic keymaps
vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show diagnostic [E]rror messages" })
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostic [Q]uickfix list" })

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.
--
-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- Use arrow-keys for visual movement
vim.keymap.set("n", "<up>", "gk")
vim.keymap.set("n", "<down>", "gj")

-- Use Ctrl-Arrow for Quickfix-Movement
vim.keymap.set("n", "<C-Right>", "<Cmd>cn<CR>")
vim.keymap.set("n", "<C-Left>", "<Cmd>cp<CR>")

-- Keybinds to make split navigation easier.
--  Use CTRL+<hjkl> to switch between windows
vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })

-- Neotree
vim.keymap.set(
	"n",
	"-",
	"<Cmd>Neotree toggle current reveal_force_cwd<CR>",
	{ desc = "Open filebrowser vinegar-style" }
)
vim.keymap.set("n", "<leader>d", "<Cmd>Neotree toggle<CR>", { desc = "Open filebrowser pane" })

-- -- vim-test
-- vim.keymap.set("n", "<Leader>tt", "<Cmd>TestNearest<CR>", { desc = "Run the nearest test" })
-- vim.keymap.set("n", "<Leader>tf", "<Cmd>TestFile<CR>", { desc = "Run the current testfile" })
-- vim.keymap.set("n", "<Leader>ta", "<Cmd>TestSuite<CR>", { desc = "Run the whole testsuite" })
-- vim.keymap.set("n", "<Leader>tl", "<Cmd>TestLast<CR>", { desc = "Rerun the last test-command" })
-- vim.keymap.set("n", "<Leader>tg", "<Cmd>TestVisit<CR>", { desc = "Go to the last run test" })
--
-- blame.nvim
vim.keymap.set("n", "<Leader>gb", "<Cmd>BlameToggle window<CR>", { desc = "Toogle [G]it-[B]lame for the file" })
vim.keymap.set(
	"n",
	"<Leader>vb",
	"<Cmd>BlameToggle virtual<CR>",
	{ desc = "Toogle [V]irtual git-[B]lame for the file" }
)

-- lazy.nvim
vim.keymap.set("n", "<Leader>lu", "<Cmd>Lazy update show=false<CR>", { desc = "[L]azy [U]pdates" })

-- yaml.nvim
vim.keymap.set("n", "<Leader>sy", "<Cmd>YAMLTelescope<CR>", { desc = "[S]earch in [Y]AML for keys or values" })

-- telekasten / zettelkasten
-- Launch panel if nothing is typed after <leader>z
vim.keymap.set("n", "<leader>z", "<cmd>Telekasten panel<CR>")

-- Most used functions
vim.keymap.set("n", "<leader>zf", "<cmd>Telekasten find_notes<CR>")
vim.keymap.set("n", "<leader>zg", "<cmd>Telekasten search_notes<CR>")
vim.keymap.set("n", "<leader>zd", "<cmd>Telekasten goto_today<CR>")
vim.keymap.set("n", "<leader>zz", "<cmd>Telekasten follow_link<CR>")
vim.keymap.set("n", "<leader>zn", "<cmd>Telekasten new_note<CR>")
vim.keymap.set("n", "<leader>zc", "<cmd>Telekasten show_calendar<CR>")
vim.keymap.set("n", "<leader>zb", "<cmd>Telekasten show_backlinks<CR>")
vim.keymap.set("n", "<leader>zI", "<cmd>Telekasten insert_img_link<CR>")

-- Call insert link automatically when we start typing a link
-- vim.keymap.set("i", "[[", "<cmd>Telekasten insert_link<CR>")
