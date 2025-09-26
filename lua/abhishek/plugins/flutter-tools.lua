return {
	{
		"nvim-flutter/flutter-tools.nvim",
		lazy = false, -- load immediately on startup
		dependencies = {
			"nvim-lua/plenary.nvim",
			"stevearc/dressing.nvim", -- optional UI improvement
		},
		config = function()
			require("flutter-tools").setup({
				ui = {
					border = "rounded",
					notification_style = "minimal",
				},
				decorations = {
					statusline = {
						app_version = true,
						device = true,
					},
				},
				flutter_lookup_cmd = "flutter",
				widget_guides = {
					enabled = true,
				},
				outline = {
					open_on_start = false,
				},
				dev_log = {
					enabled = true,
					open_cmd = "tabedit",
				},
				lsp = {
					color = {
						enabled = true,
						background = true,
						foreground = false,
						virtual_text = true,
					},
					settings = {
						showTodos = true,
						completeFunctionCalls = true,
					},
				},
			})
		end,
	},
}
