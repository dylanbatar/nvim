return {
    {
	'numToStr/Comment.nvim',
    },
    {
	'stevearc/conform.nvim',
	opts = {
	    formatters_by_ft = {
		html = { "prettier" },
	    },
	    format_on_save = {
		timeout_ms = 1000,
		lsp_format = "fallback"
	    }
	},
    },
    {
	"mg979/vim-visual-multi",
	branch = "master",
    }
}
