return {
    "neovim/nvim-lspconfig",
    config = function()
	vim.lsp.enable({"gopls", "ts_ls", })
	vim.lsp.enable({"angularls", "tailwindcss"})
    end
}
