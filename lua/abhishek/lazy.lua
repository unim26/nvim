local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable", -- latest stable release
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({ { import = "abhishek.plugins" }, { import = "abhishek.plugins.lsp" } }, {

	-- Flutter tools plugin with dependencies and config
	--{
	--	"nvim-flutter/flutter-tools.nvim",
	--	lazy = false, -- load immediately on startup
	--	dependencies = {
	--		"nvim-lua/plenary.nvim",
	--		"stevearc/dressing.nvim", -- optional UI improvement
	--	},
	--	config = function()
	--		require("abhishek.plugins.flutter-tools")()
	--	end,
	-- },

	checker = {
		enabled = true,
		notify = false,
	},
	change_detection = {
		notify = false,
	},
})
