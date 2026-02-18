return {
	'nvim-treesitter/nvim-treesitter',
	lazy = false,
	build = ':TSUpdate',
	config = function()
		require('nvim-treesitter.config').setup {
			ensure_installed = { "help", "javascript", "typescript", "c", "lua", "rust" },
			sync_install     = false,
			auto_install     = true,
			highlight = {
				enable = true,
				additional_vim_regex_highlighting = false,
			},
			-- you can add other modules here later, e.g.
			-- indent = { enable = true },
			-- incremental_selection = { enable = true },
		}
	end,
}
