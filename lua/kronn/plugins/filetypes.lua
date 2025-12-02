return {
	-- {
	-- 	"nathom/filetype.nvim",
	-- 	init = function()
	-- 		require("filetype").setup({
	-- 			extensions = {
	-- 				yml = "yaml",
	-- 				yaml = "yaml",
	-- 			},
	-- 		})
	-- 	end,
	-- },

	{ -- yaml
		"cuducos/yaml.nvim",
		ft = { "yaml" }, -- optional
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
			"nvim-telescope/telescope.nvim", -- optional
		},
	},
	{ -- rails
		"tpope/vim-rails",
		pin = true, -- I disabled the filetype-altering to avoid confusing treesitter and lsp
		lazy = false, -- rails-vim is lazy on its own
	},
	{ "vim-ruby/vim-ruby", ft = "ruby" },
	{ "tpope/vim-rake", ft = "ruby" },
	{ "tpope/vim-bundler", ft = "ruby" },
	{ "vim-crystal/vim-crystal", ft = "crystal" },
	{ "cespare/vim-toml", ft = "toml" },
	-- { "chrisbra/csv.vim", ft = "csv" },
	{ "mechatroner/rainbow_csv", ft = "csv" },
	{ "fladson/vim-kitty", branch = "main", ft = { "conf", "kitty" } },

	-- Plug 'c-brenn/phoenix.vim'
	-- Plug 'ekalinin/Dockerfile.vim'
	-- Plug 'elzr/vim-json'
	-- Plug 'lifepillar/pgsql.vim'
	-- Plug 'rhysd/vim-gfm-syntax'
	-- Plug 'ArjenL/vim-advantage2'
	-- Plug 'vim-scripts/nginx.vim'

	{ -- markdown preview
		"iamcco/markdown-preview.nvim",
		cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
		ft = { "markdown" },
		build = function()
			vim.fn["mkdp#util#install"]()
		end,
	},
	-- { -- github markdown preview
	-- 	"wallpants/github-preview.nvim",
	-- 	cmd = { "GithubPreviewToggle" },
	-- 	keys = { "<leader>mpt" },
	-- 	opts = {
	-- 		-- config goes here
	-- 	},
	-- 	config = function(_, opts)
	-- 		local gpreview = require("github-preview")
	-- 		gpreview.setup(opts)
	--
	-- 		local fns = gpreview.fns
	-- 		vim.keymap.set("n", "<leader>mpt", fns.toggle)
	-- 		vim.keymap.set("n", "<leader>mps", fns.single_file_toggle)
	-- 		vim.keymap.set("n", "<leader>mpd", fns.details_tags_toggle)
	-- 	end,
	-- },
}
