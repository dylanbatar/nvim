return {
    {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	build = ":TSUpdate",
	config = function()
	    langs = {"go", "javascript", "typescript", "python", "lua", "html"}
	    require("nvim-treesitter").install(langs)	
	    vim.api.nvim_create_autocmd("FileType", {
		pattern = langs,
		callback = function()
		    vim.treesitter.start()
		    vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
		    vim.wo.foldmethod = 'expr'
		    vim.wo.foldlevel = 99
		end
	    })
	end
    },
    {
	"windwp/nvim-ts-autotag",
	config = function()
	    require('nvim-ts-autotag').setup({
		opts = {
		    enable_close = true, -- Auto close tags
		    enable_rename = true, -- Auto rename pairs of tags
		    enable_close_on_slash = true -- Auto close on trailing </
		}, 
	    })
	end
    },
    {
	'windwp/nvim-autopairs',
	event = "InsertEnter",
	config = true
    },
    {
	"kylechui/nvim-surround",
	version = "*",
	event = "VeryLazy",
	config = function()
	    require("nvim-surround").setup({})
	end,
    }
}
