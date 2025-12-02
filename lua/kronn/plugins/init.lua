return {
	{ -- star plugins which I use
		"jsongerber/thanks.nvim",
		opts = {
			plugin_manager = "lazy",
		},
	},

	{ -- snacks.nvim small extensions
		"folke/snacks.nvim",
		priority = 1000,
		lazy = false,
		opts = {
			bigfile = { enabled = true },
			-- notifier = { enabled = true },
			quickfile = { enabled = true },
			-- statuscolumn = { enabled = true },
			-- words = { enabled = true },
			-- toggle = { enabled = true },
		},
	},

	{ -- exchange two text-objects
		"tommcdo/vim-exchange",
	},

	{ -- dial.nvim: increase/decrease better
		"monaqa/dial.nvim",
		keys = {
			{
				"<C-a>",
				function()
					require("dial.map").manipulate("increment", "normal")
				end,
			},
			{
				"<C-x>",
				function()
					require("dial.map").manipulate("decrement", "normal")
				end,
			},
			{
				"g<C-a>",
				function()
					require("dial.map").manipulate("increment", "gnormal")
				end,
			},
			{
				"g<C-x>",
				function()
					require("dial.map").manipulate("decrement", "gnormal")
				end,
			},
			{
				"<C-a>",
				function()
					require("dial.map").manipulate("increment", "normal")
				end,
				mode = "v",
			},
			{
				"<C-x>",
				function()
					require("dial.map").manipulate("decrement", "normal")
				end,
				mode = "v",
			},
			{
				"g<C-a>",
				function()
					require("dial.map").manipulate("increment", "gnormal")
				end,
				mode = "v",
			},
			{
				"g<C-x>",
				function()
					require("dial.map").manipulate("decrement", "gnormal")
				end,
				mode = "v",
			},
		},
	},

	{ -- baleia: colorize Ansi-Esc-Sequences
		"m00qek/baleia.nvim",
		tag = "v1.4.0",
		lazy = true,
		cmd = { "BaleiaColorize", "BaleiaLogs" },
		config = function()
			vim.g.baleia = require("baleia").setup({ line_starts_at = 3 })

			vim.api.nvim_create_user_command("BaleiaColorize", function()
				---@diagnostic disable-next-line: param-type-mismatch
				vim.g.baleia.once(vim.api.nvim_get_current_buf())
			end, { bang = true })

			vim.api.nvim_create_user_command("BaleiaLogs", vim.g.baleia.logger.show, { bang = true })
		end,
	},

	{ -- colorizer: colorize Hex-Codes
		"norcalli/nvim-colorizer.lua",
		ft = { "css", "scss" },
		opts = {
			css = { mode = "background", rgb_fn = true },
			scss = { mode = "background", rgb_fn = true },
		},
	},

	{ -- Collection of various small independent plugins/modules
		"echasnovski/mini.nvim",
		config = function()
			-- Better Around/Inside textobjects
			--
			-- Examples:
			--  - va)  - [V]isually select [A]round [)]paren
			--  - yinq - [Y]ank [I]nside [N]ext [']quote
			--  - ci'  - [C]hange [I]nside [']quote
			require("mini.ai").setup({ n_lines = 500 })

			-- Add/delete/replace surroundings (brackets, quotes, etc.)
			--
			-- - saiw) - [S]urround [A]dd [I]nner [W]ord [)]Paren
			-- - sd'   - [S]urround [D]elete [']quotes
			-- - sr)'  - [S]urround [R]eplace [)] [']
			require("mini.surround").setup()

			-- highlight and remove trailing whitespace
			require("mini.trailspace").setup()

			require("mini.basics").setup({
				config = {
					basic = false,
					extra_ui = true,
				},
				mappings = {
					basic = false,
					option_toggle_prefix = [[yo]],
				},
			})
		end,
	},

	{ -- splitjoin
		"AndrewRadev/splitjoin.vim",

		init = function()
			vim.g.splitjoin_split_mapping = ""
			vim.g.splitjoin_join_mapping = ""

			vim.keymap.set("n", "sj", "<cmd>SplitjoinSplit<cr>")
			vim.keymap.set("n", "sk", "<cmd>SplitjoinJoin<cr>")
		end,
	},

	{ -- telekasten: zettelkasten / obsidian
		"nvim-telekasten/telekasten.nvim",
		dependencies = {
			"nvim-telescope/telescope.nvim",
			"nvim-telekasten/calendar-vim",
		},
		opts = {
			-- existing stuff
			home = vim.fn.expand("~/Obsidian/Things/"),
			dailies = vim.fn.expand("~/Obsidian/Things/daily/"),
			weeklies = vim.fn.expand("~/Obsidian/Things/weekly/"),
			templates = vim.fn.expand("~/Obsidian/Things/intern/Templates/"),

			-- new stuff
			template_new_daily = vim.fn.expand("~/Obsidian/Things/intern/Templates/Daily Note.md"),

			-- classic config stuff
			media_previewer = "viu-previewer",
			subdirs_in_links = false,
		},
		init = function()
			vim.g.calendar_no_mappings = 0
		end,
	},
}
