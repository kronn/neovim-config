return {
	-- See `:help gitsigns` to understand what the configuration keys do
	{ -- Adds git related signs to the gutter, as well as utilities for managing changes
		"lewis6991/gitsigns.nvim",
		opts = {
			signs = {
				add = { text = "+" },
				change = { text = "~" },
				delete = { text = "_" },
				topdelete = { text = "‾" },
				changedelete = { text = "~" },
			},
		},
	},

	{ -- Highlight todo, notes, etc in comments
		"folke/todo-comments.nvim",
		event = "VimEnter",
		dependencies = { "nvim-lua/plenary.nvim" },
		opts = { signs = true },
	},

	{ -- file tree
		"nvim-neo-tree/neo-tree.nvim",
		cmd = "Neotree",
		branch = "v3.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-tree/nvim-web-devicons", -- not strictly required, but recommended
			"MunifTanjim/nui.nvim",
			-- "3rd/image.nvim", -- Optional image support in preview window: See `# Preview Mode` for more information
		},
		opts = {
			filesystem = {
				hijack_netrw_behavior = "disabled",
				filtered_items = {
					hide_dotfiles = true,
					-- hide_gitignored = true,
					always_show = {
						"Wagonfile",
						"Gemfile.local",
						"Gemfile.local.lock",
						".github",
						"log",
						"doc",
						"config",
						"public",
						"tmp",
					},
					always_show_by_pattern = {
						".github/*",
						"log/*",
						"doc/*",
						"config/*",
						"public/*",
						"tmp/*",
					},
				},
			},
		},
	},

	{ -- statusline
		"nvim-lualine/lualine.nvim",
		lazy = false,
		priority = 900,
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = {
			sections = {
				lualine_b = { "diff", "diagnostics" },
			},
		},
	},
}
