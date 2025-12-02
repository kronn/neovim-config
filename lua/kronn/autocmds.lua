-- vim.api.nvim_create_autocmd("Filetype", {
-- 	pattern = "mail",
-- 	callback = function(args)
-- 		vim.b[args.buf].minitrailspace_disable = true
-- 		-- vim.api.nvim_buf_call(args.buf, MiniTrailspace.unhighlight)
-- 	end,
-- })

-- vim.api.nvim_create_autocmd("Filetype", {
-- 	pattern = "eruby.yaml",
-- 	callback = function(_) -- _ was args
-- 		-- vim.treesitter.stop(args.buf)
-- 		vim.cmd("TSBufDisable highlight")
-- 	end,
-- })

-- vim.api.nvim_create_autocmd("BufWrite", {
-- 	callback = function(args)
-- 		-- return if args.file =~ /^mutt/
-- 		-- vim.b[args.buf].minitrailspace_disable = true
--
-- 		require("mini.trailspace").trim()
-- 	end,
-- })

-- vim.api.nvim_create_autocmd("Filetype", {
-- 	pattern = "ruby",
-- 	command = "LspStart ruby_lsp",
-- 	once = true,
-- })

vim.api.nvim_create_autocmd("User", {
	pattern = "CodeCompanionChatDone",
	callback = function()
		vim.fn.system('notify-send "CodeCompanion" "AI Response received"')
	end,
})
