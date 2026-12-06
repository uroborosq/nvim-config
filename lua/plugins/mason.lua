return {
	{
		"mason-org/mason-lspconfig.nvim",
		opts = {},
		dependencies = {
			{
				"mason-org/mason.nvim",
				-- Colemak-DH: "i" bewegt nach rechts, Installieren liegt auf "l"
				opts = { ui = { keymaps = { install_package = "l" } } },
			},
			"neovim/nvim-lspconfig",
		},
	},
}
