return {
    "neovim/nvim-lspconfig",
    config = function()
	vim.lsp.enable({"gopls", "ts_ls"})
	-- vim.lsp.config("gopls", {
	--     settings = {
	-- 	gopls = {
	-- 	    analyses = {
	-- 		unreachable = true
	-- 	    }
	-- 	}
	--     }
	-- })
    end
}
