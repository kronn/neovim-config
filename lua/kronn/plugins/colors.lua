return {
	{ -- onedark
		"navarasu/onedark.nvim", -- OneDark Theme (actually 5 dark and 1 light...)
		lazy = false,
		opts = {
			style = "warmer",
			toggle_style_key = "<Leader>ts", -- keybind to toggle theme style. Leave it nil to disable it, or set it to a string, for example "<leader>ts"
			toggle_style_list = { "light", "warmer", "darker" }, -- List of styles to toggle between
		},
	},

	{ -- catppuccin
		"catppuccin/nvim",
		name = "catppuccin",
		priority = 1000, -- Make sure to load this before all the other start plugins
		lazy = false,
		opts = {
			flavour = "auto",
			background = { -- :h background
				light = "latte",
				dark = "mocha", -- "frappe",
			},
			dim_inactive = {
				enabled = false, -- dims the background color of inactive window
				shade = "dark",
				percentage = 0.15, -- percentage of the shade to apply to the inactive window
			},

			transparent_background = true, -- disables setting the background color.
			float = {
				transparent = false, -- separate float from normal background
			},

			auto_integration = true,

			-- integrations = {
			-- 	cmd = true,
			-- 	fidget = true,
			-- 	mason = true,
			-- 	neotest = true,
			-- 	neotree = true,
			-- 	octo = true,
			-- 	telekasten = true,
			-- 	which_key = true,
			-- },
		},
		init = function()
			vim.cmd.colorscheme("catppuccin-frappe")
			-- vim.cmd.colorscheme("catppuccin-mocha")
		end,
	},
}
