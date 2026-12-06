return {
	{
		"stevearc/aerial.nvim",
		keys = {
			{ "<Leader>iR", "<cmd>AerialToggle<cr>", desc = "Symbolübersicht umschalten", silent = true },
			{ "]j", "<cmd>AerialNext<cr>", desc = "Nächstes Symbol", silent = true },
			{ "[j", "<cmd>AerialPrev<cr>", desc = "Vorheriges Symbol", silent = true },
		},
		opts = {
			backends = {
				go = { "treesitter" },
			},
			-- Colemak-DH: Bewegung liegt auf m/n/e/i, daher die hjkl-Standardtasten umlegen
			keymaps = {
				["<C-j>"] = false,
				["<C-k>"] = false,
				["<C-n>"] = "actions.down_and_scroll",
				["<C-e>"] = "actions.up_and_scroll",
				["l"] = false,
				["L"] = false,
				["h"] = false,
				["H"] = false,
				["i"] = "actions.tree_open",
				["I"] = "actions.tree_open_recursive",
				["m"] = "actions.tree_close",
				["M"] = "actions.tree_close_recursive",
			},
			layout = {
				default_direction = "prefer_left",
				placement = "edge",
				resize_to_content = false,
				preserve_equality = true,
				max_width = nil,
				width = nil,
				min_width = nil,
			},
		},
	},
}
