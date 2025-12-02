return {
	-- generic things
	"tpope/vim-sleuth", -- Detect tabstop and shiftwidth automatically
	"direnv/direnv.vim", -- load .envrc for subprocesses
	"tpope/vim-eunuch", -- basic Neckbeard-emulation: :SudoWrite, :W to write, :Unlink, ...

	-- keep things in balance
	{ "windwp/nvim-autopairs", event = "InsertEnter", config = true },
	"RRethy/nvim-treesitter-endwise",

	-- { -- run tests from vim
	-- 	"vim-test/vim-test",
	-- 	init = function()
	-- 		vim.g["test#strategy"] = "dispatch"
	-- 	end,
	-- 	dependencies = {
	-- 		"radenling/vim-dispatch-neovim",
	-- 		"tpope/vim-dispatch",
	-- 	},
	-- },

	{ -- run tests from neovim (more modern version than vim-test)
		"nvim-neotest/neotest",
		-- event = { "BufReadPre", "BufNewFile" },
		ft = { "ruby" },
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-treesitter/nvim-treesitter",
			"nvim-neotest/nvim-nio",
			"olimorris/neotest-rspec",
			"zidhuss/neotest-minitest",
			"antoinemadec/FixCursorHold.nvim",
		},
		config = function()
			---@diagnostic disable-next-line: missing-fields
			require("neotest").setup({
				adapters = {
					require("neotest-rspec")({
						rspec_cmd = "bin/rspec",
					}),
					require("neotest-minitest")({
						test_cmd = "ruby",
					}),
				},
				quickfix = {
					enabled = true,
					open = false,
				},
			})

			local neotest = require("neotest")
			local function map(mode, l, r, desc)
				vim.keymap.set(mode, l, r, { desc = desc })
			end

			-- we are mapping t as prefix
			map("n", "<Leader>tt", neotest.run.run, "Test Nearest")
			map("n", "<Leader>tf", function()
				neotest.run.run(vim.fn.expand("%"))
			end, "Test File")
			map("n", "<Leader>tO", neotest.output_panel.toggle, "Toggle Test Output Panel")
			map("n", "<Leader>to", function()
				neotest.output.open({ enter = true, auto_close = true })
			end, "Show Test Output")
			map("n", "<Leader>tp", neotest.summary.toggle, "Toggle Protocol / Test Summary")
			map("n", "<Leader>tl", neotest.run.run_last, "Test Last test again")
			map("n", "<Leader>ta", neotest.run.attach, "Attach to Test-Run")
			map("n", "<Leader>tA", function()
				neotest.run.run(vim.fn.getcwd())
			end, "Run ALL the specs")
		end,
	},

	{ -- showing git-blame
		"FabijanZulj/blame.nvim",
		config = function()
			require("blame").setup()
		end,
	},

	{ -- working with git-conflicts
		"akinsho/git-conflict.nvim",
		version = "*",
		opts = {
			default_mappings = {
				ours = "co",
				theirs = "ct",
				both = "cb",
				none = "c0",
				previous = "[x",
				next = "]x",
			},
		},
	},

	-- { -- documentation via devdocs.io
	-- 	"luckasRanarison/nvim-devdocs",
	-- 	cmd = { "DevdocsOpenFloat", "DevdocsOpenCurrentFloat" },
	-- 	lazy = true,
	-- 	dependencies = {
	-- 		"nvim-lua/plenary.nvim",
	-- 		"nvim-telescope/telescope.nvim",
	-- 		"nvim-treesitter/nvim-treesitter",
	-- 	},
	-- 	opts = {
	-- 		previewer_cmd = "glow",
	-- 		after_open = function(bufnr)
	-- 			vim.api.nvim_buf_set_keymap(bufnr, 'n', '<Esc>', ':close<CR>', {})
	-- 		end
	-- 	},
	-- 	init = function()
	-- 		require("nvim-devdocs").setup({
	-- 			after_open = function(bufnr)
	-- 				vim.api.nvim_buf_set_keymap(bufnr, "n", "<Esc>", ":close<CR>", {})
	-- 			end,
	-- 		})
	-- 	end,
	-- },

	{ -- integration with github
		"pwntester/octo.nvim",
		cmd = "Octo",
		requires = {
			"nvim-lua/plenary.nvim",
			"nvim-telescope/telescope.nvim",
			"nvim-tree/nvim-web-devicons",
		},
		opts = {
			suppress_missing_scope = {
				projects_v2 = true,
			},
		},
		config = true,
	},
	{ -- integration with github actions
		"topaxi/gh-actions.nvim",
		cmd = "GhActions",
		keys = {
			{ "<leader>gh", "<cmd>GhActions<cr>", desc = "Open Github Actions" },
		},
		dependencies = { "nvim-lua/plenary.nvim", "MunifTanjim/nui.nvim" },

		config = true,
		-- opts = {},
		-- config = function(_, opts)
		-- 	require("gh-actions").setup(opts)
		-- end,
	},
}
