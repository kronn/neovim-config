-- vim: ts=2 sts=2 sw=2 et fdm=marker fdl=0

-- Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = ","
vim.g.maplocalleader = ","

-- Set to true if you have a Nerd Font installed
vim.g.have_nerd_font = true

-- put most config elsewhere
require("kronn.settings")
require("kronn.keymaps")
require("kronn.autocmds")

-- Bootstrap lazy.nvim plugin manager
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
---@diagnostic disable-next-line: undefined-field
if not vim.loop.fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
end
vim.opt.rtp:prepend(lazypath)

-- [[ Configure and install plugins ]] ~/.config/nvim-kickstart/lua/kronn/plugins/
require("lazy").setup("kronn.plugins", {
	change_detection = {
		notify = false,
	},
	checker = {
		enabled = true,
		check_pinned = true,
		notify = false,
	},
	rocks = {
		enabled = false,
	},
})
