vim.api.nvim_create_autocmd("BufWritePre", {
	pattern = "*",
	callback = function(args)
		require("conform").format({ bufnr = args.buf, lsp_format = "fallback" })
	end,
})

return {
	"stevearc/conform.nvim",
	keys = {
		{
			"<Leader>lf",
			function()
				require("conform").format()
			end,
			desc = "Puffer formatieren",
		},
	},
}
