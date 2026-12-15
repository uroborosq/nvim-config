return {
	{
		"nvim-treesitter/nvim-treesitter",
		-- workarounds for tree-sitter-mermaid parse errors, see lua/config/mermaid.lua
		init = function()
			require("config.mermaid").setup()
		end,
		opts = {
			ensure_installed = {
				mermaid = "mermaid",
			},
		},
	},
}
